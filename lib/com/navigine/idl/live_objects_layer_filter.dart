import 'dart:ffi';
import 'package:ffi/ffi.dart';
import 'package:navigine_sdk/com/_library_context.dart' as __lib;
import 'package:navigine_sdk/com/containers__conversion.dart';
import 'package:navigine_sdk/com/lazy_list.dart';
import 'package:navigine_sdk/com/lazy_map.dart';

part 'live_objects_layer_filter.impl.dart';
/// @group classes
/// @group location_view
/// Filter for what [LiveObjectsLayer] draws on the map.
/// Each field is an optional allow-list:
/// - `null` / omitted — show all items of that kind
/// - empty list — show none (0 selected)
/// - non-empty list — show only matching ids (IN)
/// Object icons must pass both `objectIds` and `groupIds` (AND).
/// An object passes the group filter if its [TrackedObject].groupId
/// is in `groupIds`. Objects without a group are hidden when `groupIds` is a non-null list.
/// `zoneIds` only affects zone polygons, not whether object icons are inside a zone.
/// Referenced from: [LiveObjectsLayer]
class LiveObjectsLayerFilter {
    /// Default constructor.
    LiveObjectsLayerFilter(this.zoneIds, this.groupIds, this.objectIds);
    /// Zone polygon allow-list. `null` = all zones; `[]` = none; else zone ids.
    List<int>? zoneIds;
    /// Group allow-list for object icons. `null` = all groups; `[]` = none;
    /// else object is visible if its groupId matches.
    List<int>? groupIds;
    /// Object icon allow-list. `null` = all objects; `[]` = none; else object ids.
    List<int>? objectIds;
}
