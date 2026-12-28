part of 'navigine_auth_manager.dart';

// NavigineAuthManager "private" section, not exported.

final _navigine_sdk_flutter_NavigineAuthManager_free = __lib.nativeLibrary.lookup<
    NativeFunction<Void Function(Pointer<Void>)>
  >('navigine_sdk_flutter_NavigineAuthManager_free');



class NavigineAuthManager$Impl implements NavigineAuthManager, Finalizable {
    @protected
    final Pointer<Void> ptr;
    static final _finalizer = NativeFinalizer(_navigine_sdk_flutter_NavigineAuthManager_free.cast());

    NavigineAuthManager$Impl.fromExternalPtr(this.ptr);

    @internal
    NavigineAuthManager$Impl.fromNativePtrImpl(this.ptr) {
      _finalizer.attach(this, ptr);
    }

    @internal
    factory NavigineAuthManager$Impl.fromNativePtr(Pointer<Void> ptr) =>
        NavigineAuthManager$Impl.fromNativePtrImpl(ptr);


    static Pointer<Void> getNativePtr(NavigineAuthManager? obj) {
        if (obj == null) return Pointer<Void>.fromAddress(0);
        return (obj as NavigineAuthManager$Impl).ptr;
    }

    static NavigineAuthManager? fromOptionalPtr(Pointer<Void> ptr) {
        if (ptr.address == 0) return null;
        return NavigineAuthManager$Impl.fromNativePtr(ptr);
    }

    @override
    void addAuthListener(NavigineAuthListener listener) {
        final _addAuthListenerFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Void Function(Pointer<Void>, Pointer<Void>),
            void Function(Pointer<Void>, Pointer<Void>)
          >('navigine_sdk_flutter_NavigineAuthManager_addAuthListener__Listener'));
        _addAuthListenerFfi(this.ptr, NavigineAuthListenerImpl.getNativePtr(listener));
        exception.checkCallResult();
    }

    @override
    void removeAuthListener(NavigineAuthListener listener) {
        final _removeAuthListenerFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Void Function(Pointer<Void>, Pointer<Void>),
            void Function(Pointer<Void>, Pointer<Void>)
          >('navigine_sdk_flutter_NavigineAuthManager_removeAuthListener__Listener'));
        _removeAuthListenerFfi(this.ptr, NavigineAuthListenerImpl.getNativePtr(listener));
        exception.checkCallResult();
    }

    @override
    void loginWithPassword(String email, String password) {
        final _loginWithPasswordFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Void Function(Pointer<Void>, NativeString, NativeString),
            void Function(Pointer<Void>, NativeString, NativeString)
          >('navigine_sdk_flutter_NavigineAuthManager_loginWithPassword__Email_Password'));
        _loginWithPasswordFfi(this.ptr, toNativeString(email), toNativeString(password));
        exception.checkCallResult();
    }

    @override
    void loginWithOAuth(OauthProvider provider, String idToken) {
        final _loginWithOAuthFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Void Function(Pointer<Void>, Uint32, NativeString),
            void Function(Pointer<Void>, int, NativeString)
          >('navigine_sdk_flutter_NavigineAuthManager_loginWithOAuth__Provider_IdToken'));
        _loginWithOAuthFfi(this.ptr, OauthProviderImpl.toInt(provider), toNativeString(idToken));
        exception.checkCallResult();
    }

    @override
    void loginWithRefreshToken(String refreshToken) {
        final _loginWithRefreshTokenFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Void Function(Pointer<Void>, NativeString),
            void Function(Pointer<Void>, NativeString)
          >('navigine_sdk_flutter_NavigineAuthManager_loginWithRefreshToken__RefreshToken'));
        _loginWithRefreshTokenFfi(this.ptr, toNativeString(refreshToken));
        exception.checkCallResult();
    }

    @override
    void logout() {
        final _logoutFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Void Function(Pointer<Void>, ),
            void Function(Pointer<Void>, )
          >('navigine_sdk_flutter_NavigineAuthManager_logout'));
        _logoutFfi(this.ptr, );
        exception.checkCallResult();
    }

    @override
    NavigineUser? getUser() {
        final _getUserFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Pointer<Void> Function(Pointer<Void>, ),
            Pointer<Void> Function(Pointer<Void>, )
          >('navigine_sdk_flutter_NavigineAuthManager_getUser'));
        final __resultHandle = _getUserFfi(this.ptr, );
        final _result = NavigineUserImpl.fromPointer(__resultHandle);
        exception.checkCallResult();
        return _result;
    }



}

// End of NavigineAuthManager "private" section.
