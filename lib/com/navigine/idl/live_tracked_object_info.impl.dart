part of 'live_tracked_object_info.dart';

// LiveTrackedObjectInfo "private" section, not exported.

final class LiveTrackedObjectInfoNative extends Struct {
    external TrackedObjectNative object;
    external Pointer<Void> group;
    external Pointer<Void> device;
}

final LiveTrackedObjectInfoNative Function(TrackedObjectNative, Pointer<Void>, Pointer<Void>) _LiveTrackedObjectInfoNativeInit = __lib.catchArgumentError(() => __lib.nativeLibrary
  .lookup<NativeFunction<LiveTrackedObjectInfoNative Function(TrackedObjectNative, Pointer<Void>, Pointer<Void>)>>('navigine_sdk_flutter_LiveTrackedObjectInfo_init')
  .asFunction<LiveTrackedObjectInfoNative Function(TrackedObjectNative, Pointer<Void>, Pointer<Void>)>(isLeaf: true));

extension LiveTrackedObjectInfoImpl on LiveTrackedObjectInfo  {
    static LiveTrackedObjectInfo fromNative(LiveTrackedObjectInfoNative native, {bool takeOwnership = true})  {
        return LiveTrackedObjectInfo(
          TrackedObjectImpl.fromNative(native.object, takeOwnership: takeOwnership),
          TrackedGroupImpl.fromPointer(native.group),
          TrackedDeviceImpl.fromPointer(native.device),
        );
    }

    static LiveTrackedObjectInfoNative toNative(LiveTrackedObjectInfo obj)  {
        return _LiveTrackedObjectInfoNativeInit(
          TrackedObjectImpl.toNative(obj.object),
          TrackedGroupImpl.toPointer(obj.group),
          TrackedDeviceImpl.toPointer(obj.device),
        );
    }

    static LiveTrackedObjectInfo? fromPointer(Pointer<Void> ptr, {bool needFree = true, bool takeOwnership = true})  {
        if (ptr == nullptr) {
          return null;
        }
        final result = LiveTrackedObjectInfoImpl.fromNative(ptr.cast<LiveTrackedObjectInfoNative>().ref, takeOwnership: takeOwnership);
        if (needFree) {
          malloc.free(ptr);
        }
        return result;
    }

    static Pointer<Void> toPointer(LiveTrackedObjectInfo? val)  {
        if (val == null) {
          return nullptr;
        }
        final result = malloc<LiveTrackedObjectInfoNative>();
        result.ref = toNative(val);
        return result.cast();
    }
}

// End of LiveTrackedObjectInfo "private" section.
