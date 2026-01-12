import 'package:flutter/foundation.dart';
import '../../data/models/transfer_session.dart';
import '../../data/repositories/transfer_repository.dart';

/// ViewModel for History screen
class HistoryViewModel extends ChangeNotifier {
  final TransferRepository _repository = TransferRepository();

  List<TransferSession> _sessions = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<TransferSession> get sessions => _sessions;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isEmpty => _sessions.isEmpty;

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

  Future<void> loadHistory() async {
    setLoading(true);
    try {
      _sessions = await _repository.getHistory();
      clearError();
    } catch (e) {
      setError('Failed to load history');
    } finally {
      setLoading(false);
    }
  }

  Future<void> deleteSession(String id) async {
    try {
      await _repository.deleteSession(id);
      await loadHistory();
      clearError();
    } catch (e) {
      setError('Failed to delete session');
    }
  }

  Future<void> clearHistory() async {
    try {
      await _repository.clearHistory();
      _sessions = [];
      notifyListeners();
      clearError();
    } catch (e) {
      setError('Failed to clear history');
    }
  }
}
