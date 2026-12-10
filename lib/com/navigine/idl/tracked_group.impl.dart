part of 'tracked_group.dart';

// TrackedGroup "private" section, not exported.

final class TrackedGroupNative extends Struct {
    @Int32()
    external int id;
    @Int32()
    external int appId;
    external NativeString title;
}

final TrackedGroupNative Function(int, int, NativeString) _TrackedGroupNativeInit = __lib.catchArgumentError(() => __lib.nativeLibrary
  .lookup<NativeFunction<TrackedGroupNative Function(Int32, Int32, NativeString)>>('navigine_sdk_flutter_TrackedGroup_init')
  .asFunction<TrackedGroupNative Function(int, int, NativeString)>(isLeaf: true));

extension TrackedGroupImpl on TrackedGroup  {
    static TrackedGroup fromNative(TrackedGroupNative native, {bool takeOwnership = true})  {
        return TrackedGroup(
          native.id,
          native.appId,
          toPlatformString(native.title, takeOwnership: takeOwnership),
        );
    }

    static TrackedGroupNative toNative(TrackedGroup obj)  {
        return _TrackedGroupNativeInit(
          obj.id,
          obj.appId,
          toNativeString(obj.title),
        );
    }

    static TrackedGroup? fromPointer(Pointer<Void> ptr, {bool needFree = true, bool takeOwnership = true})  {
        if (ptr == nullptr) {
          return null;
        }
        final result = TrackedGroupImpl.fromNative(ptr.cast<TrackedGroupNative>().ref, takeOwnership: takeOwnership);
        if (needFree) {
          malloc.free(ptr);
        }
        return result;
    }

    static Pointer<Void> toPointer(TrackedGroup? val)  {
        if (val == null) {
          return nullptr;
        }
        final result = malloc<TrackedGroupNative>();
        result.ref = toNative(val);
        return result.cast();
    }
}

// End of TrackedGroup "private" section.
