import 'dart:convert';

/// Utility class for QR code operations
class QRUtils {
  /// Create QR data from connection info
  static String createConnectionData({
    required String host,
    required int port,
    required String sessionToken,
  }) {
    final data = {
      'host': host,
      'port': port,
      'token': sessionToken,
      'version': '1.0',
    };

    return jsonEncode(data);
  }

  /// Parse QR data to connection info
  static Map<String, dynamic>? parseConnectionData(String qrData) {
    try {
      final data = jsonDecode(qrData) as Map<String, dynamic>;

      // Validate required fields
      if (!data.containsKey('host') ||
          !data.containsKey('port') ||
          !data.containsKey('token')) {
        return null;
      }

      return {
        'host': data['host'] as String,
        'port': data['port'] as int,
        'token': data['token'] as String,
      };
    } catch (e) {
      return null;
    }
  }

  /// Validate QR connection data
  static bool isValidConnectionData(Map<String, dynamic> data) {
    return data.containsKey('host') &&
        data.containsKey('port') &&
        data.containsKey('token') &&
        data['host'] is String &&
        data['port'] is int &&
        data['token'] is String;
  }
}
