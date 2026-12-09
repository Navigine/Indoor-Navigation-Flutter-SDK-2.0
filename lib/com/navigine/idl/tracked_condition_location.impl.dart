part of 'tracked_condition_location.dart';

// TrackedConditionLocation "private" section, not exported.

final class TrackedConditionLocationNative extends Struct {
    @Int32()
    external int id;
    external NativeString title;
    external NativeString desc;
    @Int32()
    external int sort;
    @Int32()
    external int state;
    @Int32()
    external int updateState;
}

final TrackedConditionLocationNative Function(int, NativeString, NativeString, int, int, int) _TrackedConditionLocationNativeInit = __lib.catchArgumentError(() => __lib.nativeLibrary
  .lookup<NativeFunction<TrackedConditionLocationNative Function(Int32, NativeString, NativeString, Int32, Int32, Int32)>>('navigine_sdk_flutter_TrackedConditionLocation_init')
  .asFunction<TrackedConditionLocationNative Function(int, NativeString, NativeString, int, int, int)>(isLeaf: true));

extension TrackedConditionLocationImpl on TrackedConditionLocation  {
    static TrackedConditionLocation fromNative(TrackedConditionLocationNative native, {bool takeOwnership = true})  {
        return TrackedConditionLocation(
          native.id,
          toPlatformString(native.title, takeOwnership: takeOwnership),
          toPlatformString(native.desc, takeOwnership: takeOwnership),
          native.sort,
          native.state,
          native.updateState,
        );
    }

    static TrackedConditionLocationNative toNative(TrackedConditionLocation obj)  {
        return _TrackedConditionLocationNativeInit(
          obj.id,
          toNativeString(obj.title),
          toNativeString(obj.desc),
          obj.sort,
          obj.state,
          obj.updateState,
        );
    }

    static TrackedConditionLocation? fromPointer(Pointer<Void> ptr, {bool needFree = true, bool takeOwnership = true})  {
        if (ptr == nullptr) {
          return null;
        }
        final result = TrackedConditionLocationImpl.fromNative(ptr.cast<TrackedConditionLocationNative>().ref, takeOwnership: takeOwnership);
        if (needFree) {
          malloc.free(ptr);
        }
        return result;
    }

    static Pointer<Void> toPointer(TrackedConditionLocation? val)  {
        if (val == null) {
          return nullptr;
        }
        final result = malloc<TrackedConditionLocationNative>();
        result.ref = toNative(val);
        return result.cast();
    }
}

// End of TrackedConditionLocation "private" section.
