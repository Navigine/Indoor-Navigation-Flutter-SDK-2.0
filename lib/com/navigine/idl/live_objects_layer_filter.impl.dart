part of 'live_objects_layer_filter.dart';

// LiveObjectsLayerFilter "private" section, not exported.

final class LiveObjectsLayerFilterNative extends Struct {
    external Pointer<Void> zoneIds;
    external Pointer<Void> groupIds;
    external Pointer<Void> objectIds;
}

final LiveObjectsLayerFilterNative Function(Pointer<Void>, Pointer<Void>, Pointer<Void>) _LiveObjectsLayerFilterNativeInit = __lib.catchArgumentError(() => __lib.nativeLibrary
  .lookup<NativeFunction<LiveObjectsLayerFilterNative Function(Pointer<Void>, Pointer<Void>, Pointer<Void>)>>('navigine_sdk_flutter_LiveObjectsLayerFilter_init')
  .asFunction<LiveObjectsLayerFilterNative Function(Pointer<Void>, Pointer<Void>, Pointer<Void>)>(isLeaf: true));

extension LiveObjectsLayerFilterImpl on LiveObjectsLayerFilter  {
    static LiveObjectsLayerFilter fromNative(LiveObjectsLayerFilterNative native, {bool takeOwnership = true})  {
        return LiveObjectsLayerFilter(
          ListIntImpl.fromOptionalPtr(native.zoneIds),
          ListIntImpl.fromOptionalPtr(native.groupIds),
          ListIntImpl.fromOptionalPtr(native.objectIds),
        );
    }

    static LiveObjectsLayerFilterNative toNative(LiveObjectsLayerFilter obj)  {
        return _LiveObjectsLayerFilterNativeInit(
          ListIntImpl.getNativePtr(obj.zoneIds),
          ListIntImpl.getNativePtr(obj.groupIds),
          ListIntImpl.getNativePtr(obj.objectIds),
        );
    }

    static LiveObjectsLayerFilter? fromPointer(Pointer<Void> ptr, {bool needFree = true, bool takeOwnership = true})  {
        if (ptr == nullptr) {
          return null;
        }
        final result = LiveObjectsLayerFilterImpl.fromNative(ptr.cast<LiveObjectsLayerFilterNative>().ref, takeOwnership: takeOwnership);
        if (needFree) {
          malloc.free(ptr);
        }
        return result;
    }

    static Pointer<Void> toPointer(LiveObjectsLayerFilter? val)  {
        if (val == null) {
          return nullptr;
        }
        final result = malloc<LiveObjectsLayerFilterNative>();
        result.ref = toNative(val);
        return result.cast();
    }
}

// End of LiveObjectsLayerFilter "private" section.
