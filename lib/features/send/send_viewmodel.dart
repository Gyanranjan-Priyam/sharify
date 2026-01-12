import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';
import '../../data/models/transfer_file.dart';
import '../../data/models/transfer_session.dart';
import '../../core/services/transfer_service.dart';

/// ViewModel for Send screen
class SendViewModel extends ChangeNotifier {
  final List<TransferFile> _selectedFiles = [];
  bool _isLoading = false;
  String? _errorMessage;
  String? _qrData;
  final TransferService _transferService = TransferService();

  List<TransferFile> get selectedFiles => _selectedFiles;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String? get qrData => _qrData;
  bool get hasSelectedFiles => _selectedFiles.isNotEmpty;

  void setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void setError(String? message) {
    _errorMessage = message;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  void addFiles(List<TransferFile> files) {
    _selectedFiles.addAll(files);
    notifyListeners();
  }

  void removeFile(String fileId) {
    _selectedFiles.removeWhere((file) => file.id == fileId);
    notifyListeners();
  }

  void clearFiles() {
    _selectedFiles.clear();
    _qrData = null;
    _transferService.stopServer();
    notifyListeners();
  }

  void setQRData(String data) {
    _qrData = data;
    notifyListeners();
  }

  void clearQRData() {
    _qrData = null;
    _transferService.stopServer();
    notifyListeners();
  }

  /// Create a new transfer session
  TransferSession createSession(List<TransferFile> files) {
    final sessionId = const Uuid().v4();
    return TransferSession(
      id: sessionId,
      sessionToken: sessionId,
      files: files,
      status: SessionStatus.waiting,
      createdAt: DateTime.now(),
      isSender: true,
    );
  }

  /// Start HTTP server and return connection info
  Future<Map<String, dynamic>> startServer(TransferSession session) async {
    return await _transferService.startServer(session);
  }

  @override
  void dispose() {
    _transferService.dispose();
    super.dispose();
  }
}
