import 'dart:ffi';
import 'package:ffi/ffi.dart';
import 'package:navigine_sdk/com/_library_context.dart' as __lib;
import 'package:navigine_sdk/com/native_types.dart';
import 'package:navigine_sdk/com/navigine/idl/live_notification_payload.dart';
import 'package:navigine_sdk/com/to_native.dart';
import 'package:navigine_sdk/com/to_platform.dart';

part 'live_notification.impl.dart';
/// Live tracked notification from HTTP snapshot or MQTT.
/// Referenced from: [LiveNotificationsListener]
class LiveNotification {
    /// Default constructor.
    LiveNotification(this.uid, this.appId, this.conditionId, this.conditionType, this.conditionPriority, this.conditionPayload, this.deviceId, this.deviceMac, this.groupId, this.objectId, this.objectTtl, this.scenarioId, this.timestamp, this.zoneEventUid, this.zoneGuid, this.zoneLocationId, this.zoneSublocationId, this.zoneTimeout);
    /// Unique notification identifier.
    String uid;
    /// Application id.
    int appId;
    /// Related condition id.
    int conditionId;
    /// Condition type, e.g. ENTRY / EXIT / STANDING.
    String conditionType;
    /// Condition priority, e.g. LOW / MEDIUM / HIGH.
    String conditionPriority;
    /// Animation / sound payload.
    LiveNotificationPayload conditionPayload;
    /// Related device id.
    int deviceId;
    /// Device MAC address.
    String deviceMac;
    /// Related group id.
    int groupId;
    /// Related object id.
    int objectId;
    /// Object TTL seconds from notification.
    int objectTtl;
    /// Scenario id, or 0 if none.
    int scenarioId;
    /// Event timestamp in unix milliseconds.
    int timestamp;
    /// Zone event unique identifier.
    String zoneEventUid;
    /// Zone GUID.
    int zoneGuid;
    /// Zone location id.
    int zoneLocationId;
    /// Zone sublocation id.
    int zoneSublocationId;
    /// Zone timeout seconds.
    int zoneTimeout;
}
