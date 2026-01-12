import 'package:flutter/foundation.dart';
import '../../data/models/transfer_session.dart';
import '../../data/repositories/transfer_repository.dart';

/// ViewModel for Home screen
class HomeViewModel extends ChangeNotifier {
  final TransferRepository _transferRepository = TransferRepository();

  bool _isLoading = false;
  String? _errorMessage;
  List<TransferSession> _recentTransfers = [];

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  List<TransferSession> get recentTransfers => _recentTransfers;

  HomeViewModel() {
    loadRecentTransfers();
  }

  Future<void> loadRecentTransfers() async {
    try {
      _isLoading = true;
      notifyListeners();

      _recentTransfers = await _transferRepository.getRecentSessions(limit: 4);

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
    }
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

  // Add home screen business logic here
}
