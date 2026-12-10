part of 'live_notification.dart';

// LiveNotification "private" section, not exported.

final class LiveNotificationNative extends Struct {
    external NativeString uid;
    @Int32()
    external int appId;
    @Int32()
    external int conditionId;
    external NativeString conditionType;
    external NativeString conditionPriority;
    external LiveNotificationPayloadNative conditionPayload;
    @Int32()
    external int deviceId;
    external NativeString deviceMac;
    @Int32()
    external int groupId;
    @Int32()
    external int objectId;
    @Int32()
    external int objectTtl;
    @Int32()
    external int scenarioId;
    @Int64()
    external int timestamp;
    external NativeString zoneEventUid;
    @Int64()
    external int zoneGuid;
    @Int32()
    external int zoneLocationId;
    @Int32()
    external int zoneSublocationId;
    @Int32()
    external int zoneTimeout;
}

final LiveNotificationNative Function(NativeString, int, int, NativeString, NativeString, LiveNotificationPayloadNative, int, NativeString, int, int, int, int, int, NativeString, int, int, int, int) _LiveNotificationNativeInit = __lib.catchArgumentError(() => __lib.nativeLibrary
  .lookup<NativeFunction<LiveNotificationNative Function(NativeString, Int32, Int32, NativeString, NativeString, LiveNotificationPayloadNative, Int32, NativeString, Int32, Int32, Int32, Int32, Int64, NativeString, Int64, Int32, Int32, Int32)>>('navigine_sdk_flutter_LiveNotification_init')
  .asFunction<LiveNotificationNative Function(NativeString, int, int, NativeString, NativeString, LiveNotificationPayloadNative, int, NativeString, int, int, int, int, int, NativeString, int, int, int, int)>(isLeaf: true));

extension LiveNotificationImpl on LiveNotification  {
    static LiveNotification fromNative(LiveNotificationNative native, {bool takeOwnership = true})  {
        return LiveNotification(
          toPlatformString(native.uid, takeOwnership: takeOwnership),
          native.appId,
          native.conditionId,
          toPlatformString(native.conditionType, takeOwnership: takeOwnership),
          toPlatformString(native.conditionPriority, takeOwnership: takeOwnership),
          LiveNotificationPayloadImpl.fromNative(native.conditionPayload, takeOwnership: takeOwnership),
          native.deviceId,
          toPlatformString(native.deviceMac, takeOwnership: takeOwnership),
          native.groupId,
          native.objectId,
          native.objectTtl,
          native.scenarioId,
          native.timestamp,
          toPlatformString(native.zoneEventUid, takeOwnership: takeOwnership),
          native.zoneGuid,
          native.zoneLocationId,
          native.zoneSublocationId,
          native.zoneTimeout,
        );
    }

    static LiveNotificationNative toNative(LiveNotification obj)  {
        return _LiveNotificationNativeInit(
          toNativeString(obj.uid),
          obj.appId,
          obj.conditionId,
          toNativeString(obj.conditionType),
          toNativeString(obj.conditionPriority),
          LiveNotificationPayloadImpl.toNative(obj.conditionPayload),
          obj.deviceId,
          toNativeString(obj.deviceMac),
          obj.groupId,
          obj.objectId,
          obj.objectTtl,
          obj.scenarioId,
          obj.timestamp,
          toNativeString(obj.zoneEventUid),
          obj.zoneGuid,
          obj.zoneLocationId,
          obj.zoneSublocationId,
          obj.zoneTimeout,
        );
    }

    static LiveNotification? fromPointer(Pointer<Void> ptr, {bool needFree = true, bool takeOwnership = true})  {
        if (ptr == nullptr) {
          return null;
        }
        final result = LiveNotificationImpl.fromNative(ptr.cast<LiveNotificationNative>().ref, takeOwnership: takeOwnership);
        if (needFree) {
          malloc.free(ptr);
        }
        return result;
    }

    static Pointer<Void> toPointer(LiveNotification? val)  {
        if (val == null) {
          return nullptr;
        }
        final result = malloc<LiveNotificationNative>();
        result.ref = toNative(val);
        return result.cast();
    }
}

// End of LiveNotification "private" section.
