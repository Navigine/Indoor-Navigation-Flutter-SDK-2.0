part of 'tracking_sdk.dart';

// TrackingSdk "private" section, not exported.

final _navigine_sdk_flutter_TrackingSdk_check = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
    Bool Function(Pointer<Void>),
    bool Function(Pointer<Void>)
  >('navigine_sdk_flutter_TrackingSdk_check'));

final _navigine_sdk_flutter_TrackingSdk_free = __lib.nativeLibrary.lookup<
    NativeFunction<Void Function(Pointer<Void>)>
  >('navigine_sdk_flutter_TrackingSdk_free');


class TrackingSdk$Impl implements TrackingSdk, Finalizable {
    @protected
    final Pointer<Void> ptr;
    static final _finalizer = NativeFinalizer(_navigine_sdk_flutter_TrackingSdk_free.cast());

    TrackingSdk$Impl.fromExternalPtr(this.ptr);

    @internal
    TrackingSdk$Impl.fromNativePtrImpl(this.ptr) {
      _finalizer.attach(this, ptr);
    }

    @internal
    factory TrackingSdk$Impl.fromNativePtr(Pointer<Void> ptr) =>
        weak_interface_wrapper.createFromNative(ptr);

    @override
    bool isValid() => _navigine_sdk_flutter_TrackingSdk_check(ptr);

    static Pointer<Void> getNativePtr(TrackingSdk? obj) {
        if (obj == null) return Pointer<Void>.fromAddress(0);
        return (obj as TrackingSdk$Impl).ptr;
    }

    static TrackingSdk? fromOptionalPtr(Pointer<Void> ptr) {
        if (ptr.address == 0) return null;
        return TrackingSdk$Impl.fromNativePtr(ptr);
    }

