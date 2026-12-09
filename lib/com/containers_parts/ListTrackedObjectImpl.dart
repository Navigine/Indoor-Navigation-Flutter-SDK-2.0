import 'dart:ffi';
import 'package:navigine_sdk/com/lazy_list.dart';
import 'package:navigine_sdk/com/lazy_map.dart';
import 'package:navigine_sdk/com/navigine/idl/tracked_object.dart';
import 'package:navigine_sdk/com/to_native.dart';
import 'package:navigine_sdk/com/to_platform.dart';

final class ListTrackedObjectImpl {
  ListTrackedObjectImpl._();

  static List<TrackedObject> fromNativePtr(Pointer<Void> handle) =>
    fromPlatformList(handle, (element) => TrackedObjectImpl.fromPointer(element, needFree: false, takeOwnership: false)!);

  static List<TrackedObject>? fromOptionalPtr(Pointer<Void> handle) =>
    fromPlatformListNullable(handle, (element) => TrackedObjectImpl.fromPointer(element, needFree: false, takeOwnership: false)!);

  static Pointer<Void> getNativePtr(List<TrackedObject>? value) =>
    toNativeListNullable(value, (element) => TrackedObjectImpl.toPointer(element));
}
