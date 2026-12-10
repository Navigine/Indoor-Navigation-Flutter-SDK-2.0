import 'dart:ffi';
import 'package:navigine_sdk/com/lazy_list.dart';
import 'package:navigine_sdk/com/lazy_map.dart';
import 'package:navigine_sdk/com/to_native.dart';
import 'package:navigine_sdk/com/to_platform.dart';

final class ListIntImpl {
  ListIntImpl._();

  static List<int> fromNativePtr(Pointer<Void> handle) =>
    fromPlatformList(handle, (element) => element);

  static List<int>? fromOptionalPtr(Pointer<Void> handle) =>
    fromPlatformListNullable(handle, (element) => element);

  static Pointer<Void> getNativePtr(List<int>? value) =>
    toNativeListNullable(value, (element) => element);
}
