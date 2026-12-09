part of 'live_data_listener.dart';

// LiveDataListener "private" section, not exported.

final _navigine_sdk_flutter_LiveDataListener_free = __lib.nativeLibrary.lookup<
    NativeFunction<Void Function(Pointer<Void>)>
  >('navigine_sdk_flutter_LiveDataListener_free');

final _navigine_sdk_flutter_LiveDataListener_CreateProxy = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
    Pointer<Void> Function(Pointer, Pointer, Pointer, Pointer),
    Pointer<Void> Function(Pointer, Pointer, Pointer, Pointer)
  >('navigine_sdk_flutter_LiveDataListener_create_proxy'));

final _navigine_sdk_flutter_LiveDataListener_SetPorts = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
    Pointer<Void> Function(Pointer<Void>, Int64, Int64),
    Pointer<Void> Function(Pointer<Void>, int, int)
  >('navigine_sdk_flutter_LiveDataListener_set_ports'));

int _navigine_sdk_flutter_LiveDataListener_onLiveObjectAppearedStatic(Pointer<Void> _obj, LiveObjectNative object) {
    
    final listener = LiveDataListenerImpl._pointerToListener[_obj]?.target;
    if (listener == null) {
        throw Exception();
    }
    try  {
        listener.onLiveObjectAppeared(
          LiveObjectImpl.fromNative(object),
        );
        
    }
    catch (e, stack)  {
        exception.nativeAssert('Unhandled exception $e from native call listener\n$stack');
        rethrow;
    }
    return 0;
}

int _navigine_sdk_flutter_LiveDataListener_onLiveObjectUpdatedStatic(Pointer<Void> _obj, LiveObjectNative object) {
    
    final listener = LiveDataListenerImpl._pointerToListener[_obj]?.target;
    if (listener == null) {
        throw Exception();
    }
    try  {
        listener.onLiveObjectUpdated(
          LiveObjectImpl.fromNative(object),
        );
        
    }
    catch (e, stack)  {
        exception.nativeAssert('Unhandled exception $e from native call listener\n$stack');
        rethrow;
    }
    return 0;
}

int _navigine_sdk_flutter_LiveDataListener_onLiveObjectGoneStatic(Pointer<Void> _obj, int objectId) {
    
    final listener = LiveDataListenerImpl._pointerToListener[_obj]?.target;
    if (listener == null) {
        throw Exception();
    }
    try  {
        listener.onLiveObjectGone(
          objectId,
        );
        
    }
    catch (e, stack)  {
        exception.nativeAssert('Unhandled exception $e from native call listener\n$stack');
        rethrow;
    }
    return 0;
}

int _navigine_sdk_flutter_LiveDataListener_onLiveDataFailedStatic(Pointer<Void> _obj, ErrorNative error) {
    
    final listener = LiveDataListenerImpl._pointerToListener[_obj]?.target;
    if (listener == null) {
        throw Exception();
    }
    try  {
        listener.onLiveDataFailed(
          ErrorImpl.fromNative(error),
        );
        
    }
    catch (e, stack)  {
        exception.nativeAssert('Unhandled exception $e from native call listener\n$stack');
        rethrow;
    }
    return 0;
}


final class _navigine_sdk_flutter_LiveDataListenerNativeWrapper implements Finalizable {
    _navigine_sdk_flutter_LiveDataListenerNativeWrapper(this.ptr) {
      _finalizer.attach(this, ptr);
    }

    static final _finalizer = NativeFinalizer(_navigine_sdk_flutter_LiveDataListener_free.cast());
    final Pointer<Void> ptr;
}

extension LiveDataListenerImpl on LiveDataListener  {
    static final _pointerToListener = <Pointer<Void>, WeakReference<LiveDataListener>>{};
    static final _listenerToPointer = weak_map.WeakMap<LiveDataListener, _navigine_sdk_flutter_LiveDataListenerNativeWrapper?>();

    static void _destructor(dynamic data) {
        final int address = data;
        final ptr = Pointer<Void>.fromAddress(address);
        _pointerToListener.remove(ptr);
    }

    static Pointer<Void> _newNativeObject(LiveDataListener obj) {
        final ptr = _navigine_sdk_flutter_LiveDataListener_CreateProxy(
          Pointer.fromFunction<Uint8 Function(Pointer<Void>, LiveObjectNative)>(_navigine_sdk_flutter_LiveDataListener_onLiveObjectAppearedStatic, __lib.unknownError),
          Pointer.fromFunction<Uint8 Function(Pointer<Void>, LiveObjectNative)>(_navigine_sdk_flutter_LiveDataListener_onLiveObjectUpdatedStatic, __lib.unknownError),
          Pointer.fromFunction<Uint8 Function(Pointer<Void>, Int32)>(_navigine_sdk_flutter_LiveDataListener_onLiveObjectGoneStatic, __lib.unknownError),
          Pointer.fromFunction<Uint8 Function(Pointer<Void>, ErrorNative)>(_navigine_sdk_flutter_LiveDataListener_onLiveDataFailedStatic, __lib.unknownError),
        );
        _pointerToListener[ptr] = WeakReference(obj);
        _listenerToPointer[obj] = _navigine_sdk_flutter_LiveDataListenerNativeWrapper(ptr);
        _navigine_sdk_flutter_LiveDataListener_SetPorts(ptr, __lib.createPortWithCallback(_destructor), __lib.createExecutePort());
        return ptr;
    }

    static Pointer<Void> getNativePtr(LiveDataListener? obj) {
        if (obj == null) return Pointer<Void>.fromAddress(0);
        final foundPointer = _listenerToPointer[obj];
        if (foundPointer == null) {
            return _newNativeObject(obj);
        }
        return foundPointer.ptr;
    }
}

// End of LiveDataListener "private" section.
