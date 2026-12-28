import 'dart:ffi';
import 'package:meta/meta.dart';
import 'package:navigine_sdk/com/_library_context.dart' as __lib;
import 'package:navigine_sdk/com/exception.dart' as exception;
import 'package:navigine_sdk/com/native_types.dart';
import 'package:navigine_sdk/com/navigine/idl/async_route_manager.dart';
import 'package:navigine_sdk/com/navigine/idl/beacon_proximity_estimator.dart';
import 'package:navigine_sdk/com/navigine/idl/domains_listener.dart';
import 'package:navigine_sdk/com/navigine/idl/guidance_camera.dart';
import 'package:navigine_sdk/com/navigine/idl/location_edit_manager.dart';
import 'package:navigine_sdk/com/navigine/idl/location_list_manager.dart';
import 'package:navigine_sdk/com/navigine/idl/location_manager.dart';
import 'package:navigine_sdk/com/navigine/idl/location_window.dart';
import 'package:navigine_sdk/com/navigine/idl/measurement_manager.dart';
import 'package:navigine_sdk/com/navigine/idl/mqtt_session.dart';
import 'package:navigine_sdk/com/navigine/idl/navigation_manager.dart';
import 'package:navigine_sdk/com/navigine/idl/navigine_auth_manager.dart';
import 'package:navigine_sdk/com/navigine/idl/notification_manager.dart';
import 'package:navigine_sdk/com/navigine/idl/resource_manager.dart';
import 'package:navigine_sdk/com/navigine/idl/route_layer.dart';
import 'package:navigine_sdk/com/navigine/idl/route_manager.dart';
import 'package:navigine_sdk/com/navigine/idl/route_simulator.dart';
import 'package:navigine_sdk/com/navigine/idl/storage_manager.dart';
import 'package:navigine_sdk/com/navigine/idl/user_location_layer.dart';
import 'package:navigine_sdk/com/navigine/idl/zone_manager.dart';
import 'package:navigine_sdk/com/to_native.dart';
import 'package:navigine_sdk/com/to_platform.dart';
import 'package:navigine_sdk/com/weak_interface_wrapper.dart' as weak_interface_wrapper;
import 'package:navigine_sdk/location_view.dart';
import 'package:navigine_sdk/platform_view.dart';

part 'navigine_sdk.impl.dart';
/// Provides access to all services in the SDK.
/// Class contains a list of static functions for initializing library
/// and list of functions for getting access to the managers,
/// each of which will provide different opportunities for working with SDK
/// **Note:** SDK holds objects by weak references. You need
/// to have strong references to them somewhere in the client code.
abstract class NavigineSdk implements Finalizable {

