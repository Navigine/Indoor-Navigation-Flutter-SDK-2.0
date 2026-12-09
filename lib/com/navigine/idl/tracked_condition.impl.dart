part of 'tracked_condition.dart';

// TrackedCondition "private" section, not exported.

final class TrackedConditionNative extends Struct {
    external NativeString type;
    @Int32()
    external int id;
    @Int32()
    external int appId;
    external TrackedConditionAttributesNative attributes;
    external TrackedConditionRelationshipsNative relationships;
}

final TrackedConditionNative Function(NativeString, int, int, TrackedConditionAttributesNative, TrackedConditionRelationshipsNative) _TrackedConditionNativeInit = __lib.catchArgumentError(() => __lib.nativeLibrary
  .lookup<NativeFunction<TrackedConditionNative Function(NativeString, Int32, Int32, TrackedConditionAttributesNative, TrackedConditionRelationshipsNative)>>('navigine_sdk_flutter_TrackedCondition_init')
  .asFunction<TrackedConditionNative Function(NativeString, int, int, TrackedConditionAttributesNative, TrackedConditionRelationshipsNative)>(isLeaf: true));

extension TrackedConditionImpl on TrackedCondition  {
    static TrackedCondition fromNative(TrackedConditionNative native, {bool takeOwnership = true})  {
        return TrackedCondition(
          toPlatformString(native.type, takeOwnership: takeOwnership),
          native.id,
          native.appId,
          TrackedConditionAttributesImpl.fromNative(native.attributes, takeOwnership: takeOwnership),
          TrackedConditionRelationshipsImpl.fromNative(native.relationships, takeOwnership: takeOwnership),
        );
    }

    static TrackedConditionNative toNative(TrackedCondition obj)  {
        return _TrackedConditionNativeInit(
          toNativeString(obj.type),
          obj.id,
          obj.appId,
          TrackedConditionAttributesImpl.toNative(obj.attributes),
          TrackedConditionRelationshipsImpl.toNative(obj.relationships),
        );
    }

    static TrackedCondition? fromPointer(Pointer<Void> ptr, {bool needFree = true, bool takeOwnership = true})  {
        if (ptr == nullptr) {
          return null;
        }
        final result = TrackedConditionImpl.fromNative(ptr.cast<TrackedConditionNative>().ref, takeOwnership: takeOwnership);
        if (needFree) {
          malloc.free(ptr);
        }
        return result;
    }

    static Pointer<Void> toPointer(TrackedCondition? val)  {
        if (val == null) {
          return nullptr;
        }
        final result = malloc<TrackedConditionNative>();
        result.ref = toNative(val);
        return result.cast();
    }
}

// End of TrackedCondition "private" section.
