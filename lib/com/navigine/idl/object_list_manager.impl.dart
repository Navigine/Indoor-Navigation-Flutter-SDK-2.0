part of 'object_list_manager.dart';

// ObjectListManager "private" section, not exported.

final _navigine_sdk_flutter_ObjectListManager_free = __lib.nativeLibrary.lookup<
    NativeFunction<Void Function(Pointer<Void>)>
  >('navigine_sdk_flutter_ObjectListManager_free');


class ObjectListManager$Impl implements ObjectListManager, Finalizable {
    @protected
    final Pointer<Void> ptr;
    static final _finalizer = NativeFinalizer(_navigine_sdk_flutter_ObjectListManager_free.cast());

    ObjectListManager$Impl.fromExternalPtr(this.ptr);

    @internal
    ObjectListManager$Impl.fromNativePtrImpl(this.ptr) {
      _finalizer.attach(this, ptr);
    }

    @internal
    factory ObjectListManager$Impl.fromNativePtr(Pointer<Void> ptr) =>
        ObjectListManager$Impl.fromNativePtrImpl(ptr);


    static Pointer<Void> getNativePtr(ObjectListManager? obj) {
        if (obj == null) return Pointer<Void>.fromAddress(0);
        return (obj as ObjectListManager$Impl).ptr;
    }

    static ObjectListManager? fromOptionalPtr(Pointer<Void> ptr) {
        if (ptr.address == 0) return null;
        return ObjectListManager$Impl.fromNativePtr(ptr);
    }

    @override
    void addObjectListListener(ObjectListListener listener) {
        final _addObjectListListenerFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Void Function(Pointer<Void>, Pointer<Void>),
            void Function(Pointer<Void>, Pointer<Void>)
          >('navigine_sdk_flutter_ObjectListManager_addObjectListListener__Listener'));
        _addObjectListListenerFfi(this.ptr, ObjectListListenerImpl.getNativePtr(listener));
        exception.checkCallResult();
    }

    @override
    void removeObjectListListener(ObjectListListener listener) {
        final _removeObjectListListenerFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Void Function(Pointer<Void>, Pointer<Void>),
            void Function(Pointer<Void>, Pointer<Void>)
          >('navigine_sdk_flutter_ObjectListManager_removeObjectListListener__Listener'));
        _removeObjectListListenerFfi(this.ptr, ObjectListListenerImpl.getNativePtr(listener));
        exception.checkCallResult();
    }

    @override
    ObjectListState getState() {
        final _getStateFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            ObjectListStateNative Function(Pointer<Void>, ),
            ObjectListStateNative Function(Pointer<Void>, )
          >('navigine_sdk_flutter_ObjectListManager_getState'));
        final __resultHandle = _getStateFfi(this.ptr, );
        final _result = ObjectListStateImpl.fromNative(__resultHandle);
        exception.checkCallResult();
        return _result;
    }

    @override
    void refresh() {
        final _refreshFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Void Function(Pointer<Void>, ),
            void Function(Pointer<Void>, )
          >('navigine_sdk_flutter_ObjectListManager_refresh'));
        _refreshFfi(this.ptr, );
        exception.checkCallResult();
    }




}

// End of ObjectListManager "private" section.
