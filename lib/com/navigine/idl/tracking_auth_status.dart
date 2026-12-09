import 'dart:ffi';
import 'package:ffi/ffi.dart';

part 'tracking_auth_status.impl.dart';
/// Authentication state of the tracking SDK.
/// Referenced from [TrackingStatusListener].
enum TrackingAuthStatus {
    /// No session. Also the state while a password login is in progress or has failed.
    LOGGED_OUT,
    /// An access token is available.
    AUTHENTICATED,
    /// Access token was invalidated or a refresh-token login is in progress.
    REFRESHING,
    /// Refresh token was rejected. The session is cleared.
    EXPIRED,
}
