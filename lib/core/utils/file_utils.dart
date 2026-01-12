import 'dart:io';
import 'package:path/path.dart' as path;

/// Utility class for file operations
class FileUtils {
  /// Get file size in bytes
  static Future<int> getFileSize(File file) async {
    try {
      return await file.length();
    } catch (e) {
      return 0;
    }
  }

  /// Format file size to human-readable string
  static String formatFileSize(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(2)} KB';
    if (bytes < 1024 * 1024 * 1024) {
      return '${(bytes / (1024 * 1024)).toStringAsFixed(2)} MB';
    }
    return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(2)} GB';
  }

  /// Get file extension
  static String getFileExtension(String filePath) {
    return path.extension(filePath).toLowerCase();
  }

  /// Get file name from path
  static String getFileName(String filePath) {
    return path.basename(filePath);
  }

  /// Get file MIME type based on extension
  static String getMimeType(String filePath) {
    final ext = getFileExtension(filePath);

    // Images
    if (['.jpg', '.jpeg'].contains(ext)) return 'image/jpeg';
    if (ext == '.png') return 'image/png';
    if (ext == '.gif') return 'image/gif';
    if (ext == '.webp') return 'image/webp';
    if (ext == '.svg') return 'image/svg+xml';

    // Videos
    if (ext == '.mp4') return 'video/mp4';
    if (ext == '.mov') return 'video/quicktime';
    if (ext == '.avi') return 'video/x-msvideo';
    if (ext == '.mkv') return 'video/x-matroska';

    // Audio
    if (ext == '.mp3') return 'audio/mpeg';
    if (ext == '.wav') return 'audio/wav';
    if (ext == '.m4a') return 'audio/mp4';
    if (ext == '.ogg') return 'audio/ogg';

    // Documents
    if (ext == '.pdf') return 'application/pdf';
    if (ext == '.doc') return 'application/msword';
    if (ext == '.docx') {
      return 'application/vnd.openxmlformats-officedocument.wordprocessingml.document';
    }
    if (ext == '.xls') return 'application/vnd.ms-excel';
    if (ext == '.xlsx') {
      return 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet';
    }
    if (ext == '.ppt') return 'application/vnd.ms-powerpoint';
    if (ext == '.pptx') {
      return 'application/vnd.openxmlformats-officedocument.presentationml.presentation';
    }

    // Archives
    if (ext == '.zip') return 'application/zip';
    if (ext == '.rar') return 'application/x-rar-compressed';
    if (ext == '.7z') return 'application/x-7z-compressed';

    // Text
    if (ext == '.txt') return 'text/plain';
    if (ext == '.html') return 'text/html';
    if (ext == '.css') return 'text/css';
    if (ext == '.js') return 'application/javascript';
    if (ext == '.json') return 'application/json';

    // Default
    return 'application/octet-stream';
  }

  /// Get download directory
  static Future<Directory> getDownloadDirectory() async {
    if (Platform.isAndroid) {
      // Try external storage first
      final externalDir = Directory('/storage/emulated/0/Download/Sharify');
      if (await externalDir.exists() || await _createDirectory(externalDir)) {
        return externalDir;
      }
    }

    // Fallback to temporary directory
    final tempDir = Directory.systemTemp;
    final downloadDir = Directory('${tempDir.path}/Sharify');
    await _createDirectory(downloadDir);
    return downloadDir;
  }

  /// Create directory if it doesn't exist
  static Future<bool> _createDirectory(Directory dir) async {
    try {
      await dir.create(recursive: true);
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Check if file exists
  static Future<bool> fileExists(String filePath) async {
    try {
      return await File(filePath).exists();
    } catch (e) {
      return false;
    }
  }

  /// Delete file
  static Future<bool> deleteFile(String filePath) async {
    try {
      final file = File(filePath);
      if (await file.exists()) {
        await file.delete();
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  /// Get unique file name to avoid conflicts
  static String getUniqueFileName(String directory, String fileName) {
    var file = File(path.join(directory, fileName));
    if (!file.existsSync()) return fileName;

    final name = path.basenameWithoutExtension(fileName);
    final ext = path.extension(fileName);
    var counter = 1;

    while (file.existsSync()) {
      fileName = '$name ($counter)$ext';
      file = File(path.join(directory, fileName));
      counter++;
    }

    return fileName;
  }
}
