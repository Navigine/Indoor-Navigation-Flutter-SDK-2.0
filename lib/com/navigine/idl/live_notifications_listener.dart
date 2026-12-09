import 'dart:ffi';
import 'package:navigine_sdk/com/_library_context.dart' as __lib;
import 'package:navigine_sdk/com/_weak_map.dart' as weak_map;
import 'package:navigine_sdk/com/exception.dart' as exception;
import 'package:navigine_sdk/com/navigine/idl/live_notification.dart';
import 'package:navigine_sdk/error.dart';

part 'live_notifications_listener.impl.dart';
/// Callbacks for live tracked notifications.
/// Referenced from [LiveNotificationsManager].
/// **Note:** The callbacks are invoked in the UI thread.
abstract class LiveNotificationsListener {

    /// Called for each notification from HTTP snapshot or MQTT.
    void onNotificationReceived(LiveNotification notification);

    /// Called if unable to load notifications or MQTT fails critically.
    void onLiveNotificationsFailed(Error error);



}
