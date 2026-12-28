part of 'navigine_auth_listener.dart';

// NavigineAuthListener "private" section, not exported.

final _navigine_sdk_flutter_NavigineAuthListener_free = __lib.nativeLibrary.lookup<
    NativeFunction<Void Function(Pointer<Void>)>
  >('navigine_sdk_flutter_NavigineAuthListener_free');

final _navigine_sdk_flutter_NavigineAuthListener_CreateProxy = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
    Pointer<Void> Function(Pointer, Pointer, Pointer),
    Pointer<Void> Function(Pointer, Pointer, Pointer)
  >('navigine_sdk_flutter_NavigineAuthListener_create_proxy'));

final _navigine_sdk_flutter_NavigineAuthListener_SetPorts = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
    Pointer<Void> Function(Pointer<Void>, Int64, Int64),
    Pointer<Void> Function(Pointer<Void>, int, int)
  >('navigine_sdk_flutter_NavigineAuthListener_set_ports'));


int _navigine_sdk_flutter_NavigineAuthListener_onTokenUpdatedStatic(Pointer<Void> _obj, NativeString token) {
    final listener = NavigineAuthListenerImpl._pointerToListener[_obj]?.target;
    if (listener == null) {
        throw Exception();
    }
    try {
        listener.onTokenUpdated(
          toPlatformString(token),
        );
    }
    catch (e, stack) {
        exception.nativeAssert('Unhandled exception $e from native call listener\n$stack');
        rethrow;
    }
    return 0;
}

int _navigine_sdk_flutter_NavigineAuthListener_onAuthorizedStatic(Pointer<Void> _obj, NativeString userHash) {
    final listener = NavigineAuthListenerImpl._pointerToListener[_obj]?.target;
    if (listener == null) {
        throw Exception();
    }
    try {
        listener.onAuthorized(
          toPlatformString(userHash),
        );
    }
    catch (e, stack) {
        exception.nativeAssert('Unhandled exception $e from native call listener\n$stack');
        rethrow;
    }
    return 0;
}

int _navigine_sdk_flutter_NavigineAuthListener_onAuthErrorStatic(Pointer<Void> _obj, ErrorNative error) {
    final listener = NavigineAuthListenerImpl._pointerToListener[_obj]?.target;
    if (listener == null) {
        throw Exception();
    }
    try {
        listener.onAuthError(
          ErrorImpl.fromNative(error),
        );
    }
    catch (e, stack) {
        exception.nativeAssert('Unhandled exception $e from native call listener\n$stack');
        rethrow;
    }
    return 0;
}


final class _navigine_sdk_flutter_NavigineAuthListenerNativeWrapper implements Finalizable {
    _navigine_sdk_flutter_NavigineAuthListenerNativeWrapper(this.ptr) {
      _finalizer.attach(this, ptr);
    }

    static final _finalizer = NativeFinalizer(_navigine_sdk_flutter_NavigineAuthListener_free.cast());
    final Pointer<Void> ptr;
}

extension NavigineAuthListenerImpl on NavigineAuthListener {
    static final _pointerToListener = <Pointer<Void>, WeakReference<NavigineAuthListener>>{};
    static final _listenerToPointer = weak_map.WeakMap<NavigineAuthListener, _navigine_sdk_flutter_NavigineAuthListenerNativeWrapper?>();

    static void _destructor(dynamic data) {
        final int address = data;
        final ptr = Pointer<Void>.fromAddress(address);
        _pointerToListener.remove(ptr);
    }

    static Pointer<Void> _newNativeObject(NavigineAuthListener obj) {
        final ptr = _navigine_sdk_flutter_NavigineAuthListener_CreateProxy(
          Pointer.fromFunction<Uint8 Function(Pointer<Void>, NativeString)>(_navigine_sdk_flutter_NavigineAuthListener_onTokenUpdatedStatic, __lib.unknownError),
          Pointer.fromFunction<Uint8 Function(Pointer<Void>, NativeString)>(_navigine_sdk_flutter_NavigineAuthListener_onAuthorizedStatic, __lib.unknownError),
          Pointer.fromFunction<Uint8 Function(Pointer<Void>, ErrorNative)>(_navigine_sdk_flutter_NavigineAuthListener_onAuthErrorStatic, __lib.unknownError),
        );
        _pointerToListener[ptr] = WeakReference(obj);
        _listenerToPointer[obj] = _navigine_sdk_flutter_NavigineAuthListenerNativeWrapper(ptr);
        _navigine_sdk_flutter_NavigineAuthListener_SetPorts(ptr, __lib.createPortWithCallback(_destructor), __lib.createExecutePort());
        return ptr;
    }

    static Pointer<Void> getNativePtr(NavigineAuthListener? obj) {
        if (obj == null) return Pointer<Void>.fromAddress(0);
        final foundPointer = _listenerToPointer[obj];
        if (foundPointer == null) {
            return _newNativeObject(obj);
        }
        return foundPointer.ptr;
    }
}

// End of NavigineAuthListener "private" section.
