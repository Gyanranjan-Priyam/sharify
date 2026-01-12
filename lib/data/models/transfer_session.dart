import 'transfer_file.dart';

/// Enum for transfer session status
enum SessionStatus {
  idle,
  waiting,
  connecting,
  transferring,
  completed,
  failed,
  cancelled,
}

/// Model class representing a transfer session
class TransferSession {
  final String id;
  final String sessionToken;
  final List<TransferFile> files;
  final SessionStatus status;
  final DateTime createdAt;
  final DateTime? completedAt;
  final String? errorMessage;
  final bool isSender;
  final String? receiverIP;
  final int? totalBytes;
  final int? transferredBytes;

  TransferSession({
    required this.id,
    required this.sessionToken,
    required this.files,
    required this.status,
    required this.createdAt,
    this.completedAt,
    this.errorMessage,
    required this.isSender,
    this.receiverIP,
    this.totalBytes,
    this.transferredBytes,
  });

  factory TransferSession.fromJson(Map<String, dynamic> json) {
    return TransferSession(
      id: json['id'] as String,
      sessionToken: json['sessionToken'] as String,
      files: (json['files'] as List)
          .map((f) => TransferFile.fromJson(f as Map<String, dynamic>))
          .toList(),
      status: SessionStatus.values[json['status'] as int],
      createdAt: DateTime.parse(json['createdAt'] as String),
      completedAt: json['completedAt'] != null
          ? DateTime.parse(json['completedAt'] as String)
          : null,
      errorMessage: json['errorMessage'] as String?,
      isSender: json['isSender'] as bool,
      receiverIP: json['receiverIP'] as String?,
      totalBytes: json['totalBytes'] as int?,
      transferredBytes: json['transferredBytes'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'sessionToken': sessionToken,
      'files': files.map((f) => f.toJson()).toList(),
      'status': status.index,
      'createdAt': createdAt.toIso8601String(),
      'completedAt': completedAt?.toIso8601String(),
      'errorMessage': errorMessage,
      'isSender': isSender,
      'receiverIP': receiverIP,
      'totalBytes': totalBytes,
      'transferredBytes': transferredBytes,
    };
  }

  TransferSession copyWith({
    String? id,
    String? sessionToken,
    List<TransferFile>? files,
    SessionStatus? status,
    DateTime? createdAt,
    DateTime? completedAt,
    String? errorMessage,
    bool? isSender,
    String? receiverIP,
    int? totalBytes,
    int? transferredBytes,
  }) {
    return TransferSession(
      id: id ?? this.id,
      sessionToken: sessionToken ?? this.sessionToken,
      files: files ?? this.files,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      completedAt: completedAt ?? this.completedAt,
      errorMessage: errorMessage ?? this.errorMessage,
      isSender: isSender ?? this.isSender,
      receiverIP: receiverIP ?? this.receiverIP,
      totalBytes: totalBytes ?? this.totalBytes,
      transferredBytes: transferredBytes ?? this.transferredBytes,
    );
  }

  /// Calculate progress percentage (0-100)
  double get progress {
    if (totalBytes == null || totalBytes == 0) return 0.0;
    if (transferredBytes == null) return 0.0;
    return (transferredBytes! / totalBytes!) * 100;
  }

  /// Check if session is active
  bool get isActive {
    return status == SessionStatus.waiting ||
        status == SessionStatus.connecting ||
        status == SessionStatus.transferring;
  }

  /// Check if session is finished
  bool get isFinished {
    return status == SessionStatus.completed ||
        status == SessionStatus.failed ||
        status == SessionStatus.cancelled;
  }

  @override
  String toString() {
    return 'TransferSession(id: $id, status: $status, files: ${files.length})';
  }
}
