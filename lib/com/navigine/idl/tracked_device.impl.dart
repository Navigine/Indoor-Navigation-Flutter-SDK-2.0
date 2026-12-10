part of 'tracked_device.dart';

// TrackedDevice "private" section, not exported.

final class TrackedDeviceNative extends Struct {
    @Int32()
    external int id;
    @Int32()
    external int appId;
    @Int32()
    external int objectId;
    external NativeString title;
    external NativeString macAddress;
    external Pointer<Void> properties;
}

final TrackedDeviceNative Function(int, int, int, NativeString, NativeString, Pointer<Void>) _TrackedDeviceNativeInit = __lib.catchArgumentError(() => __lib.nativeLibrary
  .lookup<NativeFunction<TrackedDeviceNative Function(Int32, Int32, Int32, NativeString, NativeString, Pointer<Void>)>>('navigine_sdk_flutter_TrackedDevice_init')
  .asFunction<TrackedDeviceNative Function(int, int, int, NativeString, NativeString, Pointer<Void>)>(isLeaf: true));

extension TrackedDeviceImpl on TrackedDevice  {
    static TrackedDevice fromNative(TrackedDeviceNative native, {bool takeOwnership = true})  {
        return TrackedDevice(
          native.id,
          native.appId,
          native.objectId,
          toPlatformString(native.title, takeOwnership: takeOwnership),
          toPlatformString(native.macAddress, takeOwnership: takeOwnership),
          MapString_StringImpl.fromNativePtr(native.properties),
        );
    }

    static TrackedDeviceNative toNative(TrackedDevice obj)  {
        return _TrackedDeviceNativeInit(
          obj.id,
          obj.appId,
          obj.objectId,
          toNativeString(obj.title),
          toNativeString(obj.macAddress),
          MapString_StringImpl.getNativePtr(obj.properties),
        );
    }

    static TrackedDevice? fromPointer(Pointer<Void> ptr, {bool needFree = true, bool takeOwnership = true})  {
        if (ptr == nullptr) {
          return null;
        }
        final result = TrackedDeviceImpl.fromNative(ptr.cast<TrackedDeviceNative>().ref, takeOwnership: takeOwnership);
        if (needFree) {
          malloc.free(ptr);
        }
        return result;
    }

    static Pointer<Void> toPointer(TrackedDevice? val)  {
        if (val == null) {
          return nullptr;
        }
        final result = malloc<TrackedDeviceNative>();
        result.ref = toNative(val);
        return result.cast();
    }
}

// End of TrackedDevice "private" section.
