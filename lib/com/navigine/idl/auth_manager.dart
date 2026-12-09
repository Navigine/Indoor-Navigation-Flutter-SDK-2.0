import 'dart:ffi';
import 'package:meta/meta.dart';
import 'package:navigine_sdk/com/_library_context.dart' as __lib;
import 'package:navigine_sdk/com/exception.dart' as exception;
import 'package:navigine_sdk/com/native_types.dart';
import 'package:navigine_sdk/com/navigine/idl/tracking_auth_listener.dart';
import 'package:navigine_sdk/com/navigine/idl/tracking_user.dart';
import 'package:navigine_sdk/com/to_native.dart';
import 'package:navigine_sdk/com/to_platform.dart';

part 'auth_manager.impl.dart';
/// Manages tracking authentication via login/password or refresh token.
/// Referenced from [TrackingSdk].
abstract class AuthManager implements Finalizable {

    /// Adds [TrackingAuthListener].
    /// **Note:** Do not forget to remove listener if it is no longer needed!
    void addAuthListener(TrackingAuthListener listener);

    /// Removes previously added [TrackingAuthListener].
    void removeAuthListener(TrackingAuthListener listener);

    /// Logs in with email and password. On success, refresh token is delivered via listener.
    void loginWithPassword(String email, String password);

    /// Logs in with a previously obtained refresh token. On success, updated refresh token is delivered via listener.
    void loginWithRefreshToken(String refreshToken);

    /// Current user from access JWT userData, or null if not logged in.
    /// Returns [TrackingUser] parsed from the latest access token.
    TrackingUser? getUser();



}
