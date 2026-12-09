part of 'live_objects_layer_listener.dart';

// LiveObjectsLayerListener "private" section, not exported.

final _navigine_sdk_flutter_LiveObjectsLayerListener_free = __lib.nativeLibrary.lookup<
    NativeFunction<Void Function(Pointer<Void>)>
  >('navigine_sdk_flutter_LiveObjectsLayerListener_free');

final _navigine_sdk_flutter_LiveObjectsLayerListener_CreateProxy = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
    Pointer<Void> Function(Pointer, Pointer, Pointer),
    Pointer<Void> Function(Pointer, Pointer, Pointer)
  >('navigine_sdk_flutter_LiveObjectsLayerListener_create_proxy'));

final _navigine_sdk_flutter_LiveObjectsLayerListener_SetPorts = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
    Pointer<Void> Function(Pointer<Void>, Int64, Int64),
    Pointer<Void> Function(Pointer<Void>, int, int)
  >('navigine_sdk_flutter_LiveObjectsLayerListener_set_ports'));

int _navigine_sdk_flutter_LiveObjectsLayerListener_onObjectClickStatic(Pointer<Void> _obj, LiveTrackedObjectInfoNative info) {
    
    final listener = LiveObjectsLayerListenerImpl._pointerToListener[_obj]?.target;
    if (listener == null) {
        throw Exception();
    }
    try  {
        listener.onObjectClick(
          LiveTrackedObjectInfoImpl.fromNative(info),
        );
        
    }
    catch (e, stack)  {
        exception.nativeAssert('Unhandled exception $e from native call listener\n$stack');
        rethrow;
    }
    return 0;
}

int _navigine_sdk_flutter_LiveObjectsLayerListener_onClusterClickStatic(Pointer<Void> _obj, Pointer<Void> infos) {
    
    final listener = LiveObjectsLayerListenerImpl._pointerToListener[_obj]?.target;
    if (listener == null) {
        throw Exception();
    }
    try  {
        listener.onClusterClick(
          ListLiveTrackedObjectInfoImpl.fromNativePtr(infos),
        );
        
    }
    catch (e, stack)  {
        exception.nativeAssert('Unhandled exception $e from native call listener\n$stack');
        rethrow;
    }
    return 0;
}

int _navigine_sdk_flutter_LiveObjectsLayerListener_onZoneClickStatic(Pointer<Void> _obj, LiveZoneClickInfoNative info) {
    
    final listener = LiveObjectsLayerListenerImpl._pointerToListener[_obj]?.target;
    if (listener == null) {
        throw Exception();
    }
    try  {
        listener.onZoneClick(
          LiveZoneClickInfoImpl.fromNative(info),
        );
        
    }
    catch (e, stack)  {
        exception.nativeAssert('Unhandled exception $e from native call listener\n$stack');
        rethrow;
    }
    return 0;
}


final class _navigine_sdk_flutter_LiveObjectsLayerListenerNativeWrapper implements Finalizable {
    _navigine_sdk_flutter_LiveObjectsLayerListenerNativeWrapper(this.ptr) {
      _finalizer.attach(this, ptr);
    }

    static final _finalizer = NativeFinalizer(_navigine_sdk_flutter_LiveObjectsLayerListener_free.cast());
    final Pointer<Void> ptr;
}

extension LiveObjectsLayerListenerImpl on LiveObjectsLayerListener  {
    static final _pointerToListener = <Pointer<Void>, WeakReference<LiveObjectsLayerListener>>{};
    static final _listenerToPointer = weak_map.WeakMap<LiveObjectsLayerListener, _navigine_sdk_flutter_LiveObjectsLayerListenerNativeWrapper?>();

    static void _destructor(dynamic data) {
        final int address = data;
        final ptr = Pointer<Void>.fromAddress(address);
        _pointerToListener.remove(ptr);
    }

    static Pointer<Void> _newNativeObject(LiveObjectsLayerListener obj) {
        final ptr = _navigine_sdk_flutter_LiveObjectsLayerListener_CreateProxy(
          Pointer.fromFunction<Uint8 Function(Pointer<Void>, LiveTrackedObjectInfoNative)>(_navigine_sdk_flutter_LiveObjectsLayerListener_onObjectClickStatic, __lib.unknownError),
          Pointer.fromFunction<Uint8 Function(Pointer<Void>, Pointer<Void>)>(_navigine_sdk_flutter_LiveObjectsLayerListener_onClusterClickStatic, __lib.unknownError),
          Pointer.fromFunction<Uint8 Function(Pointer<Void>, LiveZoneClickInfoNative)>(_navigine_sdk_flutter_LiveObjectsLayerListener_onZoneClickStatic, __lib.unknownError),
        );
        _pointerToListener[ptr] = WeakReference(obj);
        _listenerToPointer[obj] = _navigine_sdk_flutter_LiveObjectsLayerListenerNativeWrapper(ptr);
        _navigine_sdk_flutter_LiveObjectsLayerListener_SetPorts(ptr, __lib.createPortWithCallback(_destructor), __lib.createExecutePort());
        return ptr;
    }

    static Pointer<Void> getNativePtr(LiveObjectsLayerListener? obj) {
        if (obj == null) return Pointer<Void>.fromAddress(0);
        final foundPointer = _listenerToPointer[obj];
        if (foundPointer == null) {
            return _newNativeObject(obj);
        }
        return foundPointer.ptr;
    }
}

// End of LiveObjectsLayerListener "private" section.
