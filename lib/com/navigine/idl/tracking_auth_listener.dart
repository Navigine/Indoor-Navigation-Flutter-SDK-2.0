import 'dart:ffi';
import 'package:navigine_sdk/com/_library_context.dart' as __lib;
import 'package:navigine_sdk/com/_weak_map.dart' as weak_map;
import 'package:navigine_sdk/com/exception.dart' as exception;
import 'package:navigine_sdk/com/native_types.dart';
import 'package:navigine_sdk/com/to_native.dart';
import 'package:navigine_sdk/com/to_platform.dart';
import 'package:navigine_sdk/error.dart';

part 'tracking_auth_listener.impl.dart';
/// Callbacks for auth token retrieval status.
/// Referenced from [AuthManager].
/// **Note:** The callbacks are invoked in the UI thread.
abstract class TrackingAuthListener {

    /// Called when a new refresh token has been obtained. Persist it to restore the session later.
    /// [token] Refresh token string to store.
    void onTokenUpdated(String token);

    /// Called when auth failed.
    /// [error] [Error] with message and stable getCode():
    /// - 1 (`invalid_credentials`) — wrong email/password (login 401 or bad login JSON); keep login form
    /// - 2 (`invalid_refresh_token`) — refresh token unusable; clear session and re-login
    /// - 3 (`expired_refresh_token`) — refresh 401; clear session and re-login
    void onAuthError(Error error);



}
