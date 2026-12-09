part of 'tracked_condition_relationships.dart';

// TrackedConditionRelationships "private" section, not exported.

final class TrackedConditionRelationshipsNative extends Struct {
    external Pointer<Void> location;
    external Pointer<Void> sublocation;
    external Pointer<Void> zone;
    external Pointer<Void> trackedGroups;
    external Pointer<Void> animation;
    external NativeString soundFile;
}

final TrackedConditionRelationshipsNative Function(Pointer<Void>, Pointer<Void>, Pointer<Void>, Pointer<Void>, Pointer<Void>, NativeString) _TrackedConditionRelationshipsNativeInit = __lib.catchArgumentError(() => __lib.nativeLibrary
  .lookup<NativeFunction<TrackedConditionRelationshipsNative Function(Pointer<Void>, Pointer<Void>, Pointer<Void>, Pointer<Void>, Pointer<Void>, NativeString)>>('navigine_sdk_flutter_TrackedConditionRelationships_init')
  .asFunction<TrackedConditionRelationshipsNative Function(Pointer<Void>, Pointer<Void>, Pointer<Void>, Pointer<Void>, Pointer<Void>, NativeString)>(isLeaf: true));

extension TrackedConditionRelationshipsImpl on TrackedConditionRelationships  {
    static TrackedConditionRelationships fromNative(TrackedConditionRelationshipsNative native, {bool takeOwnership = true})  {
        return TrackedConditionRelationships(
          TrackedConditionLocationImpl.fromPointer(native.location),
          TrackedConditionSublocationImpl.fromPointer(native.sublocation),
          TrackedConditionZoneImpl.fromPointer(native.zone),
          ListTrackedConditionGroupImpl.fromNativePtr(native.trackedGroups),
          TrackedConditionAnimationImpl.fromPointer(native.animation),
          toPlatformString(native.soundFile, takeOwnership: takeOwnership),
        );
    }

    static TrackedConditionRelationshipsNative toNative(TrackedConditionRelationships obj)  {
        return _TrackedConditionRelationshipsNativeInit(
          TrackedConditionLocationImpl.toPointer(obj.location),
          TrackedConditionSublocationImpl.toPointer(obj.sublocation),
          TrackedConditionZoneImpl.toPointer(obj.zone),
          ListTrackedConditionGroupImpl.getNativePtr(obj.trackedGroups),
          TrackedConditionAnimationImpl.toPointer(obj.animation),
          toNativeString(obj.soundFile),
        );
    }

    static TrackedConditionRelationships? fromPointer(Pointer<Void> ptr, {bool needFree = true, bool takeOwnership = true})  {
        if (ptr == nullptr) {
          return null;
        }
        final result = TrackedConditionRelationshipsImpl.fromNative(ptr.cast<TrackedConditionRelationshipsNative>().ref, takeOwnership: takeOwnership);
        if (needFree) {
          malloc.free(ptr);
        }
        return result;
    }

    static Pointer<Void> toPointer(TrackedConditionRelationships? val)  {
        if (val == null) {
          return nullptr;
        }
        final result = malloc<TrackedConditionRelationshipsNative>();
        result.ref = toNative(val);
        return result.cast();
    }
}

// End of TrackedConditionRelationships "private" section.
