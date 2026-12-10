import 'dart:ffi';
import 'package:navigine_sdk/com/lazy_list.dart';
import 'package:navigine_sdk/com/lazy_map.dart';
import 'package:navigine_sdk/com/navigine/idl/live_tracked_object_info.dart';
import 'package:navigine_sdk/com/to_native.dart';
import 'package:navigine_sdk/com/to_platform.dart';

final class ListLiveTrackedObjectInfoImpl {
  ListLiveTrackedObjectInfoImpl._();

  static List<LiveTrackedObjectInfo> fromNativePtr(Pointer<Void> handle) =>
    fromPlatformList(handle, (element) => LiveTrackedObjectInfoImpl.fromPointer(element, needFree: false, takeOwnership: false)!);

  static List<LiveTrackedObjectInfo>? fromOptionalPtr(Pointer<Void> handle) =>
    fromPlatformListNullable(handle, (element) => LiveTrackedObjectInfoImpl.fromPointer(element, needFree: false, takeOwnership: false)!);

  static Pointer<Void> getNativePtr(List<LiveTrackedObjectInfo>? value) =>
    toNativeListNullable(value, (element) => LiveTrackedObjectInfoImpl.toPointer(element));
}
