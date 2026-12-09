import 'dart:ffi';
import 'package:navigine_sdk/com/lazy_list.dart';
import 'package:navigine_sdk/com/lazy_map.dart';
import 'package:navigine_sdk/com/navigine/idl/location_info.dart';
import 'package:navigine_sdk/com/to_native.dart';
import 'package:navigine_sdk/com/to_platform.dart';

final class ListLocationInfoImpl {
  ListLocationInfoImpl._();

  static List<LocationInfo> fromNativePtr(Pointer<Void> handle) =>
    fromPlatformList(handle, (element) => LocationInfoImpl.fromPointer(element, needFree: false, takeOwnership: false)!);

  static List<LocationInfo>? fromOptionalPtr(Pointer<Void> handle) =>
    fromPlatformListNullable(handle, (element) => LocationInfoImpl.fromPointer(element, needFree: false, takeOwnership: false)!);

  static Pointer<Void> getNativePtr(List<LocationInfo>? value) =>
    toNativeListNullable(value, (element) => LocationInfoImpl.toPointer(element));
}
