import 'dart:ffi';
import 'package:ffi/ffi.dart';
import 'package:navigine_sdk/com/_library_context.dart' as __lib;
import 'package:navigine_sdk/com/native_types.dart';
import 'package:navigine_sdk/com/to_native.dart';
import 'package:navigine_sdk/com/to_platform.dart';

part 'tracked_condition_zone.impl.dart';
/// Zone relationship of a tracked condition.
/// Referenced from: [TrackedConditionRelationships]
class TrackedConditionZone {
    /// Default constructor.
    TrackedConditionZone(this.id, this.name);
    /// Zone identifier (API may send it as a string).
    String id;
    /// Zone name.
    String name;
}
