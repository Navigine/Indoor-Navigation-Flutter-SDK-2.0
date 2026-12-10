part of 'tracked_condition_zone.dart';

// TrackedConditionZone "private" section, not exported.

final class TrackedConditionZoneNative extends Struct {
    external NativeString id;
    external NativeString name;
}

final TrackedConditionZoneNative Function(NativeString, NativeString) _TrackedConditionZoneNativeInit = __lib.catchArgumentError(() => __lib.nativeLibrary
  .lookup<NativeFunction<TrackedConditionZoneNative Function(NativeString, NativeString)>>('navigine_sdk_flutter_TrackedConditionZone_init')
  .asFunction<TrackedConditionZoneNative Function(NativeString, NativeString)>(isLeaf: true));

extension TrackedConditionZoneImpl on TrackedConditionZone  {
    static TrackedConditionZone fromNative(TrackedConditionZoneNative native, {bool takeOwnership = true})  {
        return TrackedConditionZone(
          toPlatformString(native.id, takeOwnership: takeOwnership),
          toPlatformString(native.name, takeOwnership: takeOwnership),
        );
    }

    static TrackedConditionZoneNative toNative(TrackedConditionZone obj)  {
        return _TrackedConditionZoneNativeInit(
          toNativeString(obj.id),
          toNativeString(obj.name),
        );
    }

    static TrackedConditionZone? fromPointer(Pointer<Void> ptr, {bool needFree = true, bool takeOwnership = true})  {
        if (ptr == nullptr) {
          return null;
        }
        final result = TrackedConditionZoneImpl.fromNative(ptr.cast<TrackedConditionZoneNative>().ref, takeOwnership: takeOwnership);
        if (needFree) {
          malloc.free(ptr);
        }
        return result;
    }

    static Pointer<Void> toPointer(TrackedConditionZone? val)  {
        if (val == null) {
          return nullptr;
        }
        final result = malloc<TrackedConditionZoneNative>();
        result.ref = toNative(val);
        return result.cast();
    }
}

// End of TrackedConditionZone "private" section.
