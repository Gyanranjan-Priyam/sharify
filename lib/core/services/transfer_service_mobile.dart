import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:shelf/shelf.dart' as shelf;
import 'package:shelf/shelf_io.dart' as shelf_io;
import '../../data/models/transfer_file.dart';
import '../../data/models/transfer_session.dart';
import '../utils/network_utils.dart';

/// Service to handle file transfers between devices
class TransferService {
  HttpServer? _server;
  String? _localIP;
  int? _port;
  TransferSession? _currentSession;
  final StreamController<double> _progressController =
      StreamController<double>.broadcast();
  final StreamController<List<TransferFile>> _filesReceivedController =
      StreamController<List<TransferFile>>.broadcast();

  Stream<double> get progressStream => _progressController.stream;
  Stream<List<TransferFile>> get filesReceivedStream =>
      _filesReceivedController.stream;

  /// Start server for sending files
  Future<Map<String, dynamic>> startServer(TransferSession session) async {
    _currentSession = session;

    // Get local IP address
    _localIP = await NetworkUtils.getLocalIPAddress();
    if (_localIP == null) {
      throw Exception(
        'Not connected to WiFi. Please connect to a WiFi network.',
      );
    }

    // Create shelf handler
    final handler = const shelf.Pipeline()
        .addMiddleware(shelf.logRequests())
        .addHandler(_handleRequest);

    // Start server on random available port
    _server = await shelf_io.serve(handler, _localIP!, 0);
    _port = _server!.port;

    print('Server started at http://$_localIP:$_port');

    return {
      'sessionId': session.id,
      'ip': _localIP,
      'port': _port,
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
  }

  /// Handle incoming HTTP requests
  Future<shelf.Response> _handleRequest(shelf.Request request) async {
    print('Received request: ${request.method} ${request.url}');

    // CORS headers
    final headers = {
      'Access-Control-Allow-Origin': '*',
      'Access-Control-Allow-Methods': 'GET, POST, OPTIONS',
      'Access-Control-Allow-Headers': 'Content-Type',
    };

    if (request.method == 'OPTIONS') {
      return shelf.Response.ok('', headers: headers);
    }

    // Get session info
    if (request.url.path == 'session') {
      if (_currentSession == null) {
        return shelf.Response.notFound('No active session', headers: headers);
      }

      final sessionData = {
        'sessionId': _currentSession!.id,
        'fileCount': _currentSession!.files.length,
        'totalSize': _currentSession!.files.fold<int>(
          0,
          (sum, f) => sum + f.size,
        ),
        'files': _currentSession!.files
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

      return shelf.Response.ok(
        json.encode(sessionData),
        headers: {...headers, 'Content-Type': 'application/json'},
      );
    }

    // Download file
    if (request.url.path.startsWith('download/')) {
      final fileId = request.url.path.substring(9);

      if (_currentSession == null) {
        return shelf.Response.notFound('No active session', headers: headers);
      }

      final file = _currentSession!.files.firstWhere(
        (f) => f.id == fileId,
        orElse: () => throw Exception('File not found'),
      );

      try {
        final fileHandle = File(file.path);
        if (!await fileHandle.exists()) {
          return shelf.Response.notFound(
            'File not found on disk',
            headers: headers,
          );
        }

        final fileBytes = await fileHandle.readAsBytes();

        return shelf.Response.ok(
          fileBytes,
          headers: {
            ...headers,
            'Content-Type': file.mimeType,
            'Content-Disposition': 'attachment; filename="${file.name}"',
            'Content-Length': '${fileBytes.length}',
          },
        );
      } catch (e) {
        print('Error serving file: $e');
        return shelf.Response.internalServerError(
          body: 'Error: $e',
          headers: headers,
        );
      }
    }

    return shelf.Response.notFound('Not found', headers: headers);
  }

  /// Connect to sender and receive files
  Future<void> connectAndReceiveFiles(Map<String, dynamic> qrData) async {
    try {
      final ip = qrData['ip'] as String;
      final port = qrData['port'] as int;

      // Get session info
      final sessionResponse = await HttpClient().getUrl(
        Uri.parse('http://$ip:$port/session'),
      );
      final sessionRequest = await sessionResponse.close();
      final sessionJson = await sessionRequest.transform(utf8.decoder).join();
      final sessionData = json.decode(sessionJson);

      final files = (sessionData['files'] as List).map((fileData) {
        return TransferFile(
          id: fileData['id'],
          name: fileData['name'],
          size: fileData['size'],
          path: '', // Will be set after download
          mimeType: fileData['mimeType'],
        );
      }).toList();

      // Download each file
      final receivedFiles = <TransferFile>[];
      int downloadedBytes = 0;
      final totalBytes = sessionData['totalSize'] as int;

      for (final file in files) {
        final downloadDir = await _getDownloadDirectory();
        final savePath = '${downloadDir.path}/${file.name}';

        // Download file
        final fileResponse = await HttpClient().getUrl(
          Uri.parse('http://$ip:$port/download/${file.id}'),
        );
        final fileRequest = await fileResponse.close();

        final fileHandle = File(savePath);
        final sink = fileHandle.openWrite();

        await for (final chunk in fileRequest) {
          sink.add(chunk);
          downloadedBytes += chunk.length;
          _progressController.add(downloadedBytes / totalBytes);
        }

        await sink.close();

        receivedFiles.add(
          TransferFile(
            id: file.id,
            name: file.name,
            size: file.size,
            path: savePath,
            mimeType: file.mimeType,
          ),
        );
      }

      _filesReceivedController.add(receivedFiles);
    } catch (e) {
      print('Error receiving files: $e');
      rethrow;
    }
  }

  Future<Directory> _getDownloadDirectory() async {
    if (Platform.isAndroid) {
      final dir = Directory('/storage/emulated/0/Download/Sharify');
      if (!await dir.exists()) {
        await dir.create(recursive: true);
      }
      return dir;
    }

    final tempDir = Directory.systemTemp;
    final sharifyDir = Directory('${tempDir.path}/Sharify');
    if (!await sharifyDir.exists()) {
      await sharifyDir.create(recursive: true);
    }
    return sharifyDir;
  }

  /// Stop server
  Future<void> stopServer() async {
    await _server?.close(force: true);
    _server = null;
    _currentSession = null;
    _localIP = null;
    _port = null;
  }

  void dispose() {
    stopServer();
    _progressController.close();
    _filesReceivedController.close();
  }
}
