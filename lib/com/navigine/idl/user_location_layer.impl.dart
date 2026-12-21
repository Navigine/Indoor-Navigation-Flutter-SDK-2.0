part of 'user_location_layer.dart';

// UserLocationLayer "private" section, not exported.

final _navigine_sdk_flutter_UserLocationLayer_check = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
    Bool Function(Pointer<Void>),
    bool Function(Pointer<Void>)
  >('navigine_sdk_flutter_UserLocationLayer_check'));

final _navigine_sdk_flutter_UserLocationLayer_free = __lib.nativeLibrary.lookup<
    NativeFunction<Void Function(Pointer<Void>)>
  >('navigine_sdk_flutter_UserLocationLayer_free');



class UserLocationLayer$Impl implements UserLocationLayer, Finalizable {
    @protected
    final Pointer<Void> ptr;
    static final _finalizer = NativeFinalizer(_navigine_sdk_flutter_UserLocationLayer_free.cast());

    UserLocationLayer$Impl.fromExternalPtr(this.ptr);

    @internal
    UserLocationLayer$Impl.fromNativePtrImpl(this.ptr) {
      _finalizer.attach(this, ptr);
    }

    @internal
    factory UserLocationLayer$Impl.fromNativePtr(Pointer<Void> ptr) =>
        weak_interface_wrapper.createFromNative(ptr);


    @override
    bool isValid() => _navigine_sdk_flutter_UserLocationLayer_check(ptr);

    static Pointer<Void> getNativePtr(UserLocationLayer? obj) {
        if (obj == null) return Pointer<Void>.fromAddress(0);
        return (obj as UserLocationLayer$Impl).ptr;
    }

    static UserLocationLayer? fromOptionalPtr(Pointer<Void> ptr) {
        if (ptr.address == 0) return null;
        return UserLocationLayer$Impl.fromNativePtr(ptr);
    }

    @override
    void setVisible(bool visible) {
        final _setVisibleFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Void Function(Pointer<Void>, Uint8),
            void Function(Pointer<Void>, int)
          >('navigine_sdk_flutter_UserLocationLayer_setVisible__Visible'));
        _setVisibleFfi(this.ptr, (visible ? 1 : 0));
        exception.checkCallResult();
    }

    @override
    bool isVisible() {
        final _isVisibleFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Uint8 Function(Pointer<Void>, ),
            int Function(Pointer<Void>, )
          >('navigine_sdk_flutter_UserLocationLayer_isVisible'));
        final __resultHandle = _isVisibleFfi(this.ptr, );
        final _result = (__resultHandle != 0);
        exception.checkCallResult();
        return _result;
    }

    @override
    void setAnchor(math.Point<double> anchor) {
        final _setAnchorFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Void Function(Pointer<Void>, ScreenPointNative),
            void Function(Pointer<Void>, ScreenPointNative)
          >('navigine_sdk_flutter_UserLocationLayer_setAnchor__Anchor'));
        _setAnchorFfi(this.ptr, ScreenPointImpl.toNative(anchor));
        exception.checkCallResult();
    }

    @override
    void resetAnchor() {
        final _resetAnchorFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Void Function(Pointer<Void>, ),
            void Function(Pointer<Void>, )
          >('navigine_sdk_flutter_UserLocationLayer_resetAnchor'));
        _resetAnchorFfi(this.ptr, );
        exception.checkCallResult();
    }

    @override
    bool anchorEnabled() {
        final _anchorEnabledFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Uint8 Function(Pointer<Void>, ),
            int Function(Pointer<Void>, )
          >('navigine_sdk_flutter_UserLocationLayer_anchorEnabled'));
        final __resultHandle = _anchorEnabledFfi(this.ptr, );
        final _result = (__resultHandle != 0);
        exception.checkCallResult();
        return _result;
    }

    @override
    void setHeadingModeActive(bool active) {
        final _setHeadingModeActiveFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Void Function(Pointer<Void>, Uint8),
            void Function(Pointer<Void>, int)
          >('navigine_sdk_flutter_UserLocationLayer_setHeadingModeActive__Active'));
        _setHeadingModeActiveFfi(this.ptr, (active ? 1 : 0));
        exception.checkCallResult();
    }

    @override
    bool headingModeActive() {
        final _headingModeActiveFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Uint8 Function(Pointer<Void>, ),
            int Function(Pointer<Void>, )
          >('navigine_sdk_flutter_UserLocationLayer_headingModeActive'));
        final __resultHandle = _headingModeActiveFfi(this.ptr, );
        final _result = (__resultHandle != 0);
        exception.checkCallResult();
        return _result;
    }

    @override
    void setFollowMode(UserLocationFollowMode mode) {
        final _setFollowModeFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Void Function(Pointer<Void>, Uint32),
            void Function(Pointer<Void>, int)
          >('navigine_sdk_flutter_UserLocationLayer_setFollowMode__Mode'));
        _setFollowModeFfi(this.ptr, UserLocationFollowModeImpl.toInt(mode));
        exception.checkCallResult();
    }

    @override
    UserLocationFollowMode followMode() {
        final _followModeFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Uint32 Function(Pointer<Void>, ),
            int Function(Pointer<Void>, )
          >('navigine_sdk_flutter_UserLocationLayer_followMode'));
        final __resultHandle = _followModeFfi(this.ptr, );
        final _result = UserLocationFollowModeImpl.fromInt(__resultHandle);
        exception.checkCallResult();
        return _result;
    }

    @override
    void setArrowBitmap(ImageProvider? bitmap) {
        final _setArrowBitmapFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Void Function(Pointer<Void>, Pointer<Void>),
            void Function(Pointer<Void>, Pointer<Void>)
          >('navigine_sdk_flutter_UserLocationLayer_setArrowBitmap__Bitmap'));
        final _bitmapHandle = ImageProviderImpl.getNativePtr(bitmap);
        _setArrowBitmapFfi(this.ptr, _bitmapHandle);
        ImageProviderImpl.releaseNativePtr(_bitmapHandle);
        exception.checkCallResult();
    }

    @override
    void setAccuracyColor(Color color) {
        final _setAccuracyColorFfi = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
            Void Function(Pointer<Void>, Int32),
            void Function(Pointer<Void>, int)
          >('navigine_sdk_flutter_UserLocationLayer_setAccuracyColor__Color'));
        _setAccuracyColorFfi(this.ptr, color.value);
        exception.checkCallResult();
    }



}

// End of UserLocationLayer "private" section.
