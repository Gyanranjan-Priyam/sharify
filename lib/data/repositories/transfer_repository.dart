import '../models/transfer_session.dart';

/// Repository for managing transfer history and persistence
class TransferRepository {
  // In-memory storage for now. Can be replaced with local database
  final List<TransferSession> _history = [];

  /// Get all transfer history
  Future<List<TransferSession>> getHistory() async {
    return List.from(_history);
  }

  /// Get session by ID
  Future<TransferSession?> getSessionById(String id) async {
    try {
      return _history.firstWhere((session) => session.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Save transfer session
  Future<void> saveSession(TransferSession session) async {
    final index = _history.indexWhere((s) => s.id == session.id);
    if (index >= 0) {
      _history[index] = session;
    } else {
      _history.add(session);
    }
  }

  /// Update session
  Future<void> updateSession(TransferSession session) async {
    await saveSession(session);
  }

  /// Delete session
  Future<void> deleteSession(String id) async {
    _history.removeWhere((session) => session.id == id);
  }

  /// Clear all history
  Future<void> clearHistory() async {
    _history.clear();
  }

  /// Get recent sessions (limit 10)
  Future<List<TransferSession>> getRecentSessions({int limit = 10}) async {
    final sorted = List<TransferSession>.from(_history)
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

    return sorted.take(limit).toList();
  }

  /// Get sessions by status
  Future<List<TransferSession>> getSessionsByStatus(
    SessionStatus status,
  ) async {
    return _history.where((session) => session.status == status).toList();
  }

  /// Get completed sessions
  Future<List<TransferSession>> getCompletedSessions() async {
    return _history
        .where((session) => session.status == SessionStatus.completed)
        .toList();
  }

  /// Get failed sessions
  Future<List<TransferSession>> getFailedSessions() async {
    return _history
        .where((session) => session.status == SessionStatus.failed)
        .toList();
  }
}
