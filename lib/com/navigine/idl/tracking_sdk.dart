import 'dart:ffi';
import 'package:meta/meta.dart';
import 'package:navigine_sdk/com/_library_context.dart' as __lib;
import 'package:navigine_sdk/com/exception.dart' as exception;
import 'package:navigine_sdk/com/navigine/idl/application_manager.dart';
import 'package:navigine_sdk/com/navigine/idl/auth_manager.dart';
import 'package:navigine_sdk/com/navigine/idl/config.dart';
import 'package:navigine_sdk/com/navigine/idl/live_data_manager.dart';
import 'package:navigine_sdk/com/navigine/idl/live_notifications_manager.dart';
import 'package:navigine_sdk/com/navigine/idl/live_objects_layer.dart';
import 'package:navigine_sdk/com/navigine/idl/location_manager.dart';
import 'package:navigine_sdk/com/navigine/idl/location_window.dart';
import 'package:navigine_sdk/com/navigine/idl/object_list_manager.dart';
import 'package:navigine_sdk/com/navigine/idl/tracking_status_listener.dart';
import 'package:navigine_sdk/com/weak_interface_wrapper.dart' as weak_interface_wrapper;

part 'tracking_sdk.impl.dart';
/// Provides access to tracking SDK services.
abstract class TrackingSdk implements Finalizable {

    /// Returns TrackingSdk instance.
    static TrackingSdk getInstance() => $prototype.getInstance();

    /// Sets server endpoints for authentication, client API and tracking API.
    /// [config] auth, client and tracking server URLs
    void setConfig(Config config);

    /// Returns [AuthManager] instance.
    AuthManager getAuthManager();

    /// Returns [ApplicationManager] bound to the given auth manager.
    ApplicationManager getApplicationManager(AuthManager authManager);

    /// Returns [ObjectListManager] for the selected application.
    ObjectListManager getObjectListManager(AuthManager authManager, ApplicationManager applicationManager);

    /// Returns [LiveDataManager] for live object positions.
    LiveDataManager getLiveDataManager(AuthManager authManager, ApplicationManager applicationManager);

    /// Returns [LiveNotificationsManager] for live notifications.
    LiveNotificationsManager getLiveNotificationsManager(AuthManager authManager, ApplicationManager applicationManager);

    /// Creates a [LiveObjectsLayer] that draws live objects on the map.
    /// [locationWindow] Map window that owns the icons.
    /// [liveDataManager] Source of live object positions.
    /// [locationManager] Provides loaded [Location] (sublocation sizes).
    /// [objectListManager] Source of per-object pin styles (color, size, icon URL).
    /// [liveNotificationsManager] Source of live notifications. An active condition animation blinks the matching object's title outline.
    /// **Note:** The location window owns the layer. The next call for the same window replaces it.
    /// **Note:** Call from the UI thread.
    LiveObjectsLayer getLiveObjectsLayer(LocationWindow locationWindow, LiveDataManager liveDataManager, LocationManager locationManager, ObjectListManager objectListManager, LiveNotificationsManager liveNotificationsManager);

    /// Resets SDK to the initial auth state
    void reset();

    /// Adds [TrackingStatusListener].
    /// The listener immediately receives the current MQTT and auth status.
    /// **Note:** Do not forget to remove listener if it is no longer needed!
    /// **Note:** Call from the UI thread.
    void addStatusListener(TrackingStatusListener listener);

    /// Removes previously added [TrackingStatusListener].
    /// **Note:** Call from the UI thread.
    void removeStatusListener(TrackingStatusListener listener);

    bool isValid();



    /// @nodoc
    @visibleForTesting
    static dynamic $prototype = TrackingSdk$Impl.fromExternalPtr(Pointer<Void>.fromAddress(0));
}
