import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'home_viewmodel.dart';
import '../../data/models/transfer_session.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0E27),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'SHARIFY',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),
                  // Only Settings Icon (no person icon)
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: const Color(0xFF1E2746),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: IconButton(
                      icon: const Icon(
                        Icons.settings,
                        color: Colors.white,
                        size: 24,
                      ),
                      onPressed: () {
                        // Navigate to settings
                      },
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // WiFi Status Card
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1E2746),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: const Color(0xFF2A3557),
                          width: 1,
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 12,
                            height: 12,
                            decoration: const BoxDecoration(
                              color: Color(0xFF00D9A3),
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'WIFI STATUS',
                                  style: TextStyle(
                                    color: Colors.white.withOpacity(0.6),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    letterSpacing: 1,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                const Text(
                                  'Connected',
                                  style: TextStyle(
                                    color: Color(0xFF00D9A3),
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Icon(
                            Icons.wifi,
                            color: Color(0xFF00D9A3),
                            size: 32,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Send and Receive Cards
                    Row(
                      children: [
                        // Send Card
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              Navigator.pushNamed(context, '/send');
                            },
                            child: Container(
                              height: 280,
                              padding: const EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [
                                    Color(0xFF5B86E5),
                                    Color(0xFF4F73D9),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(24),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: 64,
                                    height: 64,
                                    decoration: BoxDecoration(
                                      color: Colors.white.withOpacity(0.2),
                                      borderRadius: BorderRadius.circular(16),
                                      border: Border.all(
                                        color: Colors.white.withOpacity(0.3),
                                        width: 1,
                                      ),
                                    ),
                                    child: const Icon(
                                      Icons.arrow_upward_rounded,
                                      color: Colors.white,
                                      size: 32,
                                    ),
                                  ),
                                  const Spacer(),
                                  const Text(
                                    'Send',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 28,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    'Share files\ninstantly',
                                    style: TextStyle(
                                      color: Colors.white.withOpacity(0.8),
                                      fontSize: 14,
                                      height: 1.3,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(width: 16),

                        // Receive Card
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              Navigator.pushNamed(context, '/receive');
                            },
                            child: Container(
                              height: 280,
                              padding: const EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                color: const Color(0xFF1A1F3A),
                                borderRadius: BorderRadius.circular(24),
                                border: Border.all(
                                  color: const Color(0xFF2A3557),
                                  width: 1,
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: 64,
                                    height: 64,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF2A3557),
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: Icon(
                                      Icons.arrow_downward_rounded,
                                      color: Colors.white.withOpacity(0.6),
                                      size: 32,
                                    ),
                                  ),
                                  const Spacer(),
                                  const Text(
                                    'Receive',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 28,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    'Ready for\nincoming',
                                    style: TextStyle(
                                      color: Colors.white.withOpacity(0.5),
                                      fontSize: 14,
                                      height: 1.3,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 32),

                    // Recent Transfers Header
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Recent Transfers',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            // Navigate to all transfers
                          },
                          child: const Text(
                            'View All',
                            style: TextStyle(
                              color: Color(0xFF5B86E5),
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    // Recent Transfer Items - Real Data
                    Consumer<HomeViewModel>(
                      builder: (context, viewModel, child) {
                        if (viewModel.recentTransfers.isEmpty) {
                          return Center(
                            child: Padding(
                              padding: const EdgeInsets.all(32.0),
                              child: Text(
                                'No recent transfers',
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.4),
                                  fontSize: 16,
                                ),
                              ),
                            ),
                          );
                        }

                        return Column(
                          children: viewModel.recentTransfers.map((session) {
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: _buildTransferItem(
                                context: context,
                                session: session,
                              ),
                            );
                          }).toList(),
                        );
                      },
                    ),

                    const SizedBox(height: 100),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: Container(
        width: 64,
        height: 64,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF5B86E5), Color(0xFF4F73D9)],
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF5B86E5).withOpacity(0.4),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: IconButton(
          icon: const Icon(
            Icons.qr_code_scanner,
            color: Colors.white,
            size: 32,
          ),
          onPressed: () {
            // Open QR scanner
          },
        ),
      ),
    );
  }

  Widget _buildTransferItem({
    required BuildContext context,
    required TransferSession session,
  }) {
    final firstFile = session.files.isNotEmpty ? session.files.first : null;
    if (firstFile == null) return const SizedBox.shrink();

    final fileName = firstFile.name;
    final fileSize = _formatFileSize(firstFile.size);
    final timeAgo = _getTimeAgo(session.createdAt);
    final isSent = session.isSender;

    // Determine icon based on file extension
    final extension = fileName.split('.').last.toLowerCase();
    IconData icon;
    Color iconColor;
    Color iconBg;

    if (['jpg', 'jpeg', 'png', 'gif', 'bmp', 'webp'].contains(extension)) {
      icon = Icons.image;
      iconColor = const Color(0xFF9B59B6);
      iconBg = const Color(0xFF2D1B3D);
    } else if (['mp4', 'avi', 'mov', 'mkv', 'flv'].contains(extension)) {
      icon = Icons.video_library;
      iconColor = const Color(0xFFE74C3C);
      iconBg = const Color(0xFF3D1F1F);
    } else if (['mp3', 'wav', 'm4a', 'flac', 'aac'].contains(extension)) {
      icon = Icons.audiotrack;
      iconColor = const Color(0xFFF39C12);
      iconBg = const Color(0xFF3D2F1F);
    } else if ([
      'pdf',
      'doc',
      'docx',
      'txt',
      'xls',
      'xlsx',
    ].contains(extension)) {
      icon = Icons.description;
      iconColor = const Color(0xFF3498DB);
      iconBg = const Color(0xFF1F2D3D);
    } else if (['zip', 'rar', '7z', 'tar', 'gz'].contains(extension)) {
      icon = Icons.folder_zip;
      iconColor = const Color(0xFF27AE60);
      iconBg = const Color(0xFF1F3D2D);
    } else {
      icon = Icons.insert_drive_file;
      iconColor = const Color(0xFF95A5A6);
      iconBg = const Color(0xFF2D2D2D);
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1F3A),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: iconColor, size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  fileName.length > 25
                      ? '${fileName.substring(0, 22)}...'
                      : fileName,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(
                      isSent ? Icons.arrow_upward : Icons.arrow_downward,
                      size: 14,
                      color: Colors.white.withOpacity(0.5),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${isSent ? "Sent" : "Received"} • $timeAgo',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.5),
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Text(
            fileSize,
            style: TextStyle(
              color: Colors.white.withOpacity(0.7),
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  String _formatFileSize(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    if (bytes < 1024 * 1024 * 1024) {
      return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    }
    return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(1)} GB';
  }

  String _getTimeAgo(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inSeconds < 60) return 'Just now';
    if (difference.inMinutes < 60) return '${difference.inMinutes} mins ago';
    if (difference.inHours < 24)
      return '${difference.inHours} hour${difference.inHours > 1 ? "s" : ""} ago';
    if (difference.inDays < 7)
      return '${difference.inDays} day${difference.inDays > 1 ? "s" : ""} ago';
    if (difference.inDays < 30)
      return '${(difference.inDays / 7).floor()} week${(difference.inDays / 7).floor() > 1 ? "s" : ""} ago';
    return '${(difference.inDays / 30).floor()} month${(difference.inDays / 30).floor() > 1 ? "s" : ""} ago';
  }
}
