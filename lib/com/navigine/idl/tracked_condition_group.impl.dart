part of 'tracked_condition_group.dart';

// TrackedConditionGroup "private" section, not exported.

final class TrackedConditionGroupNative extends Struct {
    @Int32()
    external int id;
    external NativeString name;
}

final TrackedConditionGroupNative Function(int, NativeString) _TrackedConditionGroupNativeInit = __lib.catchArgumentError(() => __lib.nativeLibrary
  .lookup<NativeFunction<TrackedConditionGroupNative Function(Int32, NativeString)>>('navigine_sdk_flutter_TrackedConditionGroup_init')
  .asFunction<TrackedConditionGroupNative Function(int, NativeString)>(isLeaf: true));

extension TrackedConditionGroupImpl on TrackedConditionGroup  {
    static TrackedConditionGroup fromNative(TrackedConditionGroupNative native, {bool takeOwnership = true})  {
        return TrackedConditionGroup(
          native.id,
          toPlatformString(native.name, takeOwnership: takeOwnership),
        );
    }

    static TrackedConditionGroupNative toNative(TrackedConditionGroup obj)  {
        return _TrackedConditionGroupNativeInit(
          obj.id,
          toNativeString(obj.name),
        );
    }

    static TrackedConditionGroup? fromPointer(Pointer<Void> ptr, {bool needFree = true, bool takeOwnership = true})  {
        if (ptr == nullptr) {
          return null;
        }
        final result = TrackedConditionGroupImpl.fromNative(ptr.cast<TrackedConditionGroupNative>().ref, takeOwnership: takeOwnership);
        if (needFree) {
          malloc.free(ptr);
        }
        return result;
    }

    static Pointer<Void> toPointer(TrackedConditionGroup? val)  {
        if (val == null) {
          return nullptr;
        }
        final result = malloc<TrackedConditionGroupNative>();
        result.ref = toNative(val);
        return result.cast();
    }
}

// End of TrackedConditionGroup "private" section.
