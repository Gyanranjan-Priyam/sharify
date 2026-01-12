/// Model class for tracking transfer progress of individual files
class TransferProgress {
  final String fileId;
  final String fileName;
  final int totalBytes;
  final int transferredBytes;
  final double speed; // bytes per second
  final Duration? remainingTime;
  final DateTime startedAt;
  final bool isCompleted;
  final String? errorMessage;

  TransferProgress({
    required this.fileId,
    required this.fileName,
    required this.totalBytes,
    required this.transferredBytes,
    this.speed = 0,
    this.remainingTime,
    required this.startedAt,
    this.isCompleted = false,
    this.errorMessage,
  });

  factory TransferProgress.fromJson(Map<String, dynamic> json) {
    return TransferProgress(
      fileId: json['fileId'] as String,
      fileName: json['fileName'] as String,
      totalBytes: json['totalBytes'] as int,
      transferredBytes: json['transferredBytes'] as int,
      speed: (json['speed'] as num?)?.toDouble() ?? 0,
      remainingTime: json['remainingTime'] != null
          ? Duration(seconds: json['remainingTime'] as int)
          : null,
      startedAt: DateTime.parse(json['startedAt'] as String),
      isCompleted: json['isCompleted'] as bool? ?? false,
      errorMessage: json['errorMessage'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'fileId': fileId,
      'fileName': fileName,
      'totalBytes': totalBytes,
      'transferredBytes': transferredBytes,
      'speed': speed,
      'remainingTime': remainingTime?.inSeconds,
      'startedAt': startedAt.toIso8601String(),
      'isCompleted': isCompleted,
      'errorMessage': errorMessage,
    };
  }

  TransferProgress copyWith({
    String? fileId,
    String? fileName,
    int? totalBytes,
    int? transferredBytes,
    double? speed,
    Duration? remainingTime,
    DateTime? startedAt,
    bool? isCompleted,
    String? errorMessage,
  }) {
    return TransferProgress(
      fileId: fileId ?? this.fileId,
      fileName: fileName ?? this.fileName,
      totalBytes: totalBytes ?? this.totalBytes,
      transferredBytes: transferredBytes ?? this.transferredBytes,
      speed: speed ?? this.speed,
      remainingTime: remainingTime ?? this.remainingTime,
      startedAt: startedAt ?? this.startedAt,
      isCompleted: isCompleted ?? this.isCompleted,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  /// Calculate progress percentage (0-100)
  double get percentage {
    if (totalBytes == 0) return 0.0;
    return (transferredBytes / totalBytes) * 100;
  }

  /// Check if transfer has started
  bool get hasStarted => transferredBytes > 0;

  /// Check if transfer has failed
  bool get hasFailed => errorMessage != null;

  /// Format speed to human-readable string
  String get formattedSpeed {
    if (speed < 1024) return '${speed.toStringAsFixed(0)} B/s';
    if (speed < 1024 * 1024) {
      return '${(speed / 1024).toStringAsFixed(2)} KB/s';
    }
    return '${(speed / (1024 * 1024)).toStringAsFixed(2)} MB/s';
  }

  /// Format remaining time
  String get formattedRemainingTime {
    if (remainingTime == null) return '--:--';

    final hours = remainingTime!.inHours;
    final minutes = remainingTime!.inMinutes.remainder(60);
    final seconds = remainingTime!.inSeconds.remainder(60);

    if (hours > 0) {
      return '$hours:${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
    }
    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  String toString() {
    return 'TransferProgress(fileId: $fileId, percentage: ${percentage.toStringAsFixed(1)}%)';
  }
}
