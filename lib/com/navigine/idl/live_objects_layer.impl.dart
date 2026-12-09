part of 'live_objects_layer.dart';

// LiveObjectsLayer "private" section, not exported.

final _navigine_sdk_flutter_LiveObjectsLayer_check = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
    Bool Function(Pointer<Void>),
    bool Function(Pointer<Void>)
  >('navigine_sdk_flutter_LiveObjectsLayer_check'));

final _navigine_sdk_flutter_LiveObjectsLayer_free = __lib.nativeLibrary.lookup<
    NativeFunction<Void Function(Pointer<Void>)>
  >('navigine_sdk_flutter_LiveObjectsLayer_free');


class LiveObjectsLayer$Impl implements LiveObjectsLayer, Finalizable {
    @protected
    final Pointer<Void> ptr;
    static final _finalizer = NativeFinalizer(_navigine_sdk_flutter_LiveObjectsLayer_free.cast());

    LiveObjectsLayer$Impl.fromExternalPtr(this.ptr);

    @internal
    LiveObjectsLayer$Impl.fromNativePtrImpl(this.ptr) {
      _finalizer.attach(this, ptr);
    }

    @internal
    factory LiveObjectsLayer$Impl.fromNativePtr(Pointer<Void> ptr) =>
        weak_interface_wrapper.createFromNative(ptr);

    @override
    bool isValid() => _navigine_sdk_flutter_LiveObjectsLayer_check(ptr);

    static Pointer<Void> getNativePtr(LiveObjectsLayer? obj) {
        if (obj == null) return Pointer<Void>.fromAddress(0);
        return (obj as LiveObjectsLayer$Impl).ptr;
    }

    static LiveObjectsLayer? fromOptionalPtr(Pointer<Void> ptr) {
        if (ptr.address == 0) return null;
        return LiveObjectsLayer$Impl.fromNativePtr(ptr);
    }

    @override
    void setVisible(bool visible) {
        final _setVisibleFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Void Function(Pointer<Void>, Uint8),
            void Function(Pointer<Void>, int)
          >('navigine_sdk_flutter_LiveObjectsLayer_setVisible__Visible'));
        _setVisibleFfi(this.ptr, (visible ? 1 : 0));
        exception.checkCallResult();
    }

    @override
    bool isVisible() {
        final _isVisibleFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Uint8 Function(Pointer<Void>, ),
            int Function(Pointer<Void>, )
          >('navigine_sdk_flutter_LiveObjectsLayer_isVisible'));
        final __resultHandle = _isVisibleFfi(this.ptr, );
        final _result = (__resultHandle != 0);
        exception.checkCallResult();
        return _result;
    }

    @override
    void setClusteringEnabled(bool enabled) {
        final _setClusteringEnabledFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Void Function(Pointer<Void>, Uint8),
            void Function(Pointer<Void>, int)
          >('navigine_sdk_flutter_LiveObjectsLayer_setClusteringEnabled__Enabled'));
        _setClusteringEnabledFfi(this.ptr, (enabled ? 1 : 0));
        exception.checkCallResult();
    }

    @override
    bool isClusteringEnabled() {
        final _isClusteringEnabledFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Uint8 Function(Pointer<Void>, ),
            int Function(Pointer<Void>, )
          >('navigine_sdk_flutter_LiveObjectsLayer_isClusteringEnabled'));
        final __resultHandle = _isClusteringEnabledFfi(this.ptr, );
        final _result = (__resultHandle != 0);
        exception.checkCallResult();
        return _result;
    }

    @override
    void setTracksEnabled(bool enabled) {
        final _setTracksEnabledFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Void Function(Pointer<Void>, Uint8),
            void Function(Pointer<Void>, int)
          >('navigine_sdk_flutter_LiveObjectsLayer_setTracksEnabled__Enabled'));
        _setTracksEnabledFfi(this.ptr, (enabled ? 1 : 0));
        exception.checkCallResult();
    }

    @override
    bool isTracksEnabled() {
        final _isTracksEnabledFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Uint8 Function(Pointer<Void>, ),
            int Function(Pointer<Void>, )
          >('navigine_sdk_flutter_LiveObjectsLayer_isTracksEnabled'));
        final __resultHandle = _isTracksEnabledFfi(this.ptr, );
        final _result = (__resultHandle != 0);
        exception.checkCallResult();
        return _result;
    }

    @override
    void setMode(LiveObjectsLayerMode mode) {
        final _setModeFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Void Function(Pointer<Void>, Uint32),
            void Function(Pointer<Void>, int)
          >('navigine_sdk_flutter_LiveObjectsLayer_setMode__Mode'));
        _setModeFfi(this.ptr, LiveObjectsLayerModeImpl.toInt(mode));
        exception.checkCallResult();
    }

    @override
    LiveObjectsLayerMode getMode() {
        final _getModeFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Uint32 Function(Pointer<Void>, ),
            int Function(Pointer<Void>, )
          >('navigine_sdk_flutter_LiveObjectsLayer_getMode'));
        final __resultHandle = _getModeFfi(this.ptr, );
        final _result = LiveObjectsLayerModeImpl.fromInt(__resultHandle);
        exception.checkCallResult();
        return _result;
    }

    @override
    void setFilter(LiveObjectsLayerFilter filter) {
        final _setFilterFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Void Function(Pointer<Void>, LiveObjectsLayerFilterNative),
            void Function(Pointer<Void>, LiveObjectsLayerFilterNative)
          >('navigine_sdk_flutter_LiveObjectsLayer_setFilter__Filter'));
        _setFilterFfi(this.ptr, LiveObjectsLayerFilterImpl.toNative(filter));
        exception.checkCallResult();
    }

    @override
    LiveObjectsLayerFilter getFilter() {
        final _getFilterFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            LiveObjectsLayerFilterNative Function(Pointer<Void>, ),
            LiveObjectsLayerFilterNative Function(Pointer<Void>, )
          >('navigine_sdk_flutter_LiveObjectsLayer_getFilter'));
        final __resultHandle = _getFilterFfi(this.ptr, );
        final _result = LiveObjectsLayerFilterImpl.fromNative(__resultHandle);
        exception.checkCallResult();
        return _result;
    }

    @override
    void addLiveObjectsLayerListener(LiveObjectsLayerListener listener) {
        final _addLiveObjectsLayerListenerFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Void Function(Pointer<Void>, Pointer<Void>),
            void Function(Pointer<Void>, Pointer<Void>)
          >('navigine_sdk_flutter_LiveObjectsLayer_addLiveObjectsLayerListener__Listener'));
        _addLiveObjectsLayerListenerFfi(this.ptr, LiveObjectsLayerListenerImpl.getNativePtr(listener));
        exception.checkCallResult();
    }

    @override
    void removeLiveObjectsLayerListener(LiveObjectsLayerListener listener) {
        final _removeLiveObjectsLayerListenerFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Void Function(Pointer<Void>, Pointer<Void>),
            void Function(Pointer<Void>, Pointer<Void>)
          >('navigine_sdk_flutter_LiveObjectsLayer_removeLiveObjectsLayerListener__Listener'));
        _removeLiveObjectsLayerListenerFfi(this.ptr, LiveObjectsLayerListenerImpl.getNativePtr(listener));
        exception.checkCallResult();
    }




}

// End of LiveObjectsLayer "private" section.
