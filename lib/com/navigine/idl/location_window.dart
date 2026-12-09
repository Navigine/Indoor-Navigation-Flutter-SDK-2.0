import 'dart:ffi';
import 'dart:math' as math;
import 'package:meta/meta.dart';
import 'package:navigine_sdk/com/_library_context.dart' as __lib;
import 'package:navigine_sdk/com/containers__conversion.dart';
import 'package:navigine_sdk/com/exception.dart' as exception;
import 'package:navigine_sdk/com/lazy_list.dart';
import 'package:navigine_sdk/com/lazy_map.dart';
import 'package:navigine_sdk/com/native_types.dart';
import 'package:navigine_sdk/com/navigine/idl/animation_type.dart';
import 'package:navigine_sdk/com/navigine/idl/attribution_alignment.dart';
import 'package:navigine_sdk/com/navigine/idl/bounding_box.dart';
import 'package:navigine_sdk/com/navigine/idl/building_listener.dart';
import 'package:navigine_sdk/com/navigine/idl/camera.dart';
import 'package:navigine_sdk/com/navigine/idl/camera_callback.dart';
import 'package:navigine_sdk/com/navigine/idl/camera_listener.dart';
import 'package:navigine_sdk/com/navigine/idl/circle_map_object.dart';
import 'package:navigine_sdk/com/navigine/idl/cluster_map_object_controller.dart';
import 'package:navigine_sdk/com/navigine/idl/debug_flag.dart';
import 'package:navigine_sdk/com/navigine/idl/dotted_polyline_map_object.dart';
import 'package:navigine_sdk/com/navigine/idl/geo_json_import.dart';
import 'package:navigine_sdk/com/navigine/idl/global_point.dart';
import 'package:navigine_sdk/com/navigine/idl/icon_map_object.dart';
import 'package:navigine_sdk/com/navigine/idl/input_listener.dart';
import 'package:navigine_sdk/com/navigine/idl/map_filter_condition.dart';
import 'package:navigine_sdk/com/navigine/idl/map_theme.dart';
import 'package:navigine_sdk/com/navigine/idl/model_map_object.dart';
import 'package:navigine_sdk/com/navigine/idl/operating_mode.dart';
import 'package:navigine_sdk/com/navigine/idl/pick_listener.dart';
import 'package:navigine_sdk/com/navigine/idl/point_batch.dart';
import 'package:navigine_sdk/com/navigine/idl/polygon_map_object.dart';
import 'package:navigine_sdk/com/navigine/idl/polyline_map_object.dart';
import 'package:navigine_sdk/com/navigine/idl/scale_bar_alignment.dart';
import 'package:navigine_sdk/com/navigine/idl/screen_rect.dart';
import 'package:navigine_sdk/com/navigine/idl/sublocation_change_listener.dart';
import 'package:navigine_sdk/com/navigine/idl/tile_provider.dart';
import 'package:navigine_sdk/com/navigine/idl/visible_region.dart';
import 'package:navigine_sdk/com/to_native.dart';
import 'package:navigine_sdk/com/to_platform.dart';
import 'package:navigine_sdk/com/weak_interface_wrapper.dart' as weak_interface_wrapper;
import 'package:navigine_sdk/screen_point.dart';

part 'location_window.impl.dart';
/// Interface for interacting with the location view.
/// Referenced from [LocationView].
abstract class LocationWindow implements Finalizable {

    /// Method is used to switch the location view between sublocations (e.g., floors).
    /// [id] Sublocation unique identifier [Sublocation].
    ///
    /// Example:
    /// ```dart
    /// // Set sublocation ID to switch between floors
    /// _locationWindow!.setSublocationId(1);
    /// print("Set sublocation ID to 1 (first floor)");
    /// ```
    void setSublocationId(int id);

    /// Returns current sublocation ID if set, otherwise null.
    ///
    /// Example:
    /// ```dart
    /// int? currentId = _locationWindow!.getSublocationId();
    /// if (currentId != null) {
    ///  print("Current sublocation id: $currentId");
    /// } else {
    ///  print("Current sublocation id is not set");
    /// }
    /// ```
    int? getSublocationId();

    /// Sets the operating mode of the location view [OperatingMode].
    /// Default: indoor_only.
    ///
    /// Example:
    /// ```dart
    /// _locationWindow!.setOperatingMode(OperatingMode.OUTDOOR_INDOOR);
    /// print("Set operating mode to OUTDOOR_INDOOR");
    /// ```
    void setOperatingMode(OperatingMode mode);

