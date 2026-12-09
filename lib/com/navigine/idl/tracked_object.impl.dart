part of 'tracked_object.dart';

// TrackedObject "private" section, not exported.

final class TrackedObjectNative extends Struct {
    @Int32()
    external int id;
    @Int32()
    external int appId;
    external NativeString title;
    external Pointer<Void> groupId;
    external Pointer<Void> iconUrl;
    external Pointer<Void> color;
    external Pointer<Void> size;
    external Pointer<Void> trackColor;
}

final TrackedObjectNative Function(int, int, NativeString, Pointer<Void>, Pointer<Void>, Pointer<Void>, Pointer<Void>, Pointer<Void>) _TrackedObjectNativeInit = __lib.catchArgumentError(() => __lib.nativeLibrary
  .lookup<NativeFunction<TrackedObjectNative Function(Int32, Int32, NativeString, Pointer<Void>, Pointer<Void>, Pointer<Void>, Pointer<Void>, Pointer<Void>)>>('navigine_sdk_flutter_TrackedObject_init')
  .asFunction<TrackedObjectNative Function(int, int, NativeString, Pointer<Void>, Pointer<Void>, Pointer<Void>, Pointer<Void>, Pointer<Void>)>(isLeaf: true));

extension TrackedObjectImpl on TrackedObject  {
    static TrackedObject fromNative(TrackedObjectNative native, {bool takeOwnership = true})  {
        return TrackedObject(
          native.id,
          native.appId,
          toPlatformString(native.title, takeOwnership: takeOwnership),
          toPlatformFromPointerInt32(native.groupId),
          toPlatformFromPointerString(native.iconUrl),
          (() { final _v = toPlatformFromPointerInt32(native.color); return _v == null ? null : Color(_v); })(),
          TrackedObjectSizeImpl.fromPointer(native.size),
          (() { final _v = toPlatformFromPointerInt32(native.trackColor); return _v == null ? null : Color(_v); })(),
        );
    }

    static TrackedObjectNative toNative(TrackedObject obj)  {
        return _TrackedObjectNativeInit(
          obj.id,
          obj.appId,
          toNativeString(obj.title),
          toNativePtrInt32(obj.groupId),
          toNativePtrString(obj.iconUrl),
          toNativePtrInt32(obj.color?.value),
          TrackedObjectSizeImpl.toPointer(obj.size),
          toNativePtrInt32(obj.trackColor?.value),
        );
    }

    static TrackedObject? fromPointer(Pointer<Void> ptr, {bool needFree = true, bool takeOwnership = true})  {
        if (ptr == nullptr) {
          return null;
        }
        final result = TrackedObjectImpl.fromNative(ptr.cast<TrackedObjectNative>().ref, takeOwnership: takeOwnership);
        if (needFree) {
          malloc.free(ptr);
        }
        return result;
    }

    static Pointer<Void> toPointer(TrackedObject? val)  {
        if (val == null) {
          return nullptr;
        }
        final result = malloc<TrackedObjectNative>();
        result.ref = toNative(val);
        return result.cast();
    }
}

// End of TrackedObject "private" section.
