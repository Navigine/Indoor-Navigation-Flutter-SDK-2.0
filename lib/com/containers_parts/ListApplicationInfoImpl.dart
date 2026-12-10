import 'dart:ffi';
import 'package:navigine_sdk/com/lazy_list.dart';
import 'package:navigine_sdk/com/lazy_map.dart';
import 'package:navigine_sdk/com/navigine/idl/application_info.dart';
import 'package:navigine_sdk/com/to_native.dart';
import 'package:navigine_sdk/com/to_platform.dart';

final class ListApplicationInfoImpl {
  ListApplicationInfoImpl._();

  static List<ApplicationInfo> fromNativePtr(Pointer<Void> handle) =>
    fromPlatformList(handle, (element) => ApplicationInfoImpl.fromPointer(element, needFree: false, takeOwnership: false)!);

  static List<ApplicationInfo>? fromOptionalPtr(Pointer<Void> handle) =>
    fromPlatformListNullable(handle, (element) => ApplicationInfoImpl.fromPointer(element, needFree: false, takeOwnership: false)!);

  static Pointer<Void> getNativePtr(List<ApplicationInfo>? value) =>
    toNativeListNullable(value, (element) => ApplicationInfoImpl.toPointer(element));
}
