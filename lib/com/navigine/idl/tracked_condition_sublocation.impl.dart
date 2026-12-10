part of 'tracked_condition_sublocation.dart';

// TrackedConditionSublocation "private" section, not exported.

final class TrackedConditionSublocationNative extends Struct {
    @Int32()
    external int id;
    external NativeString name;
}

final TrackedConditionSublocationNative Function(int, NativeString) _TrackedConditionSublocationNativeInit = __lib.catchArgumentError(() => __lib.nativeLibrary
  .lookup<NativeFunction<TrackedConditionSublocationNative Function(Int32, NativeString)>>('navigine_sdk_flutter_TrackedConditionSublocation_init')
  .asFunction<TrackedConditionSublocationNative Function(int, NativeString)>(isLeaf: true));

extension TrackedConditionSublocationImpl on TrackedConditionSublocation  {
    static TrackedConditionSublocation fromNative(TrackedConditionSublocationNative native, {bool takeOwnership = true})  {
        return TrackedConditionSublocation(
          native.id,
          toPlatformString(native.name, takeOwnership: takeOwnership),
        );
    }

    static TrackedConditionSublocationNative toNative(TrackedConditionSublocation obj)  {
        return _TrackedConditionSublocationNativeInit(
          obj.id,
          toNativeString(obj.name),
        );
    }

    static TrackedConditionSublocation? fromPointer(Pointer<Void> ptr, {bool needFree = true, bool takeOwnership = true})  {
        if (ptr == nullptr) {
          return null;
        }
        final result = TrackedConditionSublocationImpl.fromNative(ptr.cast<TrackedConditionSublocationNative>().ref, takeOwnership: takeOwnership);
        if (needFree) {
          malloc.free(ptr);
        }
        return result;
    }

    static Pointer<Void> toPointer(TrackedConditionSublocation? val)  {
        if (val == null) {
          return nullptr;
        }
        final result = malloc<TrackedConditionSublocationNative>();
        result.ref = toNative(val);
        return result.cast();
    }
}

// End of TrackedConditionSublocation "private" section.
