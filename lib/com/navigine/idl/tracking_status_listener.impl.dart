part of 'tracking_status_listener.dart';

// TrackingStatusListener "private" section, not exported.

final _navigine_sdk_flutter_TrackingStatusListener_free = __lib.nativeLibrary.lookup<
    NativeFunction<Void Function(Pointer<Void>)>
  >('navigine_sdk_flutter_TrackingStatusListener_free');

final _navigine_sdk_flutter_TrackingStatusListener_CreateProxy = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
    Pointer<Void> Function(Pointer, Pointer),
    Pointer<Void> Function(Pointer, Pointer)
  >('navigine_sdk_flutter_TrackingStatusListener_create_proxy'));

final _navigine_sdk_flutter_TrackingStatusListener_SetPorts = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
    Pointer<Void> Function(Pointer<Void>, Int64, Int64),
    Pointer<Void> Function(Pointer<Void>, int, int)
  >('navigine_sdk_flutter_TrackingStatusListener_set_ports'));

int _navigine_sdk_flutter_TrackingStatusListener_onMqttStatusChangedStatic(Pointer<Void> _obj, int status) {
    
    final listener = TrackingStatusListenerImpl._pointerToListener[_obj]?.target;
    if (listener == null) {
        throw Exception();
    }
    try  {
        listener.onMqttStatusChanged(
          TrackingMqttStatusImpl.fromInt(status),
        );
        
    }
    catch (e, stack)  {
        exception.nativeAssert('Unhandled exception $e from native call listener\n$stack');
        rethrow;
    }
    return 0;
}

int _navigine_sdk_flutter_TrackingStatusListener_onAuthStatusChangedStatic(Pointer<Void> _obj, int status) {
    
    final listener = TrackingStatusListenerImpl._pointerToListener[_obj]?.target;
    if (listener == null) {
        throw Exception();
    }
    try  {
        listener.onAuthStatusChanged(
          TrackingAuthStatusImpl.fromInt(status),
        );
        
    }
    catch (e, stack)  {
        exception.nativeAssert('Unhandled exception $e from native call listener\n$stack');
        rethrow;
    }
    return 0;
}


final class _navigine_sdk_flutter_TrackingStatusListenerNativeWrapper implements Finalizable {
    _navigine_sdk_flutter_TrackingStatusListenerNativeWrapper(this.ptr) {
      _finalizer.attach(this, ptr);
    }

    static final _finalizer = NativeFinalizer(_navigine_sdk_flutter_TrackingStatusListener_free.cast());
    final Pointer<Void> ptr;
}

extension TrackingStatusListenerImpl on TrackingStatusListener  {
    static final _pointerToListener = <Pointer<Void>, WeakReference<TrackingStatusListener>>{};
    static final _listenerToPointer = weak_map.WeakMap<TrackingStatusListener, _navigine_sdk_flutter_TrackingStatusListenerNativeWrapper?>();

    static void _destructor(dynamic data) {
        final int address = data;
        final ptr = Pointer<Void>.fromAddress(address);
        _pointerToListener.remove(ptr);
    }

    static Pointer<Void> _newNativeObject(TrackingStatusListener obj) {
        final ptr = _navigine_sdk_flutter_TrackingStatusListener_CreateProxy(
          Pointer.fromFunction<Uint8 Function(Pointer<Void>, Uint32)>(_navigine_sdk_flutter_TrackingStatusListener_onMqttStatusChangedStatic, __lib.unknownError),
          Pointer.fromFunction<Uint8 Function(Pointer<Void>, Uint32)>(_navigine_sdk_flutter_TrackingStatusListener_onAuthStatusChangedStatic, __lib.unknownError),
        );
        _pointerToListener[ptr] = WeakReference(obj);
        _listenerToPointer[obj] = _navigine_sdk_flutter_TrackingStatusListenerNativeWrapper(ptr);
        _navigine_sdk_flutter_TrackingStatusListener_SetPorts(ptr, __lib.createPortWithCallback(_destructor), __lib.createExecutePort());
        return ptr;
    }

    static Pointer<Void> getNativePtr(TrackingStatusListener? obj) {
        if (obj == null) return Pointer<Void>.fromAddress(0);
        final foundPointer = _listenerToPointer[obj];
        if (foundPointer == null) {
            return _newNativeObject(obj);
        }
        return foundPointer.ptr;
    }
}

// End of TrackingStatusListener "private" section.
