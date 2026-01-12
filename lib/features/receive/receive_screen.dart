import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'receive_viewmodel.dart';
import 'qr_scanner_screen.dart';
import '../../data/models/transfer_file.dart';

class ReceiveScreen extends StatelessWidget {
  const ReceiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0E27),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A0E27),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Receive Files',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings, color: Colors.white),
            onPressed: () {
              // Navigate to settings
            },
          ),
        ],
      ),
      body: Consumer<ReceiveViewModel>(
        builder: (context, viewModel, child) {
          return SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // Status Section
                        if (viewModel.isScanning) ...[
                          const Text(
                            'Ready to Receive',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 24),

                          // Scanning Animation
                          Container(
                            width: 200,
                            height: 200,
                            decoration: BoxDecoration(
                              color: const Color(0xFF1E2746),
                              borderRadius: BorderRadius.circular(100),
                              border: Border.all(
                                color: const Color(0xFF5B86E5).withOpacity(0.3),
                                width: 2,
                              ),
                            ),
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                // Animated pulse effect
                                Container(
                                  width: 160,
                                  height: 160,
                                  decoration: BoxDecoration(
                                    color: const Color(
                                      0xFF5B86E5,
                                    ).withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(80),
                                  ),
                                ),
                                Container(
                                  width: 120,
                                  height: 120,
                                  decoration: BoxDecoration(
                                    color: const Color(
                                      0xFF5B86E5,
                                    ).withOpacity(0.3),
                                    borderRadius: BorderRadius.circular(60),
                                  ),
                                ),
                                const Icon(
                                  Icons.wifi,
                                  size: 60,
                                  color: Color(0xFF5B86E5),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 32),

                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 16,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFF1E2746),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: const Color(0xFF2A3557),
                                width: 1,
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  width: 12,
                                  height: 12,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF00D9A3),
                                    shape: BoxShape.circle,
                                    boxShadow: [
                                      BoxShadow(
                                        color: const Color(
                                          0xFF00D9A3,
                                        ).withOpacity(0.5),
                                        blurRadius: 8,
                                        spreadRadius: 2,
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 12),
                                const Text(
                                  'Waiting for sender...',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 32),

                          // Instructions
                          Container(
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: const Color(0xFF1A1F3A),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: const Color(0xFF2A3557),
                                width: 1,
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'How to receive files:',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 16),
                                _buildInstructionItem(
                                  '1',
                                  'Make sure both devices are on the same WiFi network',
                                ),
                                const SizedBox(height: 12),
                                _buildInstructionItem(
                                  '2',
                                  'Ask the sender to tap "Send" and select files',
                                ),
                                const SizedBox(height: 12),
                                _buildInstructionItem(
                                  '3',
                                  'Scan the QR code shown on sender\'s device',
                                ),
                                const SizedBox(height: 12),
                                _buildInstructionItem(
                                  '4',
                                  'Accept the transfer to start receiving',
                                ),
                              ],
                            ),
                          ),
                        ] else if (viewModel.receivedFiles.isNotEmpty) ...[
                          // Receiving/Received Files Section
                          const Text(
                            'Received Files',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 24),

                          ...viewModel.receivedFiles.map((file) {
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: _buildReceivedFileItem(
                                context,
                                file,
                                viewModel,
                              ),
                            );
                          }).toList(),
                        ] else ...[
                          // Initial State
                          const SizedBox(height: 40),
                          Container(
                            padding: const EdgeInsets.all(32),
                            decoration: BoxDecoration(
                              color: const Color(0xFF1A1F3A),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: const Color(0xFF2A3557),
                                width: 1,
                              ),
                            ),
                            child: Column(
                              children: [
                                Container(
                                  width: 80,
                                  height: 80,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF2A3557),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: const Icon(
                                    Icons.qr_code_scanner,
                                    size: 40,
                                    color: Color(0xFF5B86E5),
                                  ),
                                ),
                                const SizedBox(height: 24),
                                const Text(
                                  'Ready to receive',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Tap the button below to scan QR code',
                                  style: TextStyle(
                                    color: Colors.white.withOpacity(0.5),
                                    fontSize: 14,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),
                        ],

                        const SizedBox(height: 100),
                      ],
                    ),
                  ),
                ),

                // Bottom Action Buttons
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0A0E27),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 20,
                        offset: const Offset(0, -5),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (!viewModel.isScanning)
                        SizedBox(
                          width: double.infinity,
                          height: 56,
                          child: ElevatedButton.icon(
                            onPressed: viewModel.isLoading
                                ? null
                                : () {
                                    _startScanning(context, viewModel);
                                  },
                            icon: const Icon(Icons.qr_code_scanner),
                            label: Text(
                              viewModel.receivedFiles.isEmpty
                                  ? 'Scan QR Code'
                                  : 'Scan Another',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF5B86E5),
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              elevation: 0,
                            ),
                          ),
                        )
                      else
                        SizedBox(
                          width: double.infinity,
                          height: 56,
                          child: ElevatedButton(
                            onPressed: () {
                              viewModel.stopScanning();
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFE74C3C),
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              elevation: 0,
                            ),
                            child: const Text(
                              'Cancel',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildInstructionItem(String number, String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color: const Color(0xFF5B86E5),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Text(
              number,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              color: Colors.white.withOpacity(0.8),
              fontSize: 14,
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildReceivedFileItem(
    BuildContext context,
    TransferFile file,
    ReceiveViewModel viewModel,
  ) {
    final extension = file.name.split('.').last.toLowerCase();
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
                  file.name.length > 30
                      ? '${file.name.substring(0, 27)}...'
                      : file.name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  _formatFileSize(file.size),
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.5),
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.check_circle, color: Color(0xFF00D9A3), size: 24),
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

  void _startScanning(BuildContext context, ReceiveViewModel viewModel) async {
    viewModel.startScanning();

    try {
      // Navigate to QR scanner screen
      final result = await Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const QRScannerScreen()),
      );

      if (result == null) {
        viewModel.stopScanning();
        return;
      }

      // Parse QR code data
      final qrData = result as Map<String, dynamic>;

      // Show loading while connecting
      viewModel.setLoading(true);

      // Connect and receive files
      await viewModel.connectAndReceiveFiles(qrData);

      viewModel.setLoading(false);
      viewModel.stopScanning();

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Successfully received ${viewModel.receivedFiles.length} file(s)',
            ),
            backgroundColor: const Color(0xFF00D9A3),
            duration: const Duration(seconds: 2),
          ),
        );
      }
    } catch (e) {
      viewModel.setLoading(false);
      viewModel.stopScanning();
      viewModel.setError(e.toString());

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: ${e.toString()}'),
            backgroundColor: const Color(0xFFE74C3C),
            duration: const Duration(seconds: 3),
          ),
        );
      }
    }
  }
}