    /// Returns the current operating mode [OperatingMode].
    ///
    /// Example:
    /// ```dart
    /// OperatingMode currentMode = _locationWindow!.getOperatingMode();
    /// print("Current operating mode: $currentMode");
    /// ```
    OperatingMode getOperatingMode();

    /// Attribution text for the outdoor tiles.
    /// Comes from `tileProvider.attribution` when set. A null vector source uses
    /// the OSM default.
    ///
    /// Example:
    /// ```dart
    /// final attribution = _locationWindow!.getAttribution();
    /// print("Attribution: $attribution");
    /// ```
    String getAttribution();

    /// Camera that fits boundingBox into the current focus rect.
    /// Uses `focusRect` when set, otherwise the full viewport. Keeps the current
    /// azimuth and tilt (tilt fit is approximate).
    /// [boundingBox] WGS84 bounding box to enclose.
    ///
    /// Example:
    /// ```dart
    /// BoundingBox boundingBox = BoundingBox(
    ///    GlobalPoint(55.75, 37.61), GlobalPoint(55.76, 37.63));
    /// Camera camera = _locationWindow!.getEnclosingCamera(boundingBox);
    /// print("Camera that fits bounding box: $camera");
    /// ```
    Camera getEnclosingCamera(BoundingBox boundingBox);

    /// Camera that fits boundingBox, with optional overrides.
    /// Null `focusRect` / `azimuth` / `tilt` keep the current window values
    /// (`focusRect` property, current camera). Azimuth and tilt are degrees,
    /// same units as [Camera].
    ///
    /// Example:
    /// ```dart
    /// Camera padded = _locationWindow!.getEnclosingCameraWithFocus(
    ///  boundingBox,
    ///  focus,
    ///  null,
    ///  null,
    /// );
    /// print("Camera that fits bounding box in focus rect: $padded");
    /// ```
    Camera getEnclosingCameraWithFocus(BoundingBox boundingBox, ScreenRect? focusRect, double? azimuth, double? tilt);

    /// Converts screen coordinates (pixels) to WGS84 coordinates.
    /// [point] (x,y) coordinates in screen pixels.
    /// Returns WGS84 coordinates [GlobalPoint].
    ///
    /// Example:
    /// ```dart
    /// ScreenPoint screenPoint = ScreenPoint(100.0, 200.0);
    /// GlobalPoint globalPoint = _locationWindow!.screenPositionToGlobal(screenPoint);
    /// print("Screen position (${screenPoint.x}, ${screenPoint.y}) converted to WGS84: (${globalPoint.latitude}, ${globalPoint.longitude})");
    /// ```
    GlobalPoint screenPositionToGlobal(math.Point<double> point);

    /// Converts WGS84 coordinates to screen coordinates (pixels).
    /// [point] WGS84 coordinates [GlobalPoint].
    /// [clipToViewport] If true, coordinates outside the viewport are clipped to the viewport edge.
    /// Returns (x,y) coordinates in screen pixels.
    ///
    /// Example:
    /// ```dart
    /// GlobalPoint globalPoint2 = GlobalPoint(55.7558, 37.6176);
    /// ScreenPoint screenPoint2 = _locationWindow!.globalToScreenPosition(globalPoint2, true);
    /// print("WGS84 (${globalPoint2.latitude}, ${globalPoint2.longitude}) converted to screen with clipping: (${screenPoint2.x}, ${screenPoint2.y})");
    /// ```
    math.Point<double> globalToScreenPosition(GlobalPoint point, bool clipToViewport);

    /// Creates and adds a circle map object to the location view.
    /// Returns A CircleMapObject instance [CircleMapObject] if successful, null otherwise.
    ///
    /// Example:
    /// ```dart
    /// // Add circle map object
    /// _circleMapObject = _locationWindow!.addCircleMapObject();
    /// print("Added circle map object");
    /// ```
    CircleMapObject addCircleMapObject();

    /// Removes a circle map object from the location view.
    /// [circleMapObject] The circle map object instance [CircleMapObject].
    /// Returns true if the operation is successful, false otherwise.
    ///
    /// Example:
    /// ```dart
    /// // Remove circle map object
    /// if (_circleMapObject != null) {
    ///  bool removed = _locationWindow!.removeCircleMapObject(_circleMapObject!);
    ///  print("Removed circle map object: $removed");
    ///  _circleMapObject = null;
    /// }
    /// ```
    bool removeCircleMapObject(CircleMapObject circleMapObject);

