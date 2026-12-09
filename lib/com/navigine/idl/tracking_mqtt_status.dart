import 'dart:ffi';
import 'package:ffi/ffi.dart';

part 'tracking_mqtt_status.impl.dart';
/// Broker link state of the tracking SDK.
/// Referenced from [TrackingStatusListener].
enum TrackingMqttStatus {
    /// No tracking session. The client is not opening a broker connection.
    IDLE,
    /// Session is up and the first CONNECT for the current access token is in progress.
    CONNECTING,
    /// Broker accepted the connection.
    ONLINE,
    /// Link dropped or CONNECT failed. Retrying with the same access token.
    RECONNECTING,
    /// Session is up, but the broker rejected credentials. Waiting for a new access token.
    OFFLINE,
}
