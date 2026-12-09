import 'dart:ffi';
import 'package:ffi/ffi.dart';
import 'package:navigine_sdk/com/_library_context.dart' as __lib;
import 'package:navigine_sdk/com/containers__conversion.dart';
import 'package:navigine_sdk/com/lazy_list.dart';
import 'package:navigine_sdk/com/lazy_map.dart';
import 'package:navigine_sdk/com/native_types.dart';
import 'package:navigine_sdk/com/to_native.dart';
import 'package:navigine_sdk/com/to_platform.dart';

part 'tracked_device.impl.dart';
/// Tracked device metadata from IMT API.
/// Referenced from: [ObjectListState]
class TrackedDevice {
    /// Default constructor.
    TrackedDevice(this.id, this.appId, this.objectId, this.title, this.macAddress, this.properties);
    /// Unique device identifier.
    int id;
    /// Application id this device belongs to.
    int appId;
    /// Linked tracked object id, or 0 if unlinked.
    int objectId;
    /// Display title.
    String title;
    /// Device MAC address.
    String macAddress;
    /// Device properties map {key -> value}.
    Map<String, String> properties;
}
