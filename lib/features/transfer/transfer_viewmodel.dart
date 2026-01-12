import 'package:flutter/foundation.dart';
import '../../data/models/transfer_progress.dart';
import '../../data/models/transfer_session.dart';

/// ViewModel for Transfer screens
class TransferViewModel extends ChangeNotifier {
  TransferSession? _currentSession;
  final List<TransferProgress> _fileProgresses = [];
  bool _isLoading = false;
  String? _errorMessage;

  TransferSession? get currentSession => _currentSession;
  List<TransferProgress> get fileProgresses => _fileProgresses;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  double get overallProgress {
    if (_currentSession == null) return 0.0;
    return _currentSession!.progress;
  }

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

  void setCurrentSession(TransferSession? session) {
    _currentSession = session;
    notifyListeners();
  }

  void updateProgress(TransferProgress progress) {
    final index = _fileProgresses.indexWhere(
      (p) => p.fileId == progress.fileId,
    );
    if (index >= 0) {
      _fileProgresses[index] = progress;
    } else {
      _fileProgresses.add(progress);
    }
    notifyListeners();
  }

  void clearProgress() {
    _fileProgresses.clear();
    notifyListeners();
  }

  // Add transfer screen business logic here
}
