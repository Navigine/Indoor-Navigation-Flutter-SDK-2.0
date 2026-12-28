part of 'domains_listener.dart';

// DomainsListener "private" section, not exported.

final _navigine_sdk_flutter_DomainsListener_free = __lib.nativeLibrary.lookup<
    NativeFunction<Void Function(Pointer<Void>)>
  >('navigine_sdk_flutter_DomainsListener_free');

final _navigine_sdk_flutter_DomainsListener_CreateProxy = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
    Pointer<Void> Function(Pointer, Pointer),
    Pointer<Void> Function(Pointer, Pointer)
  >('navigine_sdk_flutter_DomainsListener_create_proxy'));

final _navigine_sdk_flutter_DomainsListener_SetPorts = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
    Pointer<Void> Function(Pointer<Void>, Int64, Int64),
    Pointer<Void> Function(Pointer<Void>, int, int)
  >('navigine_sdk_flutter_DomainsListener_set_ports'));


int _navigine_sdk_flutter_DomainsListener_onDomainsUpdatedStatic(Pointer<Void> _obj) {
    final listener = DomainsListenerImpl._pointerToListener[_obj]?.target;
    if (listener == null) {
        throw Exception();
    }
    try {
        listener.onDomainsUpdated(
        );
    }
    catch (e, stack) {
        exception.nativeAssert('Unhandled exception $e from native call listener\n$stack');
        rethrow;
    }
    return 0;
}

int _navigine_sdk_flutter_DomainsListener_onDomainsErrorStatic(Pointer<Void> _obj, ErrorNative error) {
    final listener = DomainsListenerImpl._pointerToListener[_obj]?.target;
    if (listener == null) {
        throw Exception();
    }
    try {
        listener.onDomainsError(
          ErrorImpl.fromNative(error),
        );
    }
    catch (e, stack) {
        exception.nativeAssert('Unhandled exception $e from native call listener\n$stack');
        rethrow;
    }
    return 0;
}


final class _navigine_sdk_flutter_DomainsListenerNativeWrapper implements Finalizable {
    _navigine_sdk_flutter_DomainsListenerNativeWrapper(this.ptr) {
      _finalizer.attach(this, ptr);
    }

    static final _finalizer = NativeFinalizer(_navigine_sdk_flutter_DomainsListener_free.cast());
    final Pointer<Void> ptr;
}

extension DomainsListenerImpl on DomainsListener {
    static final _pointerToListener = <Pointer<Void>, WeakReference<DomainsListener>>{};
    static final _listenerToPointer = weak_map.WeakMap<DomainsListener, _navigine_sdk_flutter_DomainsListenerNativeWrapper?>();

    static void _destructor(dynamic data) {
        final int address = data;
        final ptr = Pointer<Void>.fromAddress(address);
        _pointerToListener.remove(ptr);
    }

    static Pointer<Void> _newNativeObject(DomainsListener obj) {
        final ptr = _navigine_sdk_flutter_DomainsListener_CreateProxy(
          Pointer.fromFunction<Uint8 Function(Pointer<Void>)>(_navigine_sdk_flutter_DomainsListener_onDomainsUpdatedStatic, __lib.unknownError),
          Pointer.fromFunction<Uint8 Function(Pointer<Void>, ErrorNative)>(_navigine_sdk_flutter_DomainsListener_onDomainsErrorStatic, __lib.unknownError),
        );
        _pointerToListener[ptr] = WeakReference(obj);
        _listenerToPointer[obj] = _navigine_sdk_flutter_DomainsListenerNativeWrapper(ptr);
        _navigine_sdk_flutter_DomainsListener_SetPorts(ptr, __lib.createPortWithCallback(_destructor), __lib.createExecutePort());
        return ptr;
    }

    static Pointer<Void> getNativePtr(DomainsListener? obj) {
        if (obj == null) return Pointer<Void>.fromAddress(0);
        final foundPointer = _listenerToPointer[obj];
        if (foundPointer == null) {
            return _newNativeObject(obj);
        }
        return foundPointer.ptr;
    }
}

// End of DomainsListener "private" section.
