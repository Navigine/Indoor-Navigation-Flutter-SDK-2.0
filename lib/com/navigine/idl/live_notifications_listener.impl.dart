part of 'live_notifications_listener.dart';

// LiveNotificationsListener "private" section, not exported.

final _navigine_sdk_flutter_LiveNotificationsListener_free = __lib.nativeLibrary.lookup<
    NativeFunction<Void Function(Pointer<Void>)>
  >('navigine_sdk_flutter_LiveNotificationsListener_free');

final _navigine_sdk_flutter_LiveNotificationsListener_CreateProxy = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
    Pointer<Void> Function(Pointer, Pointer),
    Pointer<Void> Function(Pointer, Pointer)
  >('navigine_sdk_flutter_LiveNotificationsListener_create_proxy'));

final _navigine_sdk_flutter_LiveNotificationsListener_SetPorts = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
    Pointer<Void> Function(Pointer<Void>, Int64, Int64),
    Pointer<Void> Function(Pointer<Void>, int, int)
  >('navigine_sdk_flutter_LiveNotificationsListener_set_ports'));

int _navigine_sdk_flutter_LiveNotificationsListener_onNotificationReceivedStatic(Pointer<Void> _obj, LiveNotificationNative notification) {
    
    final listener = LiveNotificationsListenerImpl._pointerToListener[_obj]?.target;
    if (listener == null) {
        throw Exception();
    }
    try  {
        listener.onNotificationReceived(
          LiveNotificationImpl.fromNative(notification),
        );
        
    }
    catch (e, stack)  {
        exception.nativeAssert('Unhandled exception $e from native call listener\n$stack');
        rethrow;
    }
    return 0;
}

int _navigine_sdk_flutter_LiveNotificationsListener_onLiveNotificationsFailedStatic(Pointer<Void> _obj, ErrorNative error) {
    
    final listener = LiveNotificationsListenerImpl._pointerToListener[_obj]?.target;
    if (listener == null) {
        throw Exception();
    }
    try  {
        listener.onLiveNotificationsFailed(
          ErrorImpl.fromNative(error),
        );
        
    }
    catch (e, stack)  {
        exception.nativeAssert('Unhandled exception $e from native call listener\n$stack');
        rethrow;
    }
    return 0;
}


final class _navigine_sdk_flutter_LiveNotificationsListenerNativeWrapper implements Finalizable {
    _navigine_sdk_flutter_LiveNotificationsListenerNativeWrapper(this.ptr) {
      _finalizer.attach(this, ptr);
    }

    static final _finalizer = NativeFinalizer(_navigine_sdk_flutter_LiveNotificationsListener_free.cast());
    final Pointer<Void> ptr;
}

extension LiveNotificationsListenerImpl on LiveNotificationsListener  {
    static final _pointerToListener = <Pointer<Void>, WeakReference<LiveNotificationsListener>>{};
    static final _listenerToPointer = weak_map.WeakMap<LiveNotificationsListener, _navigine_sdk_flutter_LiveNotificationsListenerNativeWrapper?>();

    static void _destructor(dynamic data) {
        final int address = data;
        final ptr = Pointer<Void>.fromAddress(address);
        _pointerToListener.remove(ptr);
    }

    static Pointer<Void> _newNativeObject(LiveNotificationsListener obj) {
        final ptr = _navigine_sdk_flutter_LiveNotificationsListener_CreateProxy(
          Pointer.fromFunction<Uint8 Function(Pointer<Void>, LiveNotificationNative)>(_navigine_sdk_flutter_LiveNotificationsListener_onNotificationReceivedStatic, __lib.unknownError),
          Pointer.fromFunction<Uint8 Function(Pointer<Void>, ErrorNative)>(_navigine_sdk_flutter_LiveNotificationsListener_onLiveNotificationsFailedStatic, __lib.unknownError),
        );
        _pointerToListener[ptr] = WeakReference(obj);
        _listenerToPointer[obj] = _navigine_sdk_flutter_LiveNotificationsListenerNativeWrapper(ptr);
        _navigine_sdk_flutter_LiveNotificationsListener_SetPorts(ptr, __lib.createPortWithCallback(_destructor), __lib.createExecutePort());
        return ptr;
    }

    static Pointer<Void> getNativePtr(LiveNotificationsListener? obj) {
        if (obj == null) return Pointer<Void>.fromAddress(0);
        final foundPointer = _listenerToPointer[obj];
        if (foundPointer == null) {
            return _newNativeObject(obj);
        }
        return foundPointer.ptr;
    }
}

// End of LiveNotificationsListener "private" section.
