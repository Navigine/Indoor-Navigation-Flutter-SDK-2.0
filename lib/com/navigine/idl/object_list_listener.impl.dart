part of 'object_list_listener.dart';

// ObjectListListener "private" section, not exported.

final _navigine_sdk_flutter_ObjectListListener_free = __lib.nativeLibrary.lookup<
    NativeFunction<Void Function(Pointer<Void>)>
  >('navigine_sdk_flutter_ObjectListListener_free');

final _navigine_sdk_flutter_ObjectListListener_CreateProxy = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
    Pointer<Void> Function(Pointer, Pointer),
    Pointer<Void> Function(Pointer, Pointer)
  >('navigine_sdk_flutter_ObjectListListener_create_proxy'));

final _navigine_sdk_flutter_ObjectListListener_SetPorts = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
    Pointer<Void> Function(Pointer<Void>, Int64, Int64),
    Pointer<Void> Function(Pointer<Void>, int, int)
  >('navigine_sdk_flutter_ObjectListListener_set_ports'));

int _navigine_sdk_flutter_ObjectListListener_onObjectListUpdatedStatic(Pointer<Void> _obj, ObjectListStateNative state) {
    
    final listener = ObjectListListenerImpl._pointerToListener[_obj]?.target;
    if (listener == null) {
        throw Exception();
    }
    try  {
        listener.onObjectListUpdated(
          ObjectListStateImpl.fromNative(state),
        );
        
    }
    catch (e, stack)  {
        exception.nativeAssert('Unhandled exception $e from native call listener\n$stack');
        rethrow;
    }
    return 0;
}

int _navigine_sdk_flutter_ObjectListListener_onObjectListFailedStatic(Pointer<Void> _obj, ErrorNative error) {
    
    final listener = ObjectListListenerImpl._pointerToListener[_obj]?.target;
    if (listener == null) {
        throw Exception();
    }
    try  {
        listener.onObjectListFailed(
          ErrorImpl.fromNative(error),
        );
        
    }
    catch (e, stack)  {
        exception.nativeAssert('Unhandled exception $e from native call listener\n$stack');
        rethrow;
    }
    return 0;
}


final class _navigine_sdk_flutter_ObjectListListenerNativeWrapper implements Finalizable {
    _navigine_sdk_flutter_ObjectListListenerNativeWrapper(this.ptr) {
      _finalizer.attach(this, ptr);
    }

    static final _finalizer = NativeFinalizer(_navigine_sdk_flutter_ObjectListListener_free.cast());
    final Pointer<Void> ptr;
}

extension ObjectListListenerImpl on ObjectListListener  {
    static final _pointerToListener = <Pointer<Void>, WeakReference<ObjectListListener>>{};
    static final _listenerToPointer = weak_map.WeakMap<ObjectListListener, _navigine_sdk_flutter_ObjectListListenerNativeWrapper?>();

    static void _destructor(dynamic data) {
        final int address = data;
        final ptr = Pointer<Void>.fromAddress(address);
        _pointerToListener.remove(ptr);
    }

    static Pointer<Void> _newNativeObject(ObjectListListener obj) {
        final ptr = _navigine_sdk_flutter_ObjectListListener_CreateProxy(
          Pointer.fromFunction<Uint8 Function(Pointer<Void>, ObjectListStateNative)>(_navigine_sdk_flutter_ObjectListListener_onObjectListUpdatedStatic, __lib.unknownError),
          Pointer.fromFunction<Uint8 Function(Pointer<Void>, ErrorNative)>(_navigine_sdk_flutter_ObjectListListener_onObjectListFailedStatic, __lib.unknownError),
        );
        _pointerToListener[ptr] = WeakReference(obj);
        _listenerToPointer[obj] = _navigine_sdk_flutter_ObjectListListenerNativeWrapper(ptr);
        _navigine_sdk_flutter_ObjectListListener_SetPorts(ptr, __lib.createPortWithCallback(_destructor), __lib.createExecutePort());
        return ptr;
    }

    static Pointer<Void> getNativePtr(ObjectListListener? obj) {
        if (obj == null) return Pointer<Void>.fromAddress(0);
        final foundPointer = _listenerToPointer[obj];
        if (foundPointer == null) {
            return _newNativeObject(obj);
        }
        return foundPointer.ptr;
    }
}

// End of ObjectListListener "private" section.
