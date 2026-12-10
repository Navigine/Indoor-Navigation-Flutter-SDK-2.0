import 'dart:ffi';
import 'package:navigine_sdk/com/_library_context.dart' as __lib;
import 'package:navigine_sdk/com/_weak_map.dart' as weak_map;
import 'package:navigine_sdk/com/exception.dart' as exception;
import 'package:navigine_sdk/com/navigine/idl/tracking_auth_status.dart';
import 'package:navigine_sdk/com/navigine/idl/tracking_mqtt_status.dart';

part 'tracking_status_listener.impl.dart';
/// Callbacks for tracking SDK status.
/// Referenced from [TrackingSdk].
/// **Note:** The callbacks are invoked in the UI thread.
abstract class TrackingStatusListener {

    /// Called when the MQTT broker link state changes.
    /// [status] [TrackingMqttStatus].
    void onMqttStatusChanged(TrackingMqttStatus status);

    /// Called when the authentication state changes.
    /// [status] [TrackingAuthStatus].
    void onAuthStatusChanged(TrackingAuthStatus status);



}
