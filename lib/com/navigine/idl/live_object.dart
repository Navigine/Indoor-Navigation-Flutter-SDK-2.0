import 'dart:ffi';
import 'package:ffi/ffi.dart';
import 'package:navigine_sdk/com/_library_context.dart' as __lib;
import 'package:navigine_sdk/com/containers__conversion.dart';
import 'package:navigine_sdk/com/lazy_list.dart';
import 'package:navigine_sdk/com/lazy_map.dart';

part 'live_object.impl.dart';
/// Live tracked object position from IMT HTTP snapshot or MQTT update.
/// Referenced from: [LiveDataListener]
class LiveObject {
    /// Default constructor.
    LiveObject(this.id, this.appId, this.sublocationId, this.x, this.y, this.lastActiveTime, this.zoneGuids);
    /// Unique object identifier.
    int id;
    /// Application id this object belongs to.
    int appId;
    /// Sublocation identifier of the last known position.
    int sublocationId;
    /// Normalized X coordinate (kx) within the sublocation, typically in [0, 1].
    double x;
    /// Normalized Y coordinate (ky) within the sublocation, typically in [0, 1].
    double y;
    /// Unix timestamp (seconds) of the last activity.
    int lastActiveTime;
    /// Zone membership from MQTT `zone_guids` (Zone.guid values, not Zone.id).
    /// null = unknown (typical HTTP snapshot — layer resolves via point-in-polygon);
    /// some([]) / some(guids) = known from MQTT (do not recompute via geometry).
    List<int>? zoneGuids;
}
