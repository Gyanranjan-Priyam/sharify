// Export the appropriate transfer service based on platform
export 'transfer_service_stub.dart'
    if (dart.library.io) 'transfer_service_mobile.dart'
    if (dart.library.html) 'transfer_service_web.dart';
