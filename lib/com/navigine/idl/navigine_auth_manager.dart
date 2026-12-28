import 'dart:ffi';
import 'package:meta/meta.dart';
import 'package:navigine_sdk/com/_library_context.dart' as __lib;
import 'package:navigine_sdk/com/exception.dart' as exception;
import 'package:navigine_sdk/com/native_types.dart';
import 'package:navigine_sdk/com/navigine/idl/navigine_auth_listener.dart';
import 'package:navigine_sdk/com/navigine/idl/navigine_user.dart';
import 'package:navigine_sdk/com/navigine/idl/oauth_provider.dart';
import 'package:navigine_sdk/com/to_native.dart';
import 'package:navigine_sdk/com/to_platform.dart';

part 'navigine_auth_manager.impl.dart';
/// Manages Navigine authentication via password, OAuth id token, or refresh token.
/// The application obtains a Google or Microsoft id token with the platform SDK,
/// then calls loginWithOAuth. NavigineSdk applies the resulting user hash.
/// On-prem servers without OAuth keep using setUserHash or loginWithPassword.
/// Referenced from [NavigineSdk].
/// **Note:** SDK holds objects by weak references. You need
/// to have strong references to them somewhere in the client code.
abstract class NavigineAuthManager implements Finalizable {

    /// Adds [NavigineAuthListener].
    /// **Note:** Do not forget to remove listener if it is no longer needed!
    void addAuthListener(NavigineAuthListener listener);
    /// Removes previously added [NavigineAuthListener].
    void removeAuthListener(NavigineAuthListener listener);
    /// Logs in with email and password. On success, refresh token is delivered via listener.
    void loginWithPassword(String email, String password);
    /// Exchanges a Google or Microsoft id token for a Navigine session.
    /// [provider] Identity provider that issued the id token.
    /// [idToken] Id token from the platform Google / Microsoft SDK.
    void loginWithOAuth(OauthProvider provider, String idToken);
    /// Logs in with a previously obtained refresh token. On success, updated refresh token is delivered via listener.
    void loginWithRefreshToken(String refreshToken);
    /// Clears the current auth session and the SDK user hash.
    void logout();
    /// Current user, or null if not logged in.
    NavigineUser? getUser();


}
