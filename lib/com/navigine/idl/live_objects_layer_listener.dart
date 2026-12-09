import 'dart:ffi';
import 'package:navigine_sdk/com/_library_context.dart' as __lib;
import 'package:navigine_sdk/com/_weak_map.dart' as weak_map;
import 'package:navigine_sdk/com/containers__conversion.dart';
import 'package:navigine_sdk/com/exception.dart' as exception;
import 'package:navigine_sdk/com/lazy_list.dart';
import 'package:navigine_sdk/com/lazy_map.dart';
import 'package:navigine_sdk/com/navigine/idl/live_tracked_object_info.dart';
import 'package:navigine_sdk/com/navigine/idl/live_zone_click_info.dart';

part 'live_objects_layer_listener.impl.dart';
/// @group classes
/// @group location_view
/// Listener for taps on live object icons, clusters, and zone count badges.
/// Referenced from: [LiveObjectsLayer]
abstract class LiveObjectsLayerListener {

    /// Called when the user taps a single live object icon.
    void onObjectClick(LiveTrackedObjectInfo info);

    /// Called when the user taps a cluster of live object icons.
    /// [infos] Domain payloads for icons currently in the cluster (order unspecified).
    void onClusterClick(List<LiveTrackedObjectInfo> infos);

    /// Called when the user taps a zone count badge in zonal mode.
    /// [info] Zone id/name and objects currently counted in that zone (may be empty).
    void onZoneClick(LiveZoneClickInfo info);



}
