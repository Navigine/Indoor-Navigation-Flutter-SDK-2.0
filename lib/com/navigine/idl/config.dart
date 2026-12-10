import 'dart:ffi';
import 'package:ffi/ffi.dart';
import 'package:navigine_sdk/com/_library_context.dart' as __lib;
import 'package:navigine_sdk/com/native_types.dart';
import 'package:navigine_sdk/com/to_native.dart';
import 'package:navigine_sdk/com/to_platform.dart';

part 'config.impl.dart';
/// Server endpoints for tracking SDK.
/// Referenced from: [TrackingSdk]
class Config {
    /// Default constructor.
    Config(this.authServer, this.clientServer, this.trackingServer);
    /// Auth server origin (without /auth), e.g. https://ips.navigine.com
    String authServer;
    /// Client API origin (without /client), e.g. https://ips.navigine.com
    String clientServer;
    /// Tracking / IMT API origin (without /tracking), e.g. https://rtls.navigine.com
    String trackingServer;
}
