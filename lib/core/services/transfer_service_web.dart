import 'dart:async';
import 'dart:convert';
import 'dart:html' as html;
import '../../data/models/transfer_file.dart';
import '../../data/models/transfer_session.dart';

/// Web-specific transfer service using BroadcastChannel and localStorage
class TransferService {
  html.BroadcastChannel? _channel;
  TransferSession? _currentSession;
  final StreamController<double> _progressController =
      StreamController<double>.broadcast();
  final StreamController<List<TransferFile>> _filesReceivedController =
      StreamController<List<TransferFile>>.broadcast();

  Stream<double> get progressStream => _progressController.stream;
  Stream<List<TransferFile>> get filesReceivedStream =>
      _filesReceivedController.stream;

  /// Start broadcast for sending files
  Future<Map<String, dynamic>> startServer(TransferSession session) async {
    _currentSession = session;

    // Create unique session ID for this transfer
    final sessionKey = 'sharify_session_${session.id}';

    // Store session data in localStorage
    final sessionData = {
      'sessionId': session.id,
      'fileCount': session.files.length,
      'totalSize': session.files.fold<int>(0, (sum, file) => sum + file.size),
      'files': session.files
          .map(
            (f) => {
              'id': f.id,
              'name': f.name,
              'size': f.size,
              'mimeType': f.mimeType,
            },
          )
          .toList(),
    };

    html.window.localStorage[sessionKey] = jsonEncode(sessionData);

    // Store file data
    for (var file in session.files) {
      if (file.bytes != null) {
        final base64Data = base64Encode(file.bytes!);
        html.window.localStorage['${sessionKey}_file_${file.id}'] = base64Data;
      }
    }

    // Create broadcast channel for real-time communication
    _channel = html.BroadcastChannel('sharify_transfer');

    // Listen for receiver requests
    _channel!.addEventListener('message', (event) {
      final messageEvent = event as html.MessageEvent;
      final message = messageEvent.data as Map;

      if (message['type'] == 'request_session' &&
          message['sessionId'] == session.id) {
        // Send session available message
        _channel!.postMessage({
          'type': 'session_available',
          'sessionId': session.id,
        });
      }
    });

    return {
      'sessionId': session.id,
      'mode': 'web',
      'fileCount': session.files.length,
      'totalSize': session.files.fold<int>(0, (sum, file) => sum + file.size),
    };
  }

  /// Connect to sender and receive files
  Future<void> connectAndReceiveFiles(Map<String, dynamic> qrData) async {
    final sessionId = qrData['sessionId'] as String;
    final sessionKey = 'sharify_session_$sessionId';

    try {
      // Try to get session from localStorage
      final sessionDataStr = html.window.localStorage[sessionKey];

      if (sessionDataStr == null) {
        // Session not in localStorage, try broadcast
        _channel = html.BroadcastChannel('sharify_transfer');

        // Request session
        _channel!.postMessage({
          'type': 'request_session',
          'sessionId': sessionId,
        });

        // Wait for response (with timeout)
        await Future.delayed(const Duration(seconds: 2));

        final retryData = html.window.localStorage[sessionKey];
        if (retryData == null) {
          throw Exception(
            'Sender not found. Make sure both devices are using the same browser and the sender has generated the QR code.',
          );
        }
      }

      // Parse session data
      final sessionData =
          jsonDecode(html.window.localStorage[sessionKey]!)
              as Map<String, dynamic>;
      final files = (sessionData['files'] as List).map((fileData) {
        return {
          'id': fileData['id'],
          'name': fileData['name'],
          'size': fileData['size'],
          'mimeType': fileData['mimeType'],
        };
      }).toList();

      // Download each file
      final receivedFiles = <TransferFile>[];
      int totalBytes = sessionData['totalSize'] as int;
      int downloadedBytes = 0;

      for (var fileInfo in files) {
        final fileId = fileInfo['id'] as String;
        final fileName = fileInfo['name'] as String;
        final fileSize = fileInfo['size'] as int;
        final mimeType = fileInfo['mimeType'] as String;

        // Get file data from localStorage
        final base64Data =
            html.window.localStorage['${sessionKey}_file_$fileId'];

        if (base64Data == null) {
          throw Exception('File data not found for: $fileName');
        }

        final bytes = base64Decode(base64Data);

        // Create blob and download
        final blob = html.Blob([bytes], mimeType);
        final url = html.Url.createObjectUrlFromBlob(blob);
        final anchor = html.AnchorElement(href: url)
          ..setAttribute('download', fileName)
          ..click();

        html.Url.revokeObjectUrl(url);

        receivedFiles.add(
          TransferFile(
            id: fileId,
            name: fileName,
            size: fileSize,
            path: fileName,
            mimeType: mimeType,
            bytes: bytes,
          ),
        );

        downloadedBytes += fileSize;
        _progressController.add(downloadedBytes / totalBytes);
      }

      _filesReceivedController.add(receivedFiles);

      // Clean up localStorage after successful transfer
      html.window.localStorage.remove(sessionKey);
      for (var fileInfo in files) {
        html.window.localStorage.remove('${sessionKey}_file_${fileInfo['id']}');
      }
    } catch (e) {
      rethrow;
    }
  }

  /// Stop broadcast
  Future<void> stopServer() async {
    _channel?.close();
    _channel = null;
    _currentSession = null;
  }

  void dispose() {
    stopServer();
    _progressController.close();
    _filesReceivedController.close();
  }
}
