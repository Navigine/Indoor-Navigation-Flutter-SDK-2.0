import 'dart:ffi';
import 'package:ffi/ffi.dart';
import 'package:navigine_sdk/com/_library_context.dart' as __lib;
import 'package:navigine_sdk/com/native_types.dart';
import 'package:navigine_sdk/com/to_native.dart';
import 'package:navigine_sdk/com/to_platform.dart';

part 'tracked_condition_group.impl.dart';
/// Tracked group reference inside a condition relationship.
/// Referenced from: [TrackedConditionRelationships]
class TrackedConditionGroup {
    /// Default constructor.
    TrackedConditionGroup(this.id, this.name);
    /// Group identifier.
    int id;
    /// Group name.
    String name;
}
