part of 'live_zone_click_info.dart';

// LiveZoneClickInfo "private" section, not exported.

final class LiveZoneClickInfoNative extends Struct {
    @Int32()
    external int zoneId;
    external NativeString zoneName;
    external Pointer<Void> objects;
}

final LiveZoneClickInfoNative Function(int, NativeString, Pointer<Void>) _LiveZoneClickInfoNativeInit = __lib.catchArgumentError(() => __lib.nativeLibrary
  .lookup<NativeFunction<LiveZoneClickInfoNative Function(Int32, NativeString, Pointer<Void>)>>('navigine_sdk_flutter_LiveZoneClickInfo_init')
  .asFunction<LiveZoneClickInfoNative Function(int, NativeString, Pointer<Void>)>(isLeaf: true));

extension LiveZoneClickInfoImpl on LiveZoneClickInfo  {
    static LiveZoneClickInfo fromNative(LiveZoneClickInfoNative native, {bool takeOwnership = true})  {
        return LiveZoneClickInfo(
          native.zoneId,
          toPlatformString(native.zoneName, takeOwnership: takeOwnership),
          ListLiveTrackedObjectInfoImpl.fromNativePtr(native.objects),
        );
    }

    static LiveZoneClickInfoNative toNative(LiveZoneClickInfo obj)  {
        return _LiveZoneClickInfoNativeInit(
          obj.zoneId,
          toNativeString(obj.zoneName),
          ListLiveTrackedObjectInfoImpl.getNativePtr(obj.objects),
        );
    }

    static LiveZoneClickInfo? fromPointer(Pointer<Void> ptr, {bool needFree = true, bool takeOwnership = true})  {
        if (ptr == nullptr) {
          return null;
        }
        final result = LiveZoneClickInfoImpl.fromNative(ptr.cast<LiveZoneClickInfoNative>().ref, takeOwnership: takeOwnership);
        if (needFree) {
          malloc.free(ptr);
        }
        return result;
    }

    static Pointer<Void> toPointer(LiveZoneClickInfo? val)  {
        if (val == null) {
          return nullptr;
        }
        final result = malloc<LiveZoneClickInfoNative>();
        result.ref = toNative(val);
        return result.cast();
    }
}

// End of LiveZoneClickInfo "private" section.
