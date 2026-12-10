import 'dart:ffi';
import 'package:navigine_sdk/com/lazy_list.dart';
import 'package:navigine_sdk/com/lazy_map.dart';
import 'package:navigine_sdk/com/to_native.dart';
import 'package:navigine_sdk/com/to_platform.dart';

final class ListIntImpl {
  ListIntImpl._();

  static List<int> fromNativePtr(Pointer<Void> handle) =>
    fromPlatformList(handle, (element) => toPlatformFromPointerInt32(element, needFree: false)!);

  static List<int>? fromOptionalPtr(Pointer<Void> handle) =>
    fromPlatformListNullable(handle, (element) => toPlatformFromPointerInt32(element, needFree: false)!);

  static Pointer<Void> getNativePtr(List<int>? value) =>
    toNativeListNullable(value, (element) => toNativePtrInt32(element));
}
