import 'dart:ffi';
import 'package:navigine_sdk/com/lazy_list.dart';
import 'package:navigine_sdk/com/lazy_map.dart';
import 'package:navigine_sdk/com/navigine/idl/tracked_group.dart';
import 'package:navigine_sdk/com/to_native.dart';
import 'package:navigine_sdk/com/to_platform.dart';

final class ListTrackedGroupImpl {
  ListTrackedGroupImpl._();

  static List<TrackedGroup> fromNativePtr(Pointer<Void> handle) =>
    fromPlatformList(handle, (element) => TrackedGroupImpl.fromPointer(element, needFree: false, takeOwnership: false)!);

  static List<TrackedGroup>? fromOptionalPtr(Pointer<Void> handle) =>
    fromPlatformListNullable(handle, (element) => TrackedGroupImpl.fromPointer(element, needFree: false, takeOwnership: false)!);

  static Pointer<Void> getNativePtr(List<TrackedGroup>? value) =>
    toNativeListNullable(value, (element) => TrackedGroupImpl.toPointer(element));
}