    /// Method initializes Navigation library and returns NavigineSdk instance.
    /// Returns instance of SDK
    ///
    /// Example:
    /// ```dart
    /// // Get SDK instance
    /// _sdk = NavigineSdk.getInstance();
    /// ```
    static NavigineSdk getInstance() => $prototype.getInstance();
    /// Method returns NavigineSdk SDK Version.
    /// Returns version of SDK
    ///
    /// Example:
    /// ```dart
    /// // Get SDK version
    /// print('Navigine SDK Version: ${NavigineSdk.getVersion()}');
    /// ```
    static String getVersion() => $prototype.getVersion();
    /// Method returns persistent device id.
    /// Returns persistent device id
    ///
    /// Example:
    /// ```dart
    /// // Get device ID
    /// print('Device ID: ${NavigineSdk.getDeviceId()}');
    /// ```
    static String getDeviceId() => $prototype.getDeviceId();
    /// Method returns current User-Agent string.
    /// Returns User-Agent string
    ///
    /// Example:
    /// ```dart
    /// print("User-Agent: ${NavigineSdk.getUserAgent()}");
    /// ```
    static String getUserAgent() => $prototype.getUserAgent();
    /// Method returns current timestamp.
    /// Returns internal timestamp
    ///
    /// Example:
    /// ```dart
    /// // Get relative time
    /// print('Relative Time: ${NavigineSdk.getRelativeTime()}');
    /// ```
    static int getRelativeTime() => $prototype.getRelativeTime();
    /// Method is used to set `USER_HASH` from the user's profile in CMS
    /// [userHash] auth token in format XXXX-XXXX-XXXX-XXXX
    ///
    /// Example:
    /// ```dart
    /// // Set user hash (authorization token)
    /// _sdk?.setUserHash('XXXX-XXXX-XXXX-XXXX');
    /// ```
    void setUserHash(String userHash);
    /// Sets the bootstrap origin. The SDK loads `{server}/mobile/domains` and applies auth, mobile, client and tracking URLs from the response.
    /// [server] custom origin in format: `http[s]://example.com`
    ///
    /// Example:
    /// ```dart
    /// // Set bootstrap origin; SDK loads /mobile/domains
    /// _sdk?.setServer('https://custom.navigine.com');
    /// ```
    void setServer(String server);
    /// Adds [DomainsListener].
    /// **Note:** Do not forget to remove listener if it is no longer needed!
    /// **Note:** Call from the UI thread.
    void addDomainsListener(DomainsListener listener);
    /// Removes previously added [DomainsListener].
    /// **Note:** Call from the UI thread.
    void removeDomainsListener(DomainsListener listener);
    /// Resets SDK to the initial connection state: default bootstrap origin, empty resolved service URLs until `/mobile/domains` or cache is applied, empty user hash, and a new session propagated to managers. Call from the UI thread.
    ///
    /// Example:
    /// ```dart
    /// _sdk!.reset();
    /// print("SDK reset to initial state");
    /// ```
    void reset();
    /// After a successful login the SDK applies the user hash. Keep a strong reference to the manager.
    /// [NavigineAuthManager] instance for password, OAuth, and refresh-token login.
    /// Returns [NavigineAuthManager] instance
    ///
    /// Example:
    /// ```dart
    /// // Get NavigineAuthManager for password, OAuth, and refresh-token login
    /// _authManager = _sdk?.getAuthManager();
    /// if (_authManager != null) {
    ///  print('NavigineAuthManager successfully initialized');
    /// }
    /// ```
    NavigineAuthManager getAuthManager();
    /// [LocationManager] instance, which could be used for working with the [Location].
    /// Returns [LocationManager] instance
    ///
    /// Example:
    /// ```dart
    /// // Get LocationManager for working with locations
    /// _locationManager = _sdk?.getLocationManager();
    /// if (_locationManager != null) {
    ///  print('LocationManager successfully initialized');
    /// }
    /// ```
    LocationManager getLocationManager();
    /// [NavigationManager] instance, which could be used for working with the [Position].
    /// [locationManager] [LocationManager] instance
    /// Returns [NavigationManager] instance
    ///
    /// Example:
    /// ```dart
    /// // Get NavigationManager for navigation
    /// if (_locationManager != null) {
    ///  _navigationManager = _sdk?.getNavigationManager(_locationManager!);
    ///  if (_navigationManager != null) {
    ///    print('NavigationManager successfully initialized');
    ///  }
    /// }
    /// ```
    NavigationManager getNavigationManager(LocationManager locationManager);
    /// [ZoneManager] instance, which could be used for working with zones and detecting enter and leave events. [Zone]
    /// [navigationManager] [NavigationManager] instance
    /// Returns [ZoneManager] instance
    ///
    /// Example:
    /// ```dart
    /// // Get ZoneManager for working with zones
    /// if (_navigationManager != null) {
    ///  _zoneManager = _sdk?.getZoneManager(_navigationManager!);
    ///  if (_zoneManager != null) {
    ///    print('ZoneManager successfully initialized');
    ///  }
    /// }
    /// ```
    ZoneManager getZoneManager(NavigationManager navigationManager);
    /// [AsyncRouteManager] instance, which could be used for working with routing sessions. [RouteSession]
    /// [locationManager] [LocationManager] instance
    /// [navigationManager] [NavigationManager] instance
    /// Returns [AsyncRouteManager] instance
    ///
    /// Example:
    /// ```dart
    /// // Get AsyncRouteManager for async route operations
    /// if (_locationManager != null && _navigationManager != null) {
    ///  _asyncRouteManager = _sdk?.getAsyncRouteManager(
    ///    _locationManager!,
    ///    _navigationManager!,
    ///  );
    ///  if (_asyncRouteManager != null) {
    ///    print('AsyncRouteManager successfully initialized');
    ///  }
    /// }
    /// ```
    AsyncRouteManager getAsyncRouteManager(LocationManager locationManager, NavigationManager navigationManager);
    /// [NotificationManager] instance, which could be used for working with notifications when detecting beacons. [Notification]
    /// [locationManager] [LocationManager] instance
    /// Returns [NotificationManager] instance
    ///
    /// Example:
    /// ```dart
    /// // Get NotificationManager for notifications
    /// if (_locationManager != null) {
    ///  _notificationManager = _sdk?.getNotificationManager(_locationManager!);
    ///  if (_notificationManager != null) {
    ///    print('NotificationManager successfully initialized');
    ///  }
    /// }
    /// ```
    NotificationManager getNotificationManager(LocationManager locationManager);
    String getErrorDescription(int errorCode);
    LocationWindow createLocationWindow(PlatformView platformView);
    /// Returns a manager that allows to manage user storages
    /// Returns Storage manager instance [StorageManager]
    ///
    /// Example:
    /// ```dart
    /// // Get StorageManager for working with storages
    /// _storageManager = _sdk?.getStorageManager();
    /// if (_storageManager != null) {
    ///  print('StorageManager successfully initialized');
    /// }
    /// ```
    StorageManager getStorageManager();
    /// Create layer with the user location icon.
    UserLocationLayer getUserLocationLayer(LocationWindow locationWindow);
    /// Create layer that builds and renders routes on the location window.
    /// Location / position are obtained from LocationManager and NavigationManager.
    /// [locationWindow] Map window used for drawing.
    ///
    /// Example:
    /// ```dart
    /// // Create RouteLayer for building and drawing routes on the map
    /// final locationWindow = _locationWindow;
    /// if (locationWindow != null) {
    ///  _routeLayer = _sdk?.getRouteLayer(locationWindow);
    ///  if (_routeLayer != null) {
    ///    print('RouteLayer successfully initialized');
    ///  }
    /// }
    /// ```
    RouteLayer getRouteLayer(LocationWindow locationWindow);
    /// Create a guidance camera bound to a route layer on the same window.
    /// The controller follows route progress and publishes the next instruction.
    /// It does not draw the route.
    /// [locationWindow] Map window whose camera is driven.
    /// [routeLayer] Route layer created for that window.
    ///
    /// Example:
    /// ```dart
    /// final routeLayer = _routeLayer;
    /// if (locationWindow != null && routeLayer != null) {
    ///  _guidanceCamera = _sdk?.getGuidanceCamera(locationWindow, routeLayer);
    ///  // [dart_GuidanceCamera_setMode]
    ///  _guidanceCamera?.setMode(GuidanceCameraMode.FOLLOWING);
    ///  // [dart_GuidanceCamera_setMode]
    ///  // [dart_GuidanceCamera_set2DMode]
    ///  _guidanceCamera?.set2DMode(false);
    ///  // [dart_GuidanceCamera_set2DMode]
    ///  // [dart_GuidanceCamera_mode]
    ///  print('Guidance mode: ${_guidanceCamera?.mode()}');
    ///  // [dart_GuidanceCamera_mode]
    ///  // [dart_GuidanceCamera_instruction]
    ///  final next = _guidanceCamera?.instruction();
    ///  print('Next instruction: ${next?.title} ${next?.distance} m');
    ///  // [dart_GuidanceCamera_instruction]
    /// }
    /// ```
    GuidanceCamera getGuidanceCamera(LocationWindow locationWindow, RouteLayer routeLayer);
    /// Walk a polyline at a constant pedestrian speed. Does not move the user
    /// location layer and does not replace MeasurementManager signal simulation.
    /// [locationWindow] Map window whose frame clock drives the walk.
    ///
    /// Example:
    /// ```dart
    /// if (locationWindow != null) {
    ///  final routeSimulator = _sdk?.getRouteSimulator(locationWindow);
    ///  // [dart_RouteSimulator_setGeometry]
    ///  final walk = LocationPolyline(
    ///    [GlobalPoint(55.751, 37.618), GlobalPoint(55.752, 37.618)],
    ///    null,
    ///  );
    ///  routeSimulator?.setGeometry([walk]);
    ///  // [dart_RouteSimulator_setGeometry]
    ///  // [dart_RouteSimulator_setSpeed]
    ///  routeSimulator?.setSpeed(1.4);
    ///  // [dart_RouteSimulator_setSpeed]
    ///  // [dart_RouteSimulator_start]
    ///  final started = routeSimulator?.start() ?? false;
    ///  print('Route walk started: $started');
    ///  // [dart_RouteSimulator_start]
    ///  // [dart_RouteSimulator_sample]
    ///  final sample = routeSimulator?.sample();
    ///  print('Walk advance: ${sample?.advance} m');
    ///  // [dart_RouteSimulator_sample]
    /// }
    /// ```
    RouteSimulator getRouteSimulator(LocationWindow locationWindow);
    /// [RouteManager] instance, which could be used for working making routes, setting target points. [RoutePath]
    /// [locationManager] [LocationManager] instance
    /// [navigationManager] [NavigationManager] instance
    /// Returns [RouteManager] instance
    ///
    /// Example:
    /// ```dart
    /// // Get RouteManager for building routes
    /// if (_locationManager != null && _navigationManager != null) {
    ///  _routeManager = _sdk?.getRouteManager(
    ///    _locationManager!,
    ///    _navigationManager!,
    ///  );
    ///  if (_routeManager != null) {
    ///    print('RouteManager successfully initialized');
    ///  }
    /// }
    /// ```
    RouteManager getRouteManager(LocationManager locationManager, NavigationManager navigationManager);
    /// [MeasurementManager] instance, which could be used for managing measurement generators and handling sensor and signal measurements.
    /// [locationManager] [LocationManager] instance
    /// Returns [MeasurementManager] instance
    ///
    /// Example:
    /// ```dart
    /// // Get MeasurementManager for measurements
    /// if (_locationManager != null) {
    ///  _measurementManager = _sdk?.getMeasurementManager(_locationManager!);
    ///  if (_measurementManager != null) {
    ///    print('MeasurementManager successfully initialized');
    ///  }
    /// }
    /// ```
    MeasurementManager getMeasurementManager(LocationManager locationManager);
    /// Returns a manager that allows to manage resources
    /// 1 - download and decode images
    /// 2 - managing logs
    /// [locationManager] [LocationManager] instance
    /// Returns Resource manager instance
    ResourceManager getResourceManager(LocationManager locationManager);
    LocationEditManager getLocationEditManager(LocationManager locationManager);
    BeaconProximityEstimator getBeaconProximityEstimator(LocationManager locationManager);
    /// [MqttSession] instance, which could be used for working with MQTT sessions.
    /// [navigationManager] [NavigationManager] instance
    /// Returns [MqttSession] instance
    ///
    /// Example:
    /// ```dart
    /// // Get MqttSession for publishing position data via MQTT
    /// if (_navigationManager != null) {
    ///  _mqttSession = _sdk?.getMqttSession(_navigationManager!);
    ///  if (_mqttSession != null) {
    ///    print('MqttSession successfully initialized');
    ///  }
    /// }
    /// ```
    MqttSession getMqttSession(NavigationManager navigationManager);
    /// Returns a manager that allows to manage locations list
    /// Returns Location list manager instance [LocationListManager]
    ///
    /// Example:
    /// ```dart
    /// // Get LocationListManager for location list operations
    /// _locationListManager = _sdk?.getLocationListManager();
    /// if (_locationListManager != null) {
    ///  print('LocationListManager successfully initialized');
    /// }
    /// ```
    LocationListManager getLocationListManager();

    bool isValid();



    /// @nodoc
    @visibleForTesting
    static dynamic $prototype = NavigineSdk$Impl.fromExternalPtr(Pointer<Void>.fromAddress(0));
}
