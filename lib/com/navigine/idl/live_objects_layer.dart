import 'dart:ffi';
import 'package:meta/meta.dart';
import 'package:navigine_sdk/com/_library_context.dart' as __lib;
import 'package:navigine_sdk/com/exception.dart' as exception;
import 'package:navigine_sdk/com/navigine/idl/live_objects_layer_filter.dart';
import 'package:navigine_sdk/com/navigine/idl/live_objects_layer_listener.dart';
import 'package:navigine_sdk/com/navigine/idl/live_objects_layer_mode.dart';
import 'package:navigine_sdk/com/weak_interface_wrapper.dart' as weak_interface_wrapper;

part 'live_objects_layer.impl.dart';
/// @group classes
/// @group location_view
/// Layer that renders live tracked objects from [LiveDataManager]
/// as icons on a [LocationWindow], and draws polygonal zones of the
/// active sublocation from [Sublocation].getZones.
/// Filters icons by the active sublocation, animates same-floor moves, and optionally
/// clusters nearby icons. Obtain via [TrackingSdk].getLiveObjectsLayer.
/// Pin style (color, size, icon URL) comes from [ObjectListManager].
/// Defaults: white fill, normal size (20px), 2px black stroke.
/// Optional footprints (tracks) are polylines along recent live positions on the same
/// sublocation. Color comes from [TrackedObject].trackColor
/// (`attributes.color`); default white. Disabled by default; enable with
/// [setTracksEnabled]. History is capped (last 100 points) and
/// resets on floor change or when the live object disappears.
/// Rendering mode ([setMode]):
/// - `objects` (default): icons (+ optional tracks) and zone polygons.
/// - `zones`: hides icons/tracks; keeps zone polygons; shows a count badge at each
/// zone centroid (including 0). Counts use [LiveObject].zoneGuids
/// when present; otherwise point-in-polygon against zone polygons.
/// Zones use [Zone] polygon, color (`#RRGGBB`, e.g. `#99FF66`) with fill alpha 0.8
/// via [PolygonMapObject].setColor, and name as title.
/// They follow the same visibility as the layer ([setVisible]).
/// Map content can be narrowed with [setFilter]
/// ([LiveObjectsLayerFilter]): object ids, group ids, zone ids.
/// Default filter shows everything (`null` allow-lists).
/// Taps are handled by the layer: view tap → `pickMapObjectAt` →
/// [LiveObjectsLayerListener] with
/// [LiveTrackedObjectInfo] for icons and clusters, and
/// [LiveZoneClickInfo] for zone count badges.
/// **Note:** The location window owns the native layer (platform proxies use weak_ptr).
/// Keep the view while you need the API; do not rely on Java/ObjC fields
/// alone to keep the C++ object alive.
/// **Note:** Call from the UI thread.
abstract class LiveObjectsLayer implements Finalizable {

    /// Shows or hides live object icons. Hidden layer keeps receiving live updates.
    void setVisible(bool visible);

    /// Returns true if live object icons are visible.
    bool isVisible();

    /// Enables or disables clustering of live object icons. Default: true.
    void setClusteringEnabled(bool enabled);

    /// Returns whether clustering is enabled.
    bool isClusteringEnabled();

    /// Enables or disables footprint tracks for live objects. Default: false.
    void setTracksEnabled(bool enabled);

    /// Returns whether footprint tracks are enabled.
    bool isTracksEnabled();

    /// Sets rendering mode. Default: [LiveObjectsLayerMode].objects.
    void setMode(LiveObjectsLayerMode mode);

    /// Returns the current rendering mode.
    LiveObjectsLayerMode getMode();

    /// Sets which objects, groups and zones are drawn.
    /// [filter] Allow-lists; see [LiveObjectsLayerFilter].
    /// Replaces the previous filter and immediately re-syncs map objects.
    void setFilter(LiveObjectsLayerFilter filter);

    /// Returns the current map filter. Default: all allow-lists are null (show all).
    LiveObjectsLayerFilter getFilter();

    /// Adds a listener for icon/cluster/zone-badge taps.
    void addLiveObjectsLayerListener(LiveObjectsLayerListener listener);

    /// Removes a previously added tap listener.
    void removeLiveObjectsLayerListener(LiveObjectsLayerListener listener);

    bool isValid();



}
