import 'dart:ffi';
import 'package:navigine_sdk/com/lazy_list.dart';
import 'package:navigine_sdk/com/lazy_map.dart';
import 'package:navigine_sdk/com/navigine/idl/tracked_condition_group.dart';
import 'package:navigine_sdk/com/to_native.dart';
import 'package:navigine_sdk/com/to_platform.dart';

final class ListTrackedConditionGroupImpl {
  ListTrackedConditionGroupImpl._();

  static List<TrackedConditionGroup> fromNativePtr(Pointer<Void> handle) =>
    fromPlatformList(handle, (element) => TrackedConditionGroupImpl.fromPointer(element, needFree: false, takeOwnership: false)!);

  static List<TrackedConditionGroup>? fromOptionalPtr(Pointer<Void> handle) =>
    fromPlatformListNullable(handle, (element) => TrackedConditionGroupImpl.fromPointer(element, needFree: false, takeOwnership: false)!);

  static Pointer<Void> getNativePtr(List<TrackedConditionGroup>? value) =>
    toNativeListNullable(value, (element) => TrackedConditionGroupImpl.toPointer(element));
}
