part of 'application_info.dart';

// ApplicationInfo "private" section, not exported.

final class ApplicationInfoNative extends Struct {
    @Int32()
    external int id;
    external NativeString title;
    external NativeString apiKey;
    external Pointer<Void> properties;
    external Pointer<Void> locations;
}

final ApplicationInfoNative Function(int, NativeString, NativeString, Pointer<Void>, Pointer<Void>) _ApplicationInfoNativeInit = __lib.catchArgumentError(() => __lib.nativeLibrary
  .lookup<NativeFunction<ApplicationInfoNative Function(Int32, NativeString, NativeString, Pointer<Void>, Pointer<Void>)>>('navigine_sdk_flutter_ApplicationInfo_init')
  .asFunction<ApplicationInfoNative Function(int, NativeString, NativeString, Pointer<Void>, Pointer<Void>)>(isLeaf: true));

extension ApplicationInfoImpl on ApplicationInfo  {
    static ApplicationInfo fromNative(ApplicationInfoNative native, {bool takeOwnership = true})  {
        return ApplicationInfo(
          native.id,
          toPlatformString(native.title, takeOwnership: takeOwnership),
          toPlatformString(native.apiKey, takeOwnership: takeOwnership),
          MapString_StringImpl.fromNativePtr(native.properties),
          ListLocationInfoImpl.fromNativePtr(native.locations),
        );
    }

    static ApplicationInfoNative toNative(ApplicationInfo obj)  {
        return _ApplicationInfoNativeInit(
          obj.id,
          toNativeString(obj.title),
          toNativeString(obj.apiKey),
          MapString_StringImpl.getNativePtr(obj.properties),
          ListLocationInfoImpl.getNativePtr(obj.locations),
        );
    }

    static ApplicationInfo? fromPointer(Pointer<Void> ptr, {bool needFree = true, bool takeOwnership = true})  {
        if (ptr == nullptr) {
          return null;
        }
        final result = ApplicationInfoImpl.fromNative(ptr.cast<ApplicationInfoNative>().ref, takeOwnership: takeOwnership);
        if (needFree) {
          malloc.free(ptr);
        }
        return result;
    }

    static Pointer<Void> toPointer(ApplicationInfo? val)  {
        if (val == null) {
          return nullptr;
        }
        final result = malloc<ApplicationInfoNative>();
        result.ref = toNative(val);
        return result.cast();
    }
}

// End of ApplicationInfo "private" section.
