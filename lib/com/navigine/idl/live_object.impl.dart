part of 'live_object.dart';

// LiveObject "private" section, not exported.

final class LiveObjectNative extends Struct {
    @Int32()
    external int id;
    @Int32()
    external int appId;
    @Int32()
    external int sublocationId;
    @Double()
    external double x;
    @Double()
    external double y;
    @Int64()
    external int lastActiveTime;
    external Pointer<Void> zoneGuids;
}

final LiveObjectNative Function(int, int, int, double, double, int, Pointer<Void>) _LiveObjectNativeInit = __lib.catchArgumentError(() => __lib.nativeLibrary
  .lookup<NativeFunction<LiveObjectNative Function(Int32, Int32, Int32, Double, Double, Int64, Pointer<Void>)>>('navigine_sdk_flutter_LiveObject_init')
  .asFunction<LiveObjectNative Function(int, int, int, double, double, int, Pointer<Void>)>(isLeaf: true));

extension LiveObjectImpl on LiveObject  {
    static LiveObject fromNative(LiveObjectNative native, {bool takeOwnership = true})  {
        return LiveObject(
          native.id,
          native.appId,
          native.sublocationId,
          native.x,
          native.y,
          native.lastActiveTime,
          ListIntImpl.fromOptionalPtr(native.zoneGuids),
        );
    }

    static LiveObjectNative toNative(LiveObject obj)  {
        return _LiveObjectNativeInit(
          obj.id,
          obj.appId,
          obj.sublocationId,
          obj.x,
          obj.y,
          obj.lastActiveTime,
          ListIntImpl.getNativePtr(obj.zoneGuids),
        );
    }

    static LiveObject? fromPointer(Pointer<Void> ptr, {bool needFree = true, bool takeOwnership = true})  {
        if (ptr == nullptr) {
          return null;
        }
        final result = LiveObjectImpl.fromNative(ptr.cast<LiveObjectNative>().ref, takeOwnership: takeOwnership);
        if (needFree) {
          malloc.free(ptr);
        }
        return result;
    }

    static Pointer<Void> toPointer(LiveObject? val)  {
        if (val == null) {
          return nullptr;
        }
        final result = malloc<LiveObjectNative>();
        result.ref = toNative(val);
        return result.cast();
    }
}

// End of LiveObject "private" section.
