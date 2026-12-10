part of 'tracking_auth_listener.dart';

// TrackingAuthListener "private" section, not exported.

final _navigine_sdk_flutter_TrackingAuthListener_free = __lib.nativeLibrary.lookup<
    NativeFunction<Void Function(Pointer<Void>)>
  >('navigine_sdk_flutter_TrackingAuthListener_free');

final _navigine_sdk_flutter_TrackingAuthListener_CreateProxy = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
    Pointer<Void> Function(Pointer, Pointer),
    Pointer<Void> Function(Pointer, Pointer)
  >('navigine_sdk_flutter_TrackingAuthListener_create_proxy'));

final _navigine_sdk_flutter_TrackingAuthListener_SetPorts = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
    Pointer<Void> Function(Pointer<Void>, Int64, Int64),
    Pointer<Void> Function(Pointer<Void>, int, int)
  >('navigine_sdk_flutter_TrackingAuthListener_set_ports'));

int _navigine_sdk_flutter_TrackingAuthListener_onTokenUpdatedStatic(Pointer<Void> _obj, NativeString token) {
    
    final listener = TrackingAuthListenerImpl._pointerToListener[_obj]?.target;
    if (listener == null) {
        throw Exception();
    }
    try  {
        listener.onTokenUpdated(
          toPlatformString(token),
        );
        
    }
    catch (e, stack)  {
        exception.nativeAssert('Unhandled exception $e from native call listener\n$stack');
        rethrow;
    }
    return 0;
}

int _navigine_sdk_flutter_TrackingAuthListener_onAuthErrorStatic(Pointer<Void> _obj, ErrorNative error) {
    
    final listener = TrackingAuthListenerImpl._pointerToListener[_obj]?.target;
    if (listener == null) {
        throw Exception();
    }
    try  {
        listener.onAuthError(
          ErrorImpl.fromNative(error),
        );
        
    }
    catch (e, stack)  {
        exception.nativeAssert('Unhandled exception $e from native call listener\n$stack');
        rethrow;
    }
    return 0;
}


final class _navigine_sdk_flutter_TrackingAuthListenerNativeWrapper implements Finalizable {
    _navigine_sdk_flutter_TrackingAuthListenerNativeWrapper(this.ptr) {
      _finalizer.attach(this, ptr);
    }

    static final _finalizer = NativeFinalizer(_navigine_sdk_flutter_TrackingAuthListener_free.cast());
    final Pointer<Void> ptr;
}

extension TrackingAuthListenerImpl on TrackingAuthListener  {
    static final _pointerToListener = <Pointer<Void>, WeakReference<TrackingAuthListener>>{};
    static final _listenerToPointer = weak_map.WeakMap<TrackingAuthListener, _navigine_sdk_flutter_TrackingAuthListenerNativeWrapper?>();

    static void _destructor(dynamic data) {
        final int address = data;
        final ptr = Pointer<Void>.fromAddress(address);
        _pointerToListener.remove(ptr);
    }

    static Pointer<Void> _newNativeObject(TrackingAuthListener obj) {
        final ptr = _navigine_sdk_flutter_TrackingAuthListener_CreateProxy(
          Pointer.fromFunction<Uint8 Function(Pointer<Void>, NativeString)>(_navigine_sdk_flutter_TrackingAuthListener_onTokenUpdatedStatic, __lib.unknownError),
          Pointer.fromFunction<Uint8 Function(Pointer<Void>, ErrorNative)>(_navigine_sdk_flutter_TrackingAuthListener_onAuthErrorStatic, __lib.unknownError),
        );
        _pointerToListener[ptr] = WeakReference(obj);
        _listenerToPointer[obj] = _navigine_sdk_flutter_TrackingAuthListenerNativeWrapper(ptr);
        _navigine_sdk_flutter_TrackingAuthListener_SetPorts(ptr, __lib.createPortWithCallback(_destructor), __lib.createExecutePort());
        return ptr;
    }

    static Pointer<Void> getNativePtr(TrackingAuthListener? obj) {
        if (obj == null) return Pointer<Void>.fromAddress(0);
        final foundPointer = _listenerToPointer[obj];
        if (foundPointer == null) {
            return _newNativeObject(obj);
        }
        return foundPointer.ptr;
    }
}

// End of TrackingAuthListener "private" section.
