import 'package:flutter/foundation.dart';
import '../../data/models/transfer_file.dart';
import '../../core/services/transfer_service.dart';

/// ViewModel for Receive screen
class ReceiveViewModel extends ChangeNotifier {
  bool _isLoading = false;
  bool _isScanning = false;
  String? _errorMessage;
  String? _connectionIP;
  final List<TransferFile> _receivedFiles = [];
  final TransferService _transferService = TransferService();

  bool get isLoading => _isLoading;
  bool get isScanning => _isScanning;
  String? get errorMessage => _errorMessage;
  String? get connectionIP => _connectionIP;
  List<TransferFile> get receivedFiles => _receivedFiles;

  void setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void setScanning(bool value) {
    _isScanning = value;
    notifyListeners();
  }

  void startScanning() {
    _isScanning = true;
    notifyListeners();
  }

  void stopScanning() {
    _isScanning = false;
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

  void setConnectionIP(String? ip) {
    _connectionIP = ip;
    notifyListeners();
  }

  /// Connect to sender and receive files
  Future<void> connectAndReceiveFiles(Map<String, dynamic> qrData) async {
    try {
      // Listen for received files
      _transferService.filesReceivedStream.listen((files) {
        _receivedFiles.addAll(files);
        notifyListeners();
      });

      // Connect and start receiving
      await _transferService.connectAndReceiveFiles(qrData);
    } catch (e) {
      rethrow;
    }
  }

  void addReceivedFiles(List<TransferFile> files) {
    _receivedFiles.addAll(files);
    notifyListeners();
  }

  void clearReceivedFiles() {
    _receivedFiles.clear();
    notifyListeners();
  }

  @override
  void dispose() {
    _transferService.dispose();
    super.dispose();
  }
}
