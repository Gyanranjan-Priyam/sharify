import 'package:flutter/material.dart';
import '../features/splash/splash_screen.dart';
import '../features/home/home_screen.dart';
import '../features/send/send_screen.dart';
import '../features/send/qr_share_screen.dart';
import '../features/receive/receive_screen.dart';
import '../features/receive/scan_qr_screen.dart';
import '../features/transfer/transfer_progress_screen.dart';
import '../features/transfer/transfer_complete_screen.dart';
import '../features/history/history_screen.dart';

/// Application routes
class AppRoutes {
  static const String splash = '/';
  static const String home = '/home';
  static const String send = '/send';
  static const String qrShare = '/qr-share';
  static const String receive = '/receive';
  static const String scanQR = '/scan-qr';
  static const String transferProgress = '/transfer-progress';
  static const String transferComplete = '/transfer-complete';
  static const String history = '/history';

  static Map<String, WidgetBuilder> get routes {
    return {
      splash: (context) => const SplashScreen(),
      home: (context) => const HomeScreen(),
      send: (context) => const SendScreen(),
      qrShare: (context) => const QRShareScreen(),
      receive: (context) => const ReceiveScreen(),
      scanQR: (context) => const ScanQRScreen(),
      transferProgress: (context) => const TransferProgressScreen(),
      transferComplete: (context) => const TransferCompleteScreen(),
      history: (context) => const HistoryScreen(),
    };
  }

  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    // Handle routes with arguments here if needed
    return null;
  }
}
