part of 'live_data_manager.dart';

// LiveDataManager "private" section, not exported.

final _navigine_sdk_flutter_LiveDataManager_free = __lib.nativeLibrary.lookup<
    NativeFunction<Void Function(Pointer<Void>)>
  >('navigine_sdk_flutter_LiveDataManager_free');


class LiveDataManager$Impl implements LiveDataManager, Finalizable {
    @protected
    final Pointer<Void> ptr;
    static final _finalizer = NativeFinalizer(_navigine_sdk_flutter_LiveDataManager_free.cast());

    LiveDataManager$Impl.fromExternalPtr(this.ptr);

    @internal
    LiveDataManager$Impl.fromNativePtrImpl(this.ptr) {
      _finalizer.attach(this, ptr);
    }

    @internal
    factory LiveDataManager$Impl.fromNativePtr(Pointer<Void> ptr) =>
        LiveDataManager$Impl.fromNativePtrImpl(ptr);


    static Pointer<Void> getNativePtr(LiveDataManager? obj) {
        if (obj == null) return Pointer<Void>.fromAddress(0);
        return (obj as LiveDataManager$Impl).ptr;
    }

    static LiveDataManager? fromOptionalPtr(Pointer<Void> ptr) {
        if (ptr.address == 0) return null;
        return LiveDataManager$Impl.fromNativePtr(ptr);
    }

    @override
    void addLiveDataListener(LiveDataListener listener) {
        final _addLiveDataListenerFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Void Function(Pointer<Void>, Pointer<Void>),
            void Function(Pointer<Void>, Pointer<Void>)
          >('navigine_sdk_flutter_LiveDataManager_addLiveDataListener__Listener'));
        _addLiveDataListenerFfi(this.ptr, LiveDataListenerImpl.getNativePtr(listener));
        exception.checkCallResult();
    }

    @override
    void removeLiveDataListener(LiveDataListener listener) {
        final _removeLiveDataListenerFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Void Function(Pointer<Void>, Pointer<Void>),
            void Function(Pointer<Void>, Pointer<Void>)
          >('navigine_sdk_flutter_LiveDataManager_removeLiveDataListener__Listener'));
        _removeLiveDataListenerFfi(this.ptr, LiveDataListenerImpl.getNativePtr(listener));
        exception.checkCallResult();
    }




}

// End of LiveDataManager "private" section.
