import 'dart:ffi';
import 'package:navigine_sdk/com/lazy_list.dart';
import 'package:navigine_sdk/com/lazy_map.dart';
import 'package:navigine_sdk/com/navigine/idl/tracked_condition.dart';
import 'package:navigine_sdk/com/to_native.dart';
import 'package:navigine_sdk/com/to_platform.dart';

final class ListTrackedConditionImpl {
  ListTrackedConditionImpl._();

  static List<TrackedCondition> fromNativePtr(Pointer<Void> handle) =>
    fromPlatformList(handle, (element) => TrackedConditionImpl.fromPointer(element, needFree: false, takeOwnership: false)!);

  static List<TrackedCondition>? fromOptionalPtr(Pointer<Void> handle) =>
    fromPlatformListNullable(handle, (element) => TrackedConditionImpl.fromPointer(element, needFree: false, takeOwnership: false)!);

  static Pointer<Void> getNativePtr(List<TrackedCondition>? value) =>
    toNativeListNullable(value, (element) => TrackedConditionImpl.toPointer(element));
}