    /// Creates and adds an icon map object to the location view.
    /// Returns An IconMapObject instance [IconMapObject] if successful, null otherwise.
    ///
    /// Example:
    /// ```dart
    /// // Add icon map object
    /// _iconMapObject = _locationWindow!.addIconMapObject();
    /// print("Added icon map object");
    /// ```
    IconMapObject addIconMapObject();

    /// Removes an icon map object from the location view.
    /// [iconMapObject] The icon map object instance [IconMapObject].
    /// Returns true if the operation is successful, false otherwise.
    ///
    /// Example:
    /// ```dart
    /// // Remove icon map object
    /// if (_iconMapObject != null) {
    ///  bool removed = _locationWindow!.removeIconMapObject(_iconMapObject!);
    ///  print("Removed icon map object: $removed");
    ///  _iconMapObject = null;
    /// }
    /// ```
    bool removeIconMapObject(IconMapObject iconMapObject);

    /// Creates an icon map object controller for the location view.
    /// Returns Cluster controller instance [ClusterMapObjectController].
    ///
    /// Example:
    /// ```dart
    /// _clusterMapObjectController = _locationWindow!.addClusterMapObjectController();
    /// print("Added cluster map object controller");
    /// ```
    ClusterMapObjectController addClusterMapObjectController();

    /// Removes an icon map object controller from the location view.
    /// [controller] The controller instance to remove.
    /// Returns true if the operation is successful, false otherwise.
    ///
    /// Example:
    /// ```dart
    /// final controllerRemoved =
    ///    _locationWindow!.removeClusterMapObjectController(controller);
    /// print("Removed cluster map object controller: $controllerRemoved");
    /// ```
    bool removeClusterMapObjectController(ClusterMapObjectController controller);

    /// Creates and adds a polygon map object to the location view.
    /// Returns A PolygonMapObject instance [PolygonMapObject] if successful, null otherwise.
    ///
    /// Example:
    /// ```dart
    /// // Add polygon map object
    /// _polygonMapObject = _locationWindow!.addPolygonMapObject();
    /// print("Added polygon map object");
    /// ```
    PolygonMapObject addPolygonMapObject();

    /// Removes a polygon map object from the location view.
    /// [polygonMapObject] The polygon map object instance [PolygonMapObject].
    /// Returns true if the operation is successful, false otherwise.
    ///
    /// Example:
    /// ```dart
    /// // Remove polygon map object
    /// if (_polygonMapObject != null) {
    ///  bool removed = _locationWindow!.removePolygonMapObject(
    ///    _polygonMapObject!,
    ///  );
    ///  print("Removed polygon map object: $removed");
    ///  _polygonMapObject = null;
    /// }
    /// ```
    bool removePolygonMapObject(PolygonMapObject polygonMapObject);

    /// Creates and adds a polyline map object to the location view.
    /// Returns A PolylineMapObject instance [PolylineMapObject] if successful, null otherwise.
    ///
    /// Example:
    /// ```dart
    /// // Add polyline map object
    /// _polylineMapObject = _locationWindow!.addPolylineMapObject();
    /// print("Added polyline map object");
    /// ```
    PolylineMapObject addPolylineMapObject();

    /// Adds polygons and lines from one GeoJSON document on a floor.
    /// Accepts a FeatureCollection, a Feature, or one geometry, the same inputs
    /// as a GeoJSON source. Polygon holes become
    /// `LocationPolygon.innerRings`. Points are skipped. Returns null when the
    /// document is not JSON. The host styles the returned objects.
    /// [geoJson] GeoJSON text.
    /// [sublocationId] Floor for every object, or null for the outdoor map.
    ///
    /// Example:
    /// ```dart
    /// String geoJson = '{"type":"FeatureCollection","features":[{"type":"Feature","geometry":{"type":"Polygon","coordinates":[[[37.617,55.751],[37.619,55.751],[37.619,55.752],[37.617,55.751]],[[37.6174,55.7512],[37.6176,55.7512],[37.6176,55.7514],[37.6174,55.7512]]]}},{"type":"Feature","geometry":{"type":"LineString","coordinates":[[37.617,55.751],[37.620,55.753]]}}]}';
    /// GeoJsonImport imported = locationWindow.addGeoJson(geoJson, 7);
    /// print("GeoJSON polygons ${imported.polygons.length}, lines ${imported.polylines.length}");
    /// ```
    GeoJsonImport addGeoJson(String geoJson, int? sublocationId);

