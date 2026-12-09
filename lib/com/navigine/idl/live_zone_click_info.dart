import 'dart:ffi';
import 'package:ffi/ffi.dart';
import 'package:navigine_sdk/com/_library_context.dart' as __lib;
import 'package:navigine_sdk/com/containers__conversion.dart';
import 'package:navigine_sdk/com/lazy_list.dart';
import 'package:navigine_sdk/com/lazy_map.dart';
import 'package:navigine_sdk/com/native_types.dart';
import 'package:navigine_sdk/com/navigine/idl/live_tracked_object_info.dart';
import 'package:navigine_sdk/com/to_native.dart';
import 'package:navigine_sdk/com/to_platform.dart';

part 'live_zone_click_info.impl.dart';
/// @group classes
/// @group location_view
/// Domain payload for a zone count badge selected on the map.
/// Built by [LiveObjectsLayer] when the user taps a badge in
/// [LiveObjectsLayerMode].zones.
class LiveZoneClickInfo {
    /// Default constructor.
    LiveZoneClickInfo(this.zoneId, this.zoneName, this.objects);
    /// Zone.id of the tapped badge.
    int zoneId;
    /// Zone display name from the location archive (may be empty).
    String zoneName;
    /// Objects currently counted in the zone (order unspecified). May be empty.
    List<LiveTrackedObjectInfo> objects;
}
