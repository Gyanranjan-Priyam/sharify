import 'package:flutter/material.dart';
import '../core/constants/app_sizes.dart';

/// Widget for displaying discovered devices
class DeviceTile extends StatelessWidget {
  final String deviceName;
  final String deviceIP;
  final VoidCallback onTap;
  final bool isConnecting;

  const DeviceTile({
    super.key,
    required this.deviceName,
    required this.deviceIP,
    required this.onTap,
    this.isConnecting = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: AppSizes.cardElevation,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.radiusM),
      ),
      child: ListTile(
        onTap: isConnecting ? null : onTap,
        leading: Icon(Icons.phone_android, size: AppSizes.iconL),
        title: Text(deviceName),
        subtitle: Text(deviceIP),
        trailing: isConnecting
            ? const SizedBox(
                width: AppSizes.iconM,
                height: AppSizes.iconM,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : const Icon(Icons.chevron_right),
      ),
    );
  }
}
