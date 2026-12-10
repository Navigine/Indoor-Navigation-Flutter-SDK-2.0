import 'dart:ffi';
import 'package:ffi/ffi.dart';
import 'package:navigine_sdk/com/_library_context.dart' as __lib;
import 'package:navigine_sdk/com/native_types.dart';
import 'package:navigine_sdk/com/to_native.dart';
import 'package:navigine_sdk/com/to_platform.dart';

part 'tracking_user.impl.dart';
/// Authenticated user profile extracted from access JWT userData.
/// Referenced from: [AuthManager]
class TrackingUser {
    /// Default constructor.
    TrackingUser(this.id, this.email, this.userHash, this.name, this.company, this.role, this.active, this.licenseType, this.licenseExpiresAt, this.language);
    /// User identifier.
    int id;
    /// User email.
    String email;
    /// User hash (session key).
    String userHash;
    /// Display name.
    String name;
    /// Company name.
    String company;
    /// Global role (e.g. ROLE_ROOT).
    String role;
    /// Whether the user account is active.
    bool active;
    /// License type (e.g. professional).
    String licenseType;
    /// Unix timestamp (seconds) when the license expires, or null if unlimited/unknown.
    int? licenseExpiresAt;
    /// Preferred UI language code (e.g. en).
    String language;
}