    TrackingSdk getInstance() {
        final _getInstanceFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Pointer<Void> Function(),
            Pointer<Void> Function()
          >('navigine_sdk_flutter_TrackingSdk_getInstance'));
        final __resultHandle = _getInstanceFfi();
        final _result = TrackingSdk$Impl.fromNativePtr(__resultHandle);
        return _result;
    }
    @override
    void setConfig(Config config) {
        final _setConfigFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Void Function(Pointer<Void>, ConfigNative),
            void Function(Pointer<Void>, ConfigNative)
          >('navigine_sdk_flutter_TrackingSdk_setConfig__Config'));
        _setConfigFfi(this.ptr, ConfigImpl.toNative(config));
        exception.checkCallResult();
    }

    @override
    AuthManager getAuthManager() {
        final _getAuthManagerFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Pointer<Void> Function(Pointer<Void>, ),
            Pointer<Void> Function(Pointer<Void>, )
          >('navigine_sdk_flutter_TrackingSdk_getAuthManager'));
        final __resultHandle = _getAuthManagerFfi(this.ptr, );
        final _result = AuthManager$Impl.fromNativePtr(__resultHandle);
        exception.checkCallResult();
        return _result;
    }

    @override
    ApplicationManager getApplicationManager(AuthManager authManager) {
        final _getApplicationManagerFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Pointer<Void> Function(Pointer<Void>, Pointer<Void>),
            Pointer<Void> Function(Pointer<Void>, Pointer<Void>)
          >('navigine_sdk_flutter_TrackingSdk_getApplicationManager__AuthManager'));
        final __resultHandle = _getApplicationManagerFfi(this.ptr, AuthManager$Impl.getNativePtr(authManager));
        final _result = ApplicationManager$Impl.fromNativePtr(__resultHandle);
        exception.checkCallResult();
        return _result;
    }

    @override
    ObjectListManager getObjectListManager(AuthManager authManager, ApplicationManager applicationManager) {
        final _getObjectListManagerFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Pointer<Void> Function(Pointer<Void>, Pointer<Void>, Pointer<Void>),
            Pointer<Void> Function(Pointer<Void>, Pointer<Void>, Pointer<Void>)
          >('navigine_sdk_flutter_TrackingSdk_getObjectListManager__AuthManager_ApplicationManager'));
        final __resultHandle = _getObjectListManagerFfi(this.ptr, AuthManager$Impl.getNativePtr(authManager), ApplicationManager$Impl.getNativePtr(applicationManager));
        final _result = ObjectListManager$Impl.fromNativePtr(__resultHandle);
        exception.checkCallResult();
        return _result;
    }

    @override
    LiveDataManager getLiveDataManager(AuthManager authManager, ApplicationManager applicationManager) {
        final _getLiveDataManagerFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Pointer<Void> Function(Pointer<Void>, Pointer<Void>, Pointer<Void>),
            Pointer<Void> Function(Pointer<Void>, Pointer<Void>, Pointer<Void>)
          >('navigine_sdk_flutter_TrackingSdk_getLiveDataManager__AuthManager_ApplicationManager'));
        final __resultHandle = _getLiveDataManagerFfi(this.ptr, AuthManager$Impl.getNativePtr(authManager), ApplicationManager$Impl.getNativePtr(applicationManager));
        final _result = LiveDataManager$Impl.fromNativePtr(__resultHandle);
        exception.checkCallResult();
        return _result;
    }

    @override
    LiveNotificationsManager getLiveNotificationsManager(AuthManager authManager, ApplicationManager applicationManager) {
        final _getLiveNotificationsManagerFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Pointer<Void> Function(Pointer<Void>, Pointer<Void>, Pointer<Void>),
            Pointer<Void> Function(Pointer<Void>, Pointer<Void>, Pointer<Void>)
          >('navigine_sdk_flutter_TrackingSdk_getLiveNotificationsManager__AuthManager_ApplicationManager'));
        final __resultHandle = _getLiveNotificationsManagerFfi(this.ptr, AuthManager$Impl.getNativePtr(authManager), ApplicationManager$Impl.getNativePtr(applicationManager));
        final _result = LiveNotificationsManager$Impl.fromNativePtr(__resultHandle);
        exception.checkCallResult();
        return _result;
    }

    @override
    LiveObjectsLayer getLiveObjectsLayer(LocationWindow locationWindow, LiveDataManager liveDataManager, LocationManager locationManager, ObjectListManager objectListManager, LiveNotificationsManager liveNotificationsManager) {
        final _getLiveObjectsLayerFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Pointer<Void> Function(Pointer<Void>, Pointer<Void>, Pointer<Void>, Pointer<Void>, Pointer<Void>, Pointer<Void>),
            Pointer<Void> Function(Pointer<Void>, Pointer<Void>, Pointer<Void>, Pointer<Void>, Pointer<Void>, Pointer<Void>)
          >('navigine_sdk_flutter_TrackingSdk_getLiveObjectsLayer__LocationWindow_LiveDataManager_LocationManager_ObjectListManager_LiveNotificationsManager'));
        final __resultHandle = _getLiveObjectsLayerFfi(this.ptr, LocationWindow$Impl.getNativePtr(locationWindow), LiveDataManager$Impl.getNativePtr(liveDataManager), LocationManager$Impl.getNativePtr(locationManager), ObjectListManager$Impl.getNativePtr(objectListManager), LiveNotificationsManager$Impl.getNativePtr(liveNotificationsManager));
        final _result = LiveObjectsLayer$Impl.fromNativePtr(__resultHandle);
        exception.checkCallResult();
        return _result;
    }

    @override
    void reset() {
        final _resetFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Void Function(Pointer<Void>, ),
            void Function(Pointer<Void>, )
          >('navigine_sdk_flutter_TrackingSdk_reset'));
        _resetFfi(this.ptr, );
        exception.checkCallResult();
    }

    @override
    void addStatusListener(TrackingStatusListener listener) {
        final _addStatusListenerFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Void Function(Pointer<Void>, Pointer<Void>),
            void Function(Pointer<Void>, Pointer<Void>)
          >('navigine_sdk_flutter_TrackingSdk_addStatusListener__Listener'));
        _addStatusListenerFfi(this.ptr, TrackingStatusListenerImpl.getNativePtr(listener));
        exception.checkCallResult();
    }

    @override
    void removeStatusListener(TrackingStatusListener listener) {
        final _removeStatusListenerFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Void Function(Pointer<Void>, Pointer<Void>),
            void Function(Pointer<Void>, Pointer<Void>)
          >('navigine_sdk_flutter_TrackingSdk_removeStatusListener__Listener'));
        _removeStatusListenerFfi(this.ptr, TrackingStatusListenerImpl.getNativePtr(listener));
        exception.checkCallResult();
    }




}

// End of TrackingSdk "private" section.
