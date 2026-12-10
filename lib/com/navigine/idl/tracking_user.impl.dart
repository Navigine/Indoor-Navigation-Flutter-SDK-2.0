part of 'tracking_user.dart';

// TrackingUser "private" section, not exported.

final class TrackingUserNative extends Struct {
    @Int32()
    external int id;
    external NativeString email;
    external NativeString userHash;
    external NativeString name;
    external NativeString company;
    external NativeString role;
    @Bool()
    external bool active;
    external NativeString licenseType;
    external Pointer<Void> licenseExpiresAt;
    external NativeString language;
}

final TrackingUserNative Function(int, NativeString, NativeString, NativeString, NativeString, NativeString, int, NativeString, Pointer<Void>, NativeString) _TrackingUserNativeInit = __lib.catchArgumentError(() => __lib.nativeLibrary
  .lookup<NativeFunction<TrackingUserNative Function(Int32, NativeString, NativeString, NativeString, NativeString, NativeString, Uint8, NativeString, Pointer<Void>, NativeString)>>('navigine_sdk_flutter_TrackingUser_init')
  .asFunction<TrackingUserNative Function(int, NativeString, NativeString, NativeString, NativeString, NativeString, int, NativeString, Pointer<Void>, NativeString)>(isLeaf: true));

extension TrackingUserImpl on TrackingUser  {
    static TrackingUser fromNative(TrackingUserNative native, {bool takeOwnership = true})  {
        return TrackingUser(
          native.id,
          toPlatformString(native.email, takeOwnership: takeOwnership),
          toPlatformString(native.userHash, takeOwnership: takeOwnership),
          toPlatformString(native.name, takeOwnership: takeOwnership),
          toPlatformString(native.company, takeOwnership: takeOwnership),
          toPlatformString(native.role, takeOwnership: takeOwnership),
          native.active,
          toPlatformString(native.licenseType, takeOwnership: takeOwnership),
          toPlatformFromPointerInt64(native.licenseExpiresAt),
          toPlatformString(native.language, takeOwnership: takeOwnership),
        );
    }

    static TrackingUserNative toNative(TrackingUser obj)  {
        return _TrackingUserNativeInit(
          obj.id,
          toNativeString(obj.email),
          toNativeString(obj.userHash),
          toNativeString(obj.name),
          toNativeString(obj.company),
          toNativeString(obj.role),
          (obj.active ? 1 : 0),
          toNativeString(obj.licenseType),
          toNativePtrInt64(obj.licenseExpiresAt),
          toNativeString(obj.language),
        );
    }

    static TrackingUser? fromPointer(Pointer<Void> ptr, {bool needFree = true, bool takeOwnership = true})  {
        if (ptr == nullptr) {
          return null;
        }
        final result = TrackingUserImpl.fromNative(ptr.cast<TrackingUserNative>().ref, takeOwnership: takeOwnership);
        if (needFree) {
          malloc.free(ptr);
        }
        return result;
    }

    static Pointer<Void> toPointer(TrackingUser? val)  {
        if (val == null) {
          return nullptr;
        }
        final result = malloc<TrackingUserNative>();
        result.ref = toNative(val);
        return result.cast();
    }
}

// End of TrackingUser "private" section.
