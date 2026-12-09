import 'dart:ffi';
import 'package:navigine_sdk/com/lazy_list.dart';
import 'package:navigine_sdk/com/lazy_map.dart';
import 'package:navigine_sdk/com/navigine/idl/tracked_device.dart';
import 'package:navigine_sdk/com/to_native.dart';
import 'package:navigine_sdk/com/to_platform.dart';

final class ListTrackedDeviceImpl {
  ListTrackedDeviceImpl._();

  static List<TrackedDevice> fromNativePtr(Pointer<Void> handle) =>
    fromPlatformList(handle, (element) => TrackedDeviceImpl.fromPointer(element, needFree: false, takeOwnership: false)!);

  static List<TrackedDevice>? fromOptionalPtr(Pointer<Void> handle) =>
    fromPlatformListNullable(handle, (element) => TrackedDeviceImpl.fromPointer(element, needFree: false, takeOwnership: false)!);

  static Pointer<Void> getNativePtr(List<TrackedDevice>? value) =>
    toNativeListNullable(value, (element) => TrackedDeviceImpl.toPointer(element));
}
