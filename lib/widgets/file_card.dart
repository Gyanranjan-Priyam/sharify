import 'package:flutter/material.dart';
import '../core/constants/app_sizes.dart';
import '../core/utils/file_utils.dart';
import '../data/models/transfer_file.dart';

/// Widget for displaying file information in a card
class FileCard extends StatelessWidget {
  final TransferFile file;
  final VoidCallback? onRemove;
  final VoidCallback? onTap;
  final bool showRemoveButton;

  const FileCard({
    super.key,
    required this.file,
    this.onRemove,
    this.onTap,
    this.showRemoveButton = true,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: AppSizes.cardElevation,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.radiusM),
      ),
      child: ListTile(
        onTap: onTap,
        leading: Icon(_getFileIcon(), size: AppSizes.iconL),
        title: Text(file.name, maxLines: 1, overflow: TextOverflow.ellipsis),
        subtitle: Text(
          FileUtils.formatFileSize(file.size),
          style: Theme.of(context).textTheme.bodySmall,
        ),
        trailing: showRemoveButton && onRemove != null
            ? IconButton(icon: const Icon(Icons.close), onPressed: onRemove)
            : null,
      ),
    );
  }

  IconData _getFileIcon() {
    final ext = FileUtils.getFileExtension(file.name);

    // Images
    if (['.jpg', '.jpeg', '.png', '.gif', '.webp', '.svg'].contains(ext)) {
      return Icons.image;
    }

    // Videos
    if (['.mp4', '.mov', '.avi', '.mkv'].contains(ext)) {
      return Icons.video_file;
    }

    // Audio
    if (['.mp3', '.wav', '.m4a', '.ogg'].contains(ext)) {
      return Icons.audio_file;
    }

    // Documents
    if (['.pdf'].contains(ext)) {
      return Icons.picture_as_pdf;
    }
    if (['.doc', '.docx'].contains(ext)) {
      return Icons.description;
    }
    if (['.xls', '.xlsx'].contains(ext)) {
      return Icons.table_chart;
    }
    if (['.ppt', '.pptx'].contains(ext)) {
      return Icons.slideshow;
    }

    // Archives
    if (['.zip', '.rar', '.7z'].contains(ext)) {
      return Icons.folder_zip;
    }

    // Text
    if (['.txt'].contains(ext)) {
      return Icons.text_snippet;
    }

    // Default
    return Icons.insert_drive_file;
  }
}
