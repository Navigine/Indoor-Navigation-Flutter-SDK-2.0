part of 'application_manager.dart';

// ApplicationManager "private" section, not exported.

final _navigine_sdk_flutter_ApplicationManager_free = __lib.nativeLibrary.lookup<
    NativeFunction<Void Function(Pointer<Void>)>
  >('navigine_sdk_flutter_ApplicationManager_free');


class ApplicationManager$Impl implements ApplicationManager, Finalizable {
    @protected
    final Pointer<Void> ptr;
    static final _finalizer = NativeFinalizer(_navigine_sdk_flutter_ApplicationManager_free.cast());

    ApplicationManager$Impl.fromExternalPtr(this.ptr);

    @internal
    ApplicationManager$Impl.fromNativePtrImpl(this.ptr) {
      _finalizer.attach(this, ptr);
    }

    @internal
    factory ApplicationManager$Impl.fromNativePtr(Pointer<Void> ptr) =>
        ApplicationManager$Impl.fromNativePtrImpl(ptr);


    static Pointer<Void> getNativePtr(ApplicationManager? obj) {
        if (obj == null) return Pointer<Void>.fromAddress(0);
        return (obj as ApplicationManager$Impl).ptr;
    }

    static ApplicationManager? fromOptionalPtr(Pointer<Void> ptr) {
        if (ptr.address == 0) return null;
        return ApplicationManager$Impl.fromNativePtr(ptr);
    }

    @override
    void addApplicationListListener(ApplicationListListener listener) {
        final _addApplicationListListenerFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Void Function(Pointer<Void>, Pointer<Void>),
            void Function(Pointer<Void>, Pointer<Void>)
          >('navigine_sdk_flutter_ApplicationManager_addApplicationListListener__Listener'));
        _addApplicationListListenerFfi(this.ptr, ApplicationListListenerImpl.getNativePtr(listener));
        exception.checkCallResult();
    }

    @override
    void removeApplicationListListener(ApplicationListListener listener) {
        final _removeApplicationListListenerFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Void Function(Pointer<Void>, Pointer<Void>),
            void Function(Pointer<Void>, Pointer<Void>)
          >('navigine_sdk_flutter_ApplicationManager_removeApplicationListListener__Listener'));
        _removeApplicationListListenerFfi(this.ptr, ApplicationListListenerImpl.getNativePtr(listener));
        exception.checkCallResult();
    }

    @override
    void updateApplicationList() {
        final _updateApplicationListFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Void Function(Pointer<Void>, ),
            void Function(Pointer<Void>, )
          >('navigine_sdk_flutter_ApplicationManager_updateApplicationList'));
        _updateApplicationListFfi(this.ptr, );
        exception.checkCallResult();
    }

    @override
    List<ApplicationInfo> getApplicationList() {
        final _getApplicationListFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Pointer<Void> Function(Pointer<Void>, ),
            Pointer<Void> Function(Pointer<Void>, )
          >('navigine_sdk_flutter_ApplicationManager_getApplicationList'));
        final __resultHandle = _getApplicationListFfi(this.ptr, );
        final _result = ListApplicationInfoImpl.fromNativePtr(__resultHandle);
        exception.checkCallResult();
        return _result;
    }

    @override
    void setAppId(int appId) {
        final _setAppIdFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Void Function(Pointer<Void>, Int32),
            void Function(Pointer<Void>, int)
          >('navigine_sdk_flutter_ApplicationManager_setAppId__AppId'));
        _setAppIdFfi(this.ptr, appId);
        exception.checkCallResult();
    }

    @override
    int getAppId() {
        final _getAppIdFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Int32 Function(Pointer<Void>, ),
            int Function(Pointer<Void>, )
          >('navigine_sdk_flutter_ApplicationManager_getAppId'));
        final __resultHandle = _getAppIdFfi(this.ptr, );
        final _result = __resultHandle;
        exception.checkCallResult();
        return _result;
    }




}

// End of ApplicationManager "private" section.
