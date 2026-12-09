import 'dart:ffi';
import 'package:ffi/ffi.dart';
import 'package:navigine_sdk/com/_library_context.dart' as __lib;
import 'package:navigine_sdk/com/native_types.dart';
import 'package:navigine_sdk/com/navigine/idl/tracked_condition_animation.dart';
import 'package:navigine_sdk/com/to_native.dart';
import 'package:navigine_sdk/com/to_platform.dart';

part 'live_notification_payload.impl.dart';
/// Payload attached to a live notification (animation / sound).
/// Referenced from: [LiveNotification]
class LiveNotificationPayload {
    /// Default constructor.
    LiveNotificationPayload(this.animation, this.soundFile);
    /// Optional animation settings.
    TrackedConditionAnimation? animation;
    /// Sound file URL, empty if absent/null.
    String soundFile;
}
