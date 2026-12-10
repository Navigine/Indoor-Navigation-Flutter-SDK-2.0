part of 'application_list_listener.dart';

// ApplicationListListener "private" section, not exported.

final _navigine_sdk_flutter_ApplicationListListener_free = __lib.nativeLibrary.lookup<
    NativeFunction<Void Function(Pointer<Void>)>
  >('navigine_sdk_flutter_ApplicationListListener_free');

final _navigine_sdk_flutter_ApplicationListListener_CreateProxy = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
    Pointer<Void> Function(Pointer, Pointer),
    Pointer<Void> Function(Pointer, Pointer)
  >('navigine_sdk_flutter_ApplicationListListener_create_proxy'));

final _navigine_sdk_flutter_ApplicationListListener_SetPorts = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
    Pointer<Void> Function(Pointer<Void>, Int64, Int64),
    Pointer<Void> Function(Pointer<Void>, int, int)
  >('navigine_sdk_flutter_ApplicationListListener_set_ports'));

int _navigine_sdk_flutter_ApplicationListListener_onApplicationListLoadedStatic(Pointer<Void> _obj, Pointer<Void> applications) {
    
    final listener = ApplicationListListenerImpl._pointerToListener[_obj]?.target;
    if (listener == null) {
        throw Exception();
    }
    try  {
        listener.onApplicationListLoaded(
          ListApplicationInfoImpl.fromNativePtr(applications),
        );
        
    }
    catch (e, stack)  {
        exception.nativeAssert('Unhandled exception $e from native call listener\n$stack');
        rethrow;
    }
    return 0;
}

int _navigine_sdk_flutter_ApplicationListListener_onApplicationListFailedStatic(Pointer<Void> _obj, ErrorNative error) {
    
    final listener = ApplicationListListenerImpl._pointerToListener[_obj]?.target;
    if (listener == null) {
        throw Exception();
    }
    try  {
        listener.onApplicationListFailed(
          ErrorImpl.fromNative(error),
        );
        
    }
    catch (e, stack)  {
        exception.nativeAssert('Unhandled exception $e from native call listener\n$stack');
        rethrow;
    }
    return 0;
}


final class _navigine_sdk_flutter_ApplicationListListenerNativeWrapper implements Finalizable {
    _navigine_sdk_flutter_ApplicationListListenerNativeWrapper(this.ptr) {
      _finalizer.attach(this, ptr);
    }

    static final _finalizer = NativeFinalizer(_navigine_sdk_flutter_ApplicationListListener_free.cast());
    final Pointer<Void> ptr;
}

extension ApplicationListListenerImpl on ApplicationListListener  {
    static final _pointerToListener = <Pointer<Void>, WeakReference<ApplicationListListener>>{};
    static final _listenerToPointer = weak_map.WeakMap<ApplicationListListener, _navigine_sdk_flutter_ApplicationListListenerNativeWrapper?>();

    static void _destructor(dynamic data) {
        final int address = data;
        final ptr = Pointer<Void>.fromAddress(address);
        _pointerToListener.remove(ptr);
    }

    static Pointer<Void> _newNativeObject(ApplicationListListener obj) {
        final ptr = _navigine_sdk_flutter_ApplicationListListener_CreateProxy(
          Pointer.fromFunction<Uint8 Function(Pointer<Void>, Pointer<Void>)>(_navigine_sdk_flutter_ApplicationListListener_onApplicationListLoadedStatic, __lib.unknownError),
          Pointer.fromFunction<Uint8 Function(Pointer<Void>, ErrorNative)>(_navigine_sdk_flutter_ApplicationListListener_onApplicationListFailedStatic, __lib.unknownError),
        );
        _pointerToListener[ptr] = WeakReference(obj);
        _listenerToPointer[obj] = _navigine_sdk_flutter_ApplicationListListenerNativeWrapper(ptr);
        _navigine_sdk_flutter_ApplicationListListener_SetPorts(ptr, __lib.createPortWithCallback(_destructor), __lib.createExecutePort());
        return ptr;
    }

    static Pointer<Void> getNativePtr(ApplicationListListener? obj) {
        if (obj == null) return Pointer<Void>.fromAddress(0);
        final foundPointer = _listenerToPointer[obj];
        if (foundPointer == null) {
            return _newNativeObject(obj);
        }
        return foundPointer.ptr;
    }
}

// End of ApplicationListListener "private" section.
