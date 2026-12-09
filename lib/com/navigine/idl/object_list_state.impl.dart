part of 'object_list_state.dart';

// ObjectListState "private" section, not exported.

final class ObjectListStateNative extends Struct {
    external Pointer<Void> objects;
    external Pointer<Void> devices;
    external Pointer<Void> groups;
    external Pointer<Void> conditions;
}

final ObjectListStateNative Function(Pointer<Void>, Pointer<Void>, Pointer<Void>, Pointer<Void>) _ObjectListStateNativeInit = __lib.catchArgumentError(() => __lib.nativeLibrary
  .lookup<NativeFunction<ObjectListStateNative Function(Pointer<Void>, Pointer<Void>, Pointer<Void>, Pointer<Void>)>>('navigine_sdk_flutter_ObjectListState_init')
  .asFunction<ObjectListStateNative Function(Pointer<Void>, Pointer<Void>, Pointer<Void>, Pointer<Void>)>(isLeaf: true));

extension ObjectListStateImpl on ObjectListState  {
    static ObjectListState fromNative(ObjectListStateNative native, {bool takeOwnership = true})  {
        return ObjectListState(
          ListTrackedObjectImpl.fromNativePtr(native.objects),
          ListTrackedDeviceImpl.fromNativePtr(native.devices),
          ListTrackedGroupImpl.fromNativePtr(native.groups),
          ListTrackedConditionImpl.fromNativePtr(native.conditions),
        );
    }

    static ObjectListStateNative toNative(ObjectListState obj)  {
        return _ObjectListStateNativeInit(
          ListTrackedObjectImpl.getNativePtr(obj.objects),
          ListTrackedDeviceImpl.getNativePtr(obj.devices),
          ListTrackedGroupImpl.getNativePtr(obj.groups),
          ListTrackedConditionImpl.getNativePtr(obj.conditions),
        );
    }

    static ObjectListState? fromPointer(Pointer<Void> ptr, {bool needFree = true, bool takeOwnership = true})  {
        if (ptr == nullptr) {
          return null;
        }
        final result = ObjectListStateImpl.fromNative(ptr.cast<ObjectListStateNative>().ref, takeOwnership: takeOwnership);
        if (needFree) {
          malloc.free(ptr);
        }
        return result;
    }

    static Pointer<Void> toPointer(ObjectListState? val)  {
        if (val == null) {
          return nullptr;
        }
        final result = malloc<ObjectListStateNative>();
        result.ref = toNative(val);
        return result.cast();
    }
}

// End of ObjectListState "private" section.