    /// Creates one arrow cloud. Replace its points each frame.
    /// Returns A PointBatch [PointBatch], or null on failure.
    ///
    /// Example:
    /// ```dart
    /// PointBatch batch = locationWindow.addPointBatch();
    /// batch.setPoints([
    ///  PointSprite(GlobalPoint(55.751, 37.617), 0, Color(0xCCFF8000), 5),
    ///  PointSprite(GlobalPoint(55.752, 37.618), 90, Color(0xCC0080FF), 5),
    /// ], 7);
    /// int? hit = batch.hitTest(math.Point<double>(12, 8), 8);
    /// print("PointBatch hit $hit");
    /// ```
    PointBatch addPointBatch();

    /// Removes an arrow cloud.
    /// Returns true when the batch was on the map.
    bool removePointBatch(PointBatch pointBatch);

    /// Removes a polyline map object from the location view.
    /// [polylineMapObject] The polyline map object instance [PolylineMapObject].
    /// Returns true if the operation is successful, false otherwise.
    ///
    /// Example:
    /// ```dart
    /// // Remove polyline map object
    /// if (_polylineMapObject != null) {
    ///  bool removed = _locationWindow!.removePolylineMapObject(
    ///    _polylineMapObject!,
    ///  );
    ///  print("Removed polyline map object: $removed");
    ///  _polylineMapObject = null;
    /// }
    /// ```
    bool removePolylineMapObject(PolylineMapObject polylineMapObject);

    /// Creates and adds a polyline points map object to the location view.
    /// Returns A DottedPolylineMapObject instance [DottedPolylineMapObject] if successful, null otherwise.
    ///
    /// Example:
    /// ```dart
    /// // Add dotted polyline map object
    /// _dottedPolylineMapObject = _locationWindow!.addDottedPolylineMapObject();
    /// print("Added dotted polyline map object");
    /// ```
    DottedPolylineMapObject addDottedPolylineMapObject();

    /// Removes a polyline points map object from the location view.
    /// [dottedPolylineMapObject] The polyline points map object instance [DottedPolylineMapObject].
    /// Returns true if the operation is successful, false otherwise.
    ///
    /// Example:
    /// ```dart
    /// // Remove dotted polyline map object
    /// if (_dottedPolylineMapObject != null) {
    ///  bool removed = _locationWindow!.removeDottedPolylineMapObject(
    ///    _dottedPolylineMapObject!,
    ///  );
    ///  print("Removed dotted polyline map object: $removed");
    ///  _dottedPolylineMapObject = null;
    /// }
    /// ```
    bool removeDottedPolylineMapObject(DottedPolylineMapObject dottedPolylineMapObject);

    /// Creates and adds a 3D model map object (Wavefront OBJ + texture via ModelProvider).
    /// Returns A ModelMapObject instance [ModelMapObject] if successful, null otherwise.
    ///
    /// Example:
    /// ```dart
    /// _modelMapObject = _locationWindow!.addModelMapObject();
    /// print("Added model map object: ${_modelMapObject != null}");
    /// ```
    ModelMapObject addModelMapObject();

    /// Removes a model map object from the location view.
    /// [modelMapObject] The model instance to remove [ModelMapObject].
    /// Returns true if the operation is successful, false otherwise.
    ///
    /// Example:
    /// ```dart
    /// bool removed = _locationWindow!.removeModelMapObject(m);
    /// print("Removed model map object: $removed");
    /// _modelMapObject = null;
    /// ```
    bool removeModelMapObject(ModelMapObject modelMapObject);

    /// Removes all map objects from the location view.
    ///
    /// Example:
    /// ```dart
    /// // Remove all map objects
    /// _locationWindow!.removeAllMapObjects();
    /// print("Removed all map objects");
    /// ```
    void removeAllMapObjects();

    /// Selects a visible, interactive map object at the specified screen position.
    /// Results are delivered to the PickListener via onMapObjectPickComplete [PickListener].
    /// [point] Position in screen pixels to pick from.
    ///
    /// Example:
    /// ```dart
    /// // Pick map object at screen position
    /// math.Point<double> screenPoint = math.Point<double>(100.0, 200.0);
    /// _locationWindow!.pickMapObjectAt(screenPoint);
    /// print("Picked map object at screen position (${screenPoint.x}, ${screenPoint.y})");
    /// ```
    void pickMapObjectAt(math.Point<double> point);

