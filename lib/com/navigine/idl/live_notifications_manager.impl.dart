part of 'live_notifications_manager.dart';

// LiveNotificationsManager "private" section, not exported.

final _navigine_sdk_flutter_LiveNotificationsManager_free = __lib.nativeLibrary.lookup<
    NativeFunction<Void Function(Pointer<Void>)>
  >('navigine_sdk_flutter_LiveNotificationsManager_free');


class LiveNotificationsManager$Impl implements LiveNotificationsManager, Finalizable {
    @protected
    final Pointer<Void> ptr;
    static final _finalizer = NativeFinalizer(_navigine_sdk_flutter_LiveNotificationsManager_free.cast());

    LiveNotificationsManager$Impl.fromExternalPtr(this.ptr);

    @internal
    LiveNotificationsManager$Impl.fromNativePtrImpl(this.ptr) {
      _finalizer.attach(this, ptr);
    }

    @internal
    factory LiveNotificationsManager$Impl.fromNativePtr(Pointer<Void> ptr) =>
        LiveNotificationsManager$Impl.fromNativePtrImpl(ptr);


    static Pointer<Void> getNativePtr(LiveNotificationsManager? obj) {
        if (obj == null) return Pointer<Void>.fromAddress(0);
        return (obj as LiveNotificationsManager$Impl).ptr;
    }

    static LiveNotificationsManager? fromOptionalPtr(Pointer<Void> ptr) {
        if (ptr.address == 0) return null;
        return LiveNotificationsManager$Impl.fromNativePtr(ptr);
    }

    @override
    void addLiveNotificationsListener(LiveNotificationsListener listener) {
        final _addLiveNotificationsListenerFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Void Function(Pointer<Void>, Pointer<Void>),
            void Function(Pointer<Void>, Pointer<Void>)
          >('navigine_sdk_flutter_LiveNotificationsManager_addLiveNotificationsListener__Listener'));
        _addLiveNotificationsListenerFfi(this.ptr, LiveNotificationsListenerImpl.getNativePtr(listener));
        exception.checkCallResult();
    }

    @override
    void removeLiveNotificationsListener(LiveNotificationsListener listener) {
        final _removeLiveNotificationsListenerFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Void Function(Pointer<Void>, Pointer<Void>),
            void Function(Pointer<Void>, Pointer<Void>)
          >('navigine_sdk_flutter_LiveNotificationsManager_removeLiveNotificationsListener__Listener'));
        _removeLiveNotificationsListenerFfi(this.ptr, LiveNotificationsListenerImpl.getNativePtr(listener));
        exception.checkCallResult();
    }




}

// End of LiveNotificationsManager "private" section.
