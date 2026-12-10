part of 'config.dart';

// Config "private" section, not exported.

final class ConfigNative extends Struct {
    external NativeString authServer;
    external NativeString clientServer;
    external NativeString trackingServer;
}

final ConfigNative Function(NativeString, NativeString, NativeString) _ConfigNativeInit = __lib.catchArgumentError(() => __lib.nativeLibrary
  .lookup<NativeFunction<ConfigNative Function(NativeString, NativeString, NativeString)>>('navigine_sdk_flutter_Config_init')
  .asFunction<ConfigNative Function(NativeString, NativeString, NativeString)>(isLeaf: true));

extension ConfigImpl on Config  {
    static Config fromNative(ConfigNative native, {bool takeOwnership = true})  {
        return Config(
          toPlatformString(native.authServer, takeOwnership: takeOwnership),
          toPlatformString(native.clientServer, takeOwnership: takeOwnership),
          toPlatformString(native.trackingServer, takeOwnership: takeOwnership),
        );
    }

    static ConfigNative toNative(Config obj)  {
        return _ConfigNativeInit(
          toNativeString(obj.authServer),
          toNativeString(obj.clientServer),
          toNativeString(obj.trackingServer),
        );
    }

    static Config? fromPointer(Pointer<Void> ptr, {bool needFree = true, bool takeOwnership = true})  {
        if (ptr == nullptr) {
          return null;
        }
        final result = ConfigImpl.fromNative(ptr.cast<ConfigNative>().ref, takeOwnership: takeOwnership);
        if (needFree) {
          malloc.free(ptr);
        }
        return result;
    }

    static Pointer<Void> toPointer(Config? val)  {
        if (val == null) {
          return nullptr;
        }
        final result = malloc<ConfigNative>();
        result.ref = toNative(val);
        return result.cast();
    }
}

// End of Config "private" section.
