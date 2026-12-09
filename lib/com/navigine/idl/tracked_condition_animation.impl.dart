part of 'tracked_condition_animation.dart';

// TrackedConditionAnimation "private" section, not exported.

final class TrackedConditionAnimationNative extends Struct {
    @Int32()
    external int id;
    @Bool()
    external bool active;
    @Int32()
    external int duration;
    external NativeString timeUnit;
}

final TrackedConditionAnimationNative Function(int, int, int, NativeString) _TrackedConditionAnimationNativeInit = __lib.catchArgumentError(() => __lib.nativeLibrary
  .lookup<NativeFunction<TrackedConditionAnimationNative Function(Int32, Uint8, Int32, NativeString)>>('navigine_sdk_flutter_TrackedConditionAnimation_init')
  .asFunction<TrackedConditionAnimationNative Function(int, int, int, NativeString)>(isLeaf: true));

extension TrackedConditionAnimationImpl on TrackedConditionAnimation  {
    static TrackedConditionAnimation fromNative(TrackedConditionAnimationNative native, {bool takeOwnership = true})  {
        return TrackedConditionAnimation(
          native.id,
          native.active,
          native.duration,
          toPlatformString(native.timeUnit, takeOwnership: takeOwnership),
        );
    }

    static TrackedConditionAnimationNative toNative(TrackedConditionAnimation obj)  {
        return _TrackedConditionAnimationNativeInit(
          obj.id,
          (obj.active ? 1 : 0),
          obj.duration,
          toNativeString(obj.timeUnit),
        );
    }

    static TrackedConditionAnimation? fromPointer(Pointer<Void> ptr, {bool needFree = true, bool takeOwnership = true})  {
        if (ptr == nullptr) {
          return null;
        }
        final result = TrackedConditionAnimationImpl.fromNative(ptr.cast<TrackedConditionAnimationNative>().ref, takeOwnership: takeOwnership);
        if (needFree) {
          malloc.free(ptr);
        }
        return result;
    }

    static Pointer<Void> toPointer(TrackedConditionAnimation? val)  {
        if (val == null) {
          return nullptr;
        }
        final result = malloc<TrackedConditionAnimationNative>();
        result.ref = toNative(val);
        return result.cast();
    }
}

// End of TrackedConditionAnimation "private" section.
