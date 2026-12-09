part of 'live_notification_payload.dart';

// LiveNotificationPayload "private" section, not exported.

final class LiveNotificationPayloadNative extends Struct {
    external Pointer<Void> animation;
    external NativeString soundFile;
}

final LiveNotificationPayloadNative Function(Pointer<Void>, NativeString) _LiveNotificationPayloadNativeInit = __lib.catchArgumentError(() => __lib.nativeLibrary
  .lookup<NativeFunction<LiveNotificationPayloadNative Function(Pointer<Void>, NativeString)>>('navigine_sdk_flutter_LiveNotificationPayload_init')
  .asFunction<LiveNotificationPayloadNative Function(Pointer<Void>, NativeString)>(isLeaf: true));

extension LiveNotificationPayloadImpl on LiveNotificationPayload  {
    static LiveNotificationPayload fromNative(LiveNotificationPayloadNative native, {bool takeOwnership = true})  {
        return LiveNotificationPayload(
          TrackedConditionAnimationImpl.fromPointer(native.animation),
          toPlatformString(native.soundFile, takeOwnership: takeOwnership),
        );
    }

    static LiveNotificationPayloadNative toNative(LiveNotificationPayload obj)  {
        return _LiveNotificationPayloadNativeInit(
          TrackedConditionAnimationImpl.toPointer(obj.animation),
          toNativeString(obj.soundFile),
        );
    }

    static LiveNotificationPayload? fromPointer(Pointer<Void> ptr, {bool needFree = true, bool takeOwnership = true})  {
        if (ptr == nullptr) {
          return null;
        }
        final result = LiveNotificationPayloadImpl.fromNative(ptr.cast<LiveNotificationPayloadNative>().ref, takeOwnership: takeOwnership);
        if (needFree) {
          malloc.free(ptr);
        }
        return result;
    }

    static Pointer<Void> toPointer(LiveNotificationPayload? val)  {
        if (val == null) {
          return nullptr;
        }
        final result = malloc<LiveNotificationPayloadNative>();
        result.ref = toNative(val);
        return result.cast();
    }
}

// End of LiveNotificationPayload "private" section.
