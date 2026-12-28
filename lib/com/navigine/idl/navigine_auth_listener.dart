import 'dart:ffi';
import 'package:navigine_sdk/com/_library_context.dart' as __lib;
import 'package:navigine_sdk/com/_weak_map.dart' as weak_map;
import 'package:navigine_sdk/com/exception.dart' as exception;
import 'package:navigine_sdk/com/native_types.dart';
import 'package:navigine_sdk/com/to_native.dart';
import 'package:navigine_sdk/com/to_platform.dart';
import 'package:navigine_sdk/error.dart';

part 'navigine_auth_listener.impl.dart';
/// Callbacks for Navigine authentication.
/// Referenced from [NavigineAuthManager].
/// **Note:** The callbacks are invoked in the UI thread.
abstract class NavigineAuthListener {

    /// Called when a new refresh token has been obtained. Persist it to restore the session later.
    /// [token] Refresh token string to store.
    void onTokenUpdated(String token);
    /// Called when the SDK has applied the authenticated user hash.
    /// [userHash] User hash now used by NavigineSdk.
    void onAuthorized(String userHash);
    /// Called when auth failed.
    /// [error] [Error] with message and stable getCode():
    /// - 1 (`invalid_credentials`) — wrong email/password
    /// - 2 (`invalid_refresh_token`) — refresh token unusable; clear session and re-login
    /// - 3 (`expired_refresh_token`) — refresh token rejected; clear session and re-login
    /// - 4 (`invalid_oauth_token`) — identity-provider token rejected
    /// - 5 (`oauth_unavailable`) — server has no OAuth endpoint; use setUserHash or password login
    /// - 6 (`domains_unavailable`) — `/mobile/domains` failed and no cached config exists
    void onAuthError(Error error);


}