    /// Selects visible map features (e.g., venues) at the specified screen position.
    /// Results are delivered to the PickListener via onMapFeaturePickComplete [PickListener].
    /// [point] Position in screen pixels to pick from.
    ///
    /// Example:
    /// ```dart
    /// // Pick map feature at screen position
    /// math.Point<double> featurePoint = math.Point<double>(150.0, 250.0);
    /// _locationWindow!.pickMapFeatureAt(featurePoint);
    /// print("Picked map feature at screen position (${featurePoint.x}, ${featurePoint.y})");
    /// ```
    void pickMapFeatureAt(math.Point<double> point);

    /// Adds a PickListener to receive picking result events.
    /// **Note:** Remove the listener when no longer needed.
    /// [listener] The PickListener instance [PickListener].
    ///
    /// Example:
    /// ```dart
    /// // Add pick listener
    /// _pickListener = PickListenerImpl();
    /// _locationWindow!.addPickListener(_pickListener!);
    /// print("Added pick listener");
    /// ```
    void addPickListener(PickListener listener);

    /// Removes a previously added PickListener.
    /// [listener] The PickListener instance to remove [PickListener].
    ///
    /// Example:
    /// ```dart
    /// _locationWindow!.removePickListener(listeners[i]);
    /// print("Removed pick listener $i");
    /// ```
    void removePickListener(PickListener listener);

    /// Adds an InputListener to receive input events.
    /// **Note:** Remove the listener when no longer needed.
    /// [listener] The InputListener instance [InputListener].
    ///
    /// Example:
    /// ```dart
    /// // Add input listener
    /// _inputListener = InputListenerImpl();
    /// _locationWindow!.addInputListener(_inputListener!);
    /// print("Added input listener");
    /// ```
    void addInputListener(InputListener listener);

    /// Removes a previously added InputListener.
    /// [listener] The InputListener instance to remove [InputListener].
    ///
    /// Example:
    /// ```dart
    /// // Remove input listener
    /// _locationWindow!.removeInputListener(_inputListener!);
    /// _inputListener = null;
    /// print("Removed input listener");
    /// ```
    void removeInputListener(InputListener listener);

    /// Adds a CameraListener to receive camera movement events.
    /// **Note:** Remove the listener when no longer needed.
    /// [listener] The CameraListener instance [CameraListener].
    ///
    /// Example:
    /// ```dart
    /// // Add camera listener
    /// _cameraListener = CameraListenerImpl();
    /// _locationWindow!.addCameraListener(_cameraListener!);
    /// print("Added camera listener");
    /// ```
    void addCameraListener(CameraListener listener);

    /// Removes a previously added CameraListener.
    /// [listener] The CameraListener instance to remove [CameraListener].
    ///
    /// Example:
    /// ```dart
    /// // Remove camera listener
    /// _locationWindow!.removeCameraListener(_cameraListener!);
    /// _cameraListener = null;
    /// print("Removed camera listener");
    /// ```
    void removeCameraListener(CameraListener listener);

    /// Adds listener for sublocation change events.
    /// [listener] Sublocation change listener [SublocationChangeListener].
    ///
    /// Example:
    /// ```dart
    /// _locationWindow!.addSublocationChangeListener(listener);
    /// print("Added sublocation change listener");
    /// ```
    void addSublocationChangeListener(SublocationChangeListener listener);

    /// Removes previously added sublocation change listener.
    /// [listener] Listener instance to remove [SublocationChangeListener].
    ///
    /// Example:
    /// ```dart
    /// _locationWindow!.removeSublocationChangeListener(listener);
    /// print("Removed sublocation change listener");
    /// ```
    void removeSublocationChangeListener(SublocationChangeListener listener);

    /// Adds listener for outdoor scenario: when camera focuses on a building or leaves it.
    /// [listener] Indoor building listener [BuildingListener].
    ///
    /// Example:
    /// ```dart
    /// _locationWindow!.addBuildingListener(_buildingListener!);
    /// print('Added building listener');
    /// ```
    void addBuildingListener(BuildingListener listener);

    /// Removes previously added indoor building listener.
    /// [listener] Listener instance to remove [BuildingListener].
    ///
    /// Example:
    /// ```dart
    /// _locationWindow!.removeBuildingListener(_buildingListener!);
    /// print('Removed building listener');
    /// ```
    void removeBuildingListener(BuildingListener listener);

