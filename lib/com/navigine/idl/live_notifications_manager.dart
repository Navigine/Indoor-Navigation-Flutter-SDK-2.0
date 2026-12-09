import 'dart:ffi';
import 'package:meta/meta.dart';
import 'package:navigine_sdk/com/_library_context.dart' as __lib;
import 'package:navigine_sdk/com/exception.dart' as exception;
import 'package:navigine_sdk/com/navigine/idl/live_notifications_listener.dart';

part 'live_notifications_manager.impl.dart';
/// Streams tracked notifications via HTTP snapshot and MQTT updates.
/// Referenced from [TrackingSdk].
/// **Note:** Requires ApplicationManager.setAppId before HTTP snapshot and MQTT start.
/// MQTT uses RabbitMQ token auth (access token from AuthManager as password).
abstract class LiveNotificationsManager implements Finalizable {

    /// Adds [LiveNotificationsListener].
    /// **Note:** Do not forget to remove listener if it is no longer needed!
    void addLiveNotificationsListener(LiveNotificationsListener listener);

    /// Removes previously added [LiveNotificationsListener].
    void removeLiveNotificationsListener(LiveNotificationsListener listener);



}
