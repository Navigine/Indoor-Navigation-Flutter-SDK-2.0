import 'dart:ffi';
import 'package:ffi/ffi.dart';

part 'oauth_provider.impl.dart';
/// Identity provider whose id token is exchanged for a Navigine session.
/// Referenced from [NavigineAuthManager].
enum OauthProvider {
    /// Google id token.
    GOOGLE,
    /// Microsoft id token.
    MICROSOFT,
}