    /// Moves the map camera to a new position with a smooth pan-and-zoom (fly) animation.
    /// [camera] The new camera position [Camera].
    /// [duration] Animation duration in milliseconds (-1 derives it from the distance).
    /// [callback] Callback to execute when the animation completes [CameraCallback].
    ///
    /// Example:
    /// ```dart
    /// // Fly to position with smooth animation
    /// GlobalPoint targetPoint = GlobalPoint(150.0, 250.0);
    /// Camera targetCamera = Camera(targetPoint, 75.0, 45.0, 30.0);
    /// CameraCallback callback = CameraCallback(
    ///  onMoveFinished: (completed) {
    ///    if (completed) {
    ///      print("Fly to animation completed successfully");
    ///    } else {
    ///      print("Fly to animation was cancelled");
    ///    }
    ///  },
    /// );
    /// _locationWindow!.flyTo(targetCamera, 2000, callback);
    /// print("Started fly to animation to point (${targetPoint.latitude}, ${targetPoint.longitude})");
    /// ```
    void flyTo(Camera camera, int duration, CameraCallback callback);

    /// Moves the map camera to a new position with an easing animation.
    /// [camera] The new camera position [Camera].
    /// [duration] Animation duration in milliseconds (-1 for default duration).
    /// [animationType] The type of easing animation [AnimationType].
    /// [callback] Callback to execute when the animation completes [CameraCallback].
    ///
    /// Example:
    /// ```dart
    /// // Move to position with linear animation
    /// GlobalPoint targetPoint = GlobalPoint(200.0, 300.0);
    /// Camera targetCamera = Camera(targetPoint, 100.0, 90.0, 0.0);
    /// CameraCallback callback = CameraCallback(
    ///  onMoveFinished: (completed) {
    ///    print("Move to with linear animation ${completed ? 'completed' : 'cancelled'}");
    ///  },
    /// );
    /// _locationWindow!.moveTo(targetCamera, 1500, AnimationType.LINEAR, callback);
    /// print("Started move to with linear animation");
    /// ```
    void moveTo(Camera camera, int duration, AnimationType animationType, CameraCallback callback);

    /// Selects a map feature by its feature ID.
    /// [featureId] The feature ID from the mapFeaturePickResult [PickListener].
    /// Returns true if the operation is successful, false otherwise.
    ///
    /// Example:
    /// ```dart
    /// // Select map feature by ID
    /// String featureId = "room_101";
    /// bool selected = _locationWindow!.selectMapFeature(featureId);
    /// print("Selected map feature $featureId: $selected");
    /// ```
    bool selectMapFeature(String featureId);

    /// Deselects a map feature by its feature ID.
    /// [featureId] The feature ID from the mapFeaturePickResult [PickListener].
    /// Returns true if the operation is successful, false otherwise.
    ///
    /// Example:
    /// ```dart
    /// // Deselect specific map feature
    /// bool deselected = _locationWindow!.deselectMapFeature(featureId);
    /// print("Deselected map feature $featureId: $deselected");
    /// ```
    bool deselectMapFeature(String featureId);

    /// Deselects all currently selected map features.
    ///
    /// Example:
    /// ```dart
    /// // Deselect all map features
    /// _locationWindow!.deselectAllMapFeatures();
    /// print("Deselected all map features");
    /// ```
    void deselectAllMapFeatures();

    /// Applies a typed filter to a specific map layer.
    /// [layer] The map layer to apply the filter to.
    /// [conditions] List of conditions (property + allowed values). Empty list resets the filter (show all).
    ///
    /// Example:
    /// ```dart
    /// // Apply filter to venues layer
    /// final conditions = [MapFilterCondition(property: "category", values: ["Toilet", "Cafe"])];
    /// _locationWindow!.applyLayerFilter("venues", conditions);
    /// print("Applied layer filter: show venues with category Toilet or Cafe");
    /// ```
    void applyLayerFilter(String layer, List<MapFilterCondition> conditions);

    /// Sets the state of a debug flag.
    /// [flag] The debug flag to set [DebugFlag].
    /// [on] Specifies whether the debug flag is enabled (true) or disabled (false).
    ///
    /// Example:
    /// ```dart
    /// LocationWindow.setDebugFlag(DebugFlag.INFOS, true);
    /// LocationWindow.setDebugFlag(DebugFlag.STATS, false);
    /// print("Updated debug flags on LocationWindow");
    /// ```
    static void setDebugFlag(DebugFlag flag, bool on) => $prototype.setDebugFlag(flag, on);

    /// Gets the state of a debug flag.
    /// [flag] The debug flag to query [DebugFlag].
    /// Returns true if the debug flag is enabled, false otherwise.
    ///
    /// Example:
    /// ```dart
    /// bool infosOn = LocationWindow.getDebugFlag(DebugFlag.INFOS);
    /// print("Debug flag INFOS enabled: $infosOn");
    /// ```
    static bool getDebugFlag(DebugFlag flag) => $prototype.getDebugFlag(flag);

