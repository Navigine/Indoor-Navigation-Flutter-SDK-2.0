part of 'auth_manager.dart';

// AuthManager "private" section, not exported.

final _navigine_sdk_flutter_AuthManager_free = __lib.nativeLibrary.lookup<
    NativeFunction<Void Function(Pointer<Void>)>
  >('navigine_sdk_flutter_AuthManager_free');


class AuthManager$Impl implements AuthManager, Finalizable {
    @protected
    final Pointer<Void> ptr;
    static final _finalizer = NativeFinalizer(_navigine_sdk_flutter_AuthManager_free.cast());

    AuthManager$Impl.fromExternalPtr(this.ptr);

    @internal
    AuthManager$Impl.fromNativePtrImpl(this.ptr) {
      _finalizer.attach(this, ptr);
    }

    @internal
    factory AuthManager$Impl.fromNativePtr(Pointer<Void> ptr) =>
        AuthManager$Impl.fromNativePtrImpl(ptr);


    static Pointer<Void> getNativePtr(AuthManager? obj) {
        if (obj == null) return Pointer<Void>.fromAddress(0);
        return (obj as AuthManager$Impl).ptr;
    }

    static AuthManager? fromOptionalPtr(Pointer<Void> ptr) {
        if (ptr.address == 0) return null;
        return AuthManager$Impl.fromNativePtr(ptr);
    }

    @override
    void addAuthListener(TrackingAuthListener listener) {
        final _addAuthListenerFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Void Function(Pointer<Void>, Pointer<Void>),
            void Function(Pointer<Void>, Pointer<Void>)
          >('navigine_sdk_flutter_AuthManager_addAuthListener__Listener'));
        _addAuthListenerFfi(this.ptr, TrackingAuthListenerImpl.getNativePtr(listener));
        exception.checkCallResult();
    }

    @override
    void removeAuthListener(TrackingAuthListener listener) {
        final _removeAuthListenerFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Void Function(Pointer<Void>, Pointer<Void>),
            void Function(Pointer<Void>, Pointer<Void>)
          >('navigine_sdk_flutter_AuthManager_removeAuthListener__Listener'));
        _removeAuthListenerFfi(this.ptr, TrackingAuthListenerImpl.getNativePtr(listener));
        exception.checkCallResult();
    }

    @override
    void loginWithPassword(String email, String password) {
        final _loginWithPasswordFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Void Function(Pointer<Void>, NativeString, NativeString),
            void Function(Pointer<Void>, NativeString, NativeString)
          >('navigine_sdk_flutter_AuthManager_loginWithPassword__Email_Password'));
        _loginWithPasswordFfi(this.ptr, toNativeString(email), toNativeString(password));
        exception.checkCallResult();
    }

    @override
    void loginWithRefreshToken(String refreshToken) {
        final _loginWithRefreshTokenFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Void Function(Pointer<Void>, NativeString),
            void Function(Pointer<Void>, NativeString)
          >('navigine_sdk_flutter_AuthManager_loginWithRefreshToken__RefreshToken'));
        _loginWithRefreshTokenFfi(this.ptr, toNativeString(refreshToken));
        exception.checkCallResult();
    }

    @override
    TrackingUser? getUser() {
        final _getUserFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Pointer<Void> Function(Pointer<Void>, ),
            Pointer<Void> Function(Pointer<Void>, )
          >('navigine_sdk_flutter_AuthManager_getUser'));
        final __resultHandle = _getUserFfi(this.ptr, );
        final _result = TrackingUserImpl.fromPointer(__resultHandle);
        exception.checkCallResult();
        return _result;
    }




}

// End of AuthManager "private" section.
