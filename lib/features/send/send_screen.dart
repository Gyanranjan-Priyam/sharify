import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:file_picker/file_picker.dart';
import 'dart:io';
import 'dart:convert';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'send_viewmodel.dart';
import '../../data/models/transfer_file.dart';

class SendScreen extends StatelessWidget {
  const SendScreen({super.key});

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
          'Send Files',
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
      body: Consumer<SendViewModel>(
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
                        // QR Code Section
                        if (viewModel.qrData != null) ...[
                          const Text(
                            'Scan QR Code to Receive',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 24),
                          Container(
                            padding: const EdgeInsets.all(24),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(24),
                            ),
                            child: QrImageView(
                              data: viewModel.qrData!,
                              version: QrVersions.auto,
                              size: 280.0,
                              backgroundColor: Colors.white,
                              errorCorrectionLevel: QrErrorCorrectLevel.H,
                            ),
                          ),
                          const SizedBox(height: 24),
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
                                  'Waiting for connection...',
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
                        ],

                        // Selected Files Section
                        if (viewModel.hasSelectedFiles) ...[
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Selected Files (${viewModel.selectedFiles.length})',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              TextButton(
                                onPressed: () {
                                  viewModel.clearFiles();
                                },
                                child: const Text(
                                  'Clear All',
                                  style: TextStyle(
                                    color: Color(0xFFE74C3C),
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          ...viewModel.selectedFiles.map((file) {
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: _buildFileItem(context, file, viewModel),
                            );
                          }).toList(),
                        ] else ...[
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
                                    Icons.upload_file,
                                    size: 40,
                                    color: Color(0xFF5B86E5),
                                  ),
                                ),
                                const SizedBox(height: 24),
                                const Text(
                                  'No files selected',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Tap the button below to select files',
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
                      if (viewModel.hasSelectedFiles &&
                          viewModel.qrData == null)
                        SizedBox(
                          width: double.infinity,
                          height: 56,
                          child: ElevatedButton(
                            onPressed: viewModel.isLoading
                                ? null
                                : () {
                                    _generateQRCode(context, viewModel);
                                  },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF5B86E5),
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              elevation: 0,
                            ),
                            child: viewModel.isLoading
                                ? const SizedBox(
                                    width: 24,
                                    height: 24,
                                    child: CircularProgressIndicator(
                                      color: Colors.white,
                                      strokeWidth: 2,
                                    ),
                                  )
                                : const Text(
                                    'Generate QR Code',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                          ),
                        ),
                      if (!viewModel.hasSelectedFiles ||
                          viewModel.qrData != null)
                        SizedBox(
                          width: double.infinity,
                          height: 56,
                          child: ElevatedButton.icon(
                            onPressed: () {
                              _pickFiles(context, viewModel);
                            },
                            icon: const Icon(Icons.add),
                            label: Text(
                              viewModel.hasSelectedFiles
                                  ? 'Add More Files'
                                  : 'Select Files',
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

  Widget _buildFileItem(
    BuildContext context,
    TransferFile file,
    SendViewModel viewModel,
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
          IconButton(
            icon: const Icon(Icons.close, color: Color(0xFFE74C3C)),
            onPressed: () {
              viewModel.removeFile(file.id);
            },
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

  void _pickFiles(BuildContext context, SendViewModel viewModel) async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        allowMultiple: true,
        type: FileType.any,
        withData: kIsWeb, // Load bytes on web
      );

      if (result != null && result.files.isNotEmpty) {
        final List<TransferFile> selectedFiles = [];

        for (var platformFile in result.files) {
          int fileSize;
          String filePath;

          if (kIsWeb) {
            // On web, use bytes instead of path
            if (platformFile.bytes != null) {
              fileSize = platformFile.bytes!.length;
              filePath = platformFile.name; // Use name as path on web
            } else {
              continue; // Skip if no bytes available
            }
          } else {
            // On mobile/desktop, use path
            if (platformFile.path != null) {
              final file = File(platformFile.path!);
              fileSize = await file.length();
              filePath = platformFile.path!;
            } else {
              continue; // Skip if no path available
            }
          }

          selectedFiles.add(
            TransferFile(
              id:
                  DateTime.now().millisecondsSinceEpoch.toString() +
                  selectedFiles.length.toString(),
              name: platformFile.name,
              size: fileSize,
              path: filePath,
              mimeType: _getMimeType(platformFile.name),
              bytes: kIsWeb ? platformFile.bytes : null,
            ),
          );
        }

        if (selectedFiles.isNotEmpty) {
          viewModel.addFiles(selectedFiles);

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('${selectedFiles.length} file(s) selected'),
              backgroundColor: const Color(0xFF5B86E5),
              duration: const Duration(seconds: 2),
            ),
          );
        }
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error picking files: $e'),
          backgroundColor: const Color(0xFFE74C3C),
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  String _getMimeType(String fileName) {
    final extension = fileName.split('.').last.toLowerCase();

    // Image types
    if (['jpg', 'jpeg'].contains(extension)) return 'image/jpeg';
    if (extension == 'png') return 'image/png';
    if (extension == 'gif') return 'image/gif';
    if (extension == 'bmp') return 'image/bmp';
    if (extension == 'webp') return 'image/webp';

    // Video types
    if (extension == 'mp4') return 'video/mp4';
    if (extension == 'avi') return 'video/x-msvideo';
    if (extension == 'mov') return 'video/quicktime';
    if (extension == 'mkv') return 'video/x-matroska';

    // Audio types
    if (extension == 'mp3') return 'audio/mpeg';
    if (extension == 'wav') return 'audio/wav';
    if (extension == 'm4a') return 'audio/mp4';

    // Document types
    if (extension == 'pdf') return 'application/pdf';
    if (['doc', 'docx'].contains(extension)) return 'application/msword';
    if (['xls', 'xlsx'].contains(extension)) return 'application/vnd.ms-excel';
    if (extension == 'txt') return 'text/plain';

    // Archive types
    if (extension == 'zip') return 'application/zip';
    if (extension == 'rar') return 'application/x-rar-compressed';
    if (extension == '7z') return 'application/x-7z-compressed';

    return 'application/octet-stream';
  }

  void _generateQRCode(BuildContext context, SendViewModel viewModel) async {
    viewModel.setLoading(true);

    try {
      // Create transfer session
      final session = viewModel.createSession(viewModel.selectedFiles);

      // Start server
      final connectionInfo = await viewModel.startServer(session);

      // Generate QR code with connection info
      final qrData = jsonEncode(connectionInfo);
      viewModel.setQRData(qrData);

      viewModel.setLoading(false);

      final platform = kIsWeb
          ? 'Open this app in another tab/window to receive'
          : 'Ready to scan on receiving device';

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('QR Code generated! $platform'),
            backgroundColor: const Color(0xFF00D9A3),
            duration: const Duration(seconds: 2),
          ),
        );
      }
    } catch (e) {
      viewModel.setLoading(false);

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
