// Platform-specific transfer service
// This file exports the appropriate implementation based on the platform
export 'transfer_service_stub.dart'
    if (dart.library.io) 'transfer_service_mobile.dart'
    if (dart.library.html) 'transfer_service_web.dart';
