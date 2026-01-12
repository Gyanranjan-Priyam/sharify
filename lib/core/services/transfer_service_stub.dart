import 'dart:async';
import '../../data/models/transfer_file.dart';
import '../../data/models/transfer_session.dart';

/// Concrete transfer service implementation - stub
class TransferService {
  final StreamController<double> _progressController =
      StreamController<double>.broadcast();
  final StreamController<List<TransferFile>> _filesReceivedController =
      StreamController<List<TransferFile>>.broadcast();

  Stream<double> get progressStream => _progressController.stream;
  Stream<List<TransferFile>> get filesReceivedStream =>
      _filesReceivedController.stream;

  Future<Map<String, dynamic>> startServer(TransferSession session) async {
    throw UnsupportedError('File transfer not supported on this platform');
  }

  Future<void> connectAndReceiveFiles(Map<String, dynamic> qrData) async {
    throw UnsupportedError('File transfer not supported on this platform');
  }

  Future<void> stopServer() async {
    // No-op
  }

  void dispose() {
    _progressController.close();
    _filesReceivedController.close();
  }
}
