import 'dart:io';

/// Utility class for network operations
/// Note: WiFi info methods are stubs. Add network_info_plus package for full support.
class NetworkUtils {
  /// Get device's local IP address on WiFi
  static Future<String?> getLocalIPAddress() async {
    try {
      // Get all network interfaces
      for (var interface in await NetworkInterface.list()) {
        for (var addr in interface.addresses) {
          if (addr.type == InternetAddressType.IPv4 &&
              !addr.isLoopback &&
              (addr.address.startsWith('192.168.') ||
                  addr.address.startsWith('10.') ||
                  addr.address.startsWith('172.'))) {
            return addr.address;
          }
        }
      }

      return null;
    } catch (e) {
      return null;
    }
  }

  /// Check if device is connected to WiFi
  static Future<bool> isConnectedToWiFi() async {
    try {
      final ip = await getLocalIPAddress();
      return ip != null && ip.isNotEmpty;
    } catch (e) {
      return false;
    }
  }

  /// Get WiFi name (SSID)
  static Future<String?> getWiFiName() async {
    // Stub implementation - requires network_info_plus package
    return 'WiFi Network';
  }

  /// Validate IP address format
  static bool isValidIPAddress(String ip) {
    final ipPattern = RegExp(r'^(\d{1,3})\.(\d{1,3})\.(\d{1,3})\.(\d{1,3})$');

    if (!ipPattern.hasMatch(ip)) return false;

    final parts = ip.split('.');
    for (var part in parts) {
      final num = int.tryParse(part);
      if (num == null || num < 0 || num > 255) return false;
    }

    return true;
  }

  /// Check if server is reachable
  static Future<bool> isServerReachable(String host, int port) async {
    try {
      final socket = await Socket.connect(
        host,
        port,
        timeout: const Duration(seconds: 3),
      );
      socket.destroy();
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Generate server URL
  static String getServerUrl(String host, int port) {
    return 'http://$host:$port';
  }

  /// Parse server URL to get host and port
  static Map<String, dynamic>? parseServerUrl(String url) {
    try {
      final uri = Uri.parse(url);
      return {'host': uri.host, 'port': uri.port};
    } catch (e) {
      return null;
    }
  }
}
