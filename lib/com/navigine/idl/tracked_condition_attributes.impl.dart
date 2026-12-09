part of 'tracked_condition_attributes.dart';

// TrackedConditionAttributes "private" section, not exported.

final class TrackedConditionAttributesNative extends Struct {
    external NativeString time;
    external NativeString condition;
    @Int64()
    external int createdAt;
    @Int64()
    external int updatedAt;
    @Int64()
    external int deletedAt;
    external NativeString priority;
    external NativeString name;
}

final TrackedConditionAttributesNative Function(NativeString, NativeString, int, int, int, NativeString, NativeString) _TrackedConditionAttributesNativeInit = __lib.catchArgumentError(() => __lib.nativeLibrary
  .lookup<NativeFunction<TrackedConditionAttributesNative Function(NativeString, NativeString, Int64, Int64, Int64, NativeString, NativeString)>>('navigine_sdk_flutter_TrackedConditionAttributes_init')
  .asFunction<TrackedConditionAttributesNative Function(NativeString, NativeString, int, int, int, NativeString, NativeString)>(isLeaf: true));

extension TrackedConditionAttributesImpl on TrackedConditionAttributes  {
    static TrackedConditionAttributes fromNative(TrackedConditionAttributesNative native, {bool takeOwnership = true})  {
        return TrackedConditionAttributes(
          toPlatformString(native.time, takeOwnership: takeOwnership),
          toPlatformString(native.condition, takeOwnership: takeOwnership),
          native.createdAt,
          native.updatedAt,
          native.deletedAt,
          toPlatformString(native.priority, takeOwnership: takeOwnership),
          toPlatformString(native.name, takeOwnership: takeOwnership),
        );
    }

    static TrackedConditionAttributesNative toNative(TrackedConditionAttributes obj)  {
        return _TrackedConditionAttributesNativeInit(
          toNativeString(obj.time),
          toNativeString(obj.condition),
          obj.createdAt,
          obj.updatedAt,
          obj.deletedAt,
          toNativeString(obj.priority),
          toNativeString(obj.name),
        );
    }

    static TrackedConditionAttributes? fromPointer(Pointer<Void> ptr, {bool needFree = true, bool takeOwnership = true})  {
        if (ptr == nullptr) {
          return null;
        }
        final result = TrackedConditionAttributesImpl.fromNative(ptr.cast<TrackedConditionAttributesNative>().ref, takeOwnership: takeOwnership);
        if (needFree) {
          malloc.free(ptr);
        }
        return result;
    }

    static Pointer<Void> toPointer(TrackedConditionAttributes? val)  {
        if (val == null) {
          return nullptr;
        }
        final result = malloc<TrackedConditionAttributesNative>();
        result.ref = toNative(val);
        return result.cast();
    }
}

// End of TrackedConditionAttributes "private" section.