    bool isValid();

    /// Outdoor vector basemap color theme [MapTheme].
    /// Indoor rasters, venues, and user map objects are unchanged. Default: light.
    ///
    /// Example:
    /// ```dart
    /// _locationWindow!.setMapTheme(MapTheme.DARK);
    /// print("Set map theme to DARK");
    /// ```
    MapTheme get mapTheme;
    void set mapTheme(MapTheme mapTheme);
    /// Outdoor tile source [TileProvider].
    /// `kind` `vector` draws MVT (`schema` must match the tiles).
    /// `kind` `raster` draws PNG, JPEG, or WebP imagery and hides outdoor
    /// vector geometry and labels. `schema` is ignored for raster.
    /// Indoor floors stay on top. Null (default) uses OSM Shortbread at
    /// vector.openstreetmap.org. When `mbtiles` is set, tiles are read only
    /// from that file.
    ///
    /// Example:
    /// ```dart
    /// _locationWindow!.setTileProvider(osmHttp);
    /// _locationWindow!.setTileProvider(null);
    /// final imagery = TileProvider(
    ///  schema: TileSchema.SHORTBREAD,
    ///  http: HttpTileSource(
    ///    urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
    ///    headers: null,
    ///    queryParameters: null,
    ///  ),
    ///  mbtiles: null,
    ///  minZoom: 0,
    ///  maxZoom: 19,
    ///  attribution: "© OpenStreetMap contributors",
    ///  kind: TileKind.RASTER,
    /// );
    /// _locationWindow!.setTileProvider(imagery);
    /// ```
    TileProvider? get tileProvider;
    void set tileProvider(TileProvider? tileProvider);
    /// Screen placement of the OSM attribution overlay [AttributionAlignment].
    /// Default: right + bottom. Visible only in outdoor / outdoor_indoor modes.
    ///
    /// Example:
    /// ```dart
    /// _locationWindow!.setAttributionAlignment(alignment);
    /// ```
    AttributionAlignment get attributionAlignment;
    void set attributionAlignment(AttributionAlignment attributionAlignment);
    /// Metric scale bar. Off by default. The label is a 1-2-5 step
    /// (50 m, 100 m, 1 km, …); between steps the bar width changes.
    ///
    /// Example:
    /// ```dart
    /// _locationWindow!.setScaleBarEnabled(true);
    /// ```
    bool get scaleBarEnabled;
    void set scaleBarEnabled(bool scaleBarEnabled);
    /// Screen corner of the scale bar [ScaleBarAlignment].
    /// Default: left + bottom.
    ///
    /// Example:
    /// ```dart
    /// _locationWindow!.setScaleBarAlignment(scaleAlignment);
    /// ```
    ScaleBarAlignment get scaleBarAlignment;
    void set scaleBarAlignment(ScaleBarAlignment scaleBarAlignment);
    /// Specifies the zoom level of the location view, in pixels per meter.
    /// Default: approximately 100 meters across the screen width.
    ///
    /// Example:
    /// ```dart
    /// // Set zoom factor
    /// _locationWindow!.zoomFactor = 150.0;
    /// print("Set zoom factor to 150.0");
    /// ```
    double get zoomFactor;
    void set zoomFactor(double zoomFactor);
    /// Minimum zoom level for the location view (pixels per meter).
    ///
    /// Example:
    /// ```dart
    /// // Set minimum zoom factor
    /// _locationWindow!.minZoomFactor = 50.0;
    /// print("Set minimum zoom factor to 50.0");
    /// ```
    double get minZoomFactor;
    void set minZoomFactor(double minZoomFactor);
    /// Maximum zoom level for the location view (pixels per meter).
    ///
    /// Example:
    /// ```dart
    /// // Set maximum zoom factor
    /// _locationWindow!.maxZoomFactor = 300.0;
    /// print("Set maximum zoom factor to 300.0");
    /// ```
    double get maxZoomFactor;
    void set maxZoomFactor(double maxZoomFactor);
    /// Specifies whether sublocation content sticks to screen borders.
    /// If true, content sticks to screen bounds; if false, content is centered. Default: true.
    ///
    /// Example:
    /// ```dart
    /// // Set stick to border property
    /// _locationWindow!.stickToBorder = true;
    /// print("Set stick to border to true");
    /// ```
    bool get stickToBorder;
    void set stickToBorder(bool stickToBorder);
    /// Current camera position (look-at in WGS84).
    /// [Camera].
    ///
    /// Example:
    /// ```dart
    /// // Set camera position without animation
    /// _locationWindow!.camera = newCamera;
    /// print("Set camera position to (${newPoint.latitude}, ${newPoint.longitude}) with zoom 50.0, rotation 0°, tilt 0°");
    /// ```
    Camera get camera;
    void set camera(Camera camera);
    /// Area of the viewport used when fitting a bounding box.
    /// Null (default) is the full view. Set this for a floor selector, follow-me
    /// button, or POI card so `getEnclosingCamera` keeps geometry in the remaining
    /// rectangle. Coordinates are screen pixels [ScreenRect].
    ///
    /// Example:
    /// ```dart
    /// ScreenRect focus = ScreenRect(
    ///  ScreenPoint(0, 0),
    ///  ScreenPoint(1000, 1600),
    /// );
    /// _locationWindow!.setFocusRect(focus);
    /// ```
    ScreenRect? get focusRect;
    void set focusRect(ScreenRect? focusRect);
    /// Four corners of `focusRect` in WGS84, or `visibleRegion` when
    /// `focusRect` is null [VisibleRegion].
    ///
    /// Example:
    /// ```dart
    /// VisibleRegion focusRegion = _locationWindow!.focusRegion;
    /// print("Focus-rect top-left: ${focusRegion.topLeft}");
    /// ```
    VisibleRegion get focusRegion;
    /// Four corners of the current viewport in WGS84
    /// Corners are ray-cast onto the ground plane, same as `screenPositionToGlobal`.
    /// With tilt the shape is a trapezoid.
    /// [VisibleRegion].
    ///
    /// Example:
    /// ```dart
    /// VisibleRegion visibleRegion = _locationWindow!.visibleRegion;
    /// print("Viewport top-left: ${visibleRegion.topLeft}");
    /// ```
    VisibleRegion get visibleRegion;
    /// Specifies whether rotation gestures (e.g., two-finger rotation) are enabled.
    ///
    /// Example:
    /// ```dart
    /// // Set rotate gesture enabled
    /// _locationWindow!.rotateGestureEnabled = true;
    /// print("Set rotate gesture enabled to true");
    /// ```
    bool get rotateGestureEnabled;
    void set rotateGestureEnabled(bool rotateGestureEnabled);
    /// Specifies whether tilt gestures (e.g., two-finger parallel pan) are enabled.
    ///
    /// Example:
    /// ```dart
    /// // Set tilt gestures enabled
    /// _locationWindow!.tiltGesturesEnabled = true;
    /// print("Set tilt gestures enabled to true");
    /// ```
    bool get tiltGesturesEnabled;
    void set tiltGesturesEnabled(bool tiltGesturesEnabled);
    /// Specifies whether scroll gestures (e.g., pan gesture) are enabled.
    ///
    /// Example:
    /// ```dart
    /// // Set scroll gestures enabled
    /// _locationWindow!.scrollGesturesEnabled = true;
    /// print("Set scroll gestures enabled to true");
    /// ```
    bool get scrollGesturesEnabled;
    void set scrollGesturesEnabled(bool scrollGesturesEnabled);
    /// Specifies whether zoom gestures (e.g., two-finger pinch) are enabled.
    ///
    /// Example:
    /// ```dart
    /// // Set zoom gestures enabled
    /// _locationWindow!.zoomGesturesEnabled = true;
    /// print("Set zoom gestures enabled to true");
    /// ```
    bool get zoomGesturesEnabled;
    void set zoomGesturesEnabled(bool zoomGesturesEnabled);
    /// Extra slop around the hit target, in density-independent pixels.
    /// Applied as a screen-pixel radius for points/lines and as a margin around
    /// a label's real AABB. Default: 5 dp.
    ///
    /// Example:
    /// ```dart
    /// // Set pick radius
    /// _locationWindow!.pickRadius = 10.0;
    /// print("Set pick radius to 10.0 pixels");
    /// ```
    double get pickRadius;
    void set pickRadius(double pickRadius);
    /// List of currently selected map feature IDs.
    ///
    /// Example:
    /// ```dart
    /// // Get list of selected map features
    /// List<String> selectedFeatures = _locationWindow!.selectedMapFeatures;
    /// print("Currently selected map features: ${selectedFeatures.length} features");
    /// for (String feature in selectedFeatures) {
    ///  print("  - $feature");
    /// }
    /// ```
    List<String> get selectedMapFeatures;


    /// @nodoc
    @visibleForTesting
    static dynamic $prototype = LocationWindow$Impl.fromExternalPtr(Pointer<Void>.fromAddress(0));
}
