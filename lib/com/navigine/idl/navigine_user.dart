import 'dart:ffi';
import 'package:ffi/ffi.dart';
import 'package:navigine_sdk/com/_library_context.dart' as __lib;
import 'package:navigine_sdk/com/native_types.dart';
import 'package:navigine_sdk/com/to_native.dart';
import 'package:navigine_sdk/com/to_platform.dart';

part 'navigine_user.impl.dart';
/// Authenticated Navigine user.
/// Referenced from: [NavigineAuthManager]
class NavigineUser {
    /// Default constructor.
    NavigineUser(this.id, this.email, this.userHash, this.name, this.company, this.role, this.active, this.licenseType, this.licenseExpiresAt, this.language);
    /// User identifier. 0 if the session was created from user.hash only.
    int id;
    /// User email.
    String email;
    /// User hash (session key) in format XXXX-XXXX-XXXX-XXXX.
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

    @override
    int get hashCode => Object.hashAll([id, email, userHash, name, company, role, active, licenseType, licenseExpiresAt, language]);

    @override
    bool operator==(covariant NavigineUser other) {
        if (identical(this, other)) {
            return true;
        }
        return id == other.id && email == other.email && userHash == other.userHash && name == other.name && company == other.company && role == other.role && active == other.active && licenseType == other.licenseType && licenseExpiresAt == other.licenseExpiresAt && language == other.language;
    }
}
