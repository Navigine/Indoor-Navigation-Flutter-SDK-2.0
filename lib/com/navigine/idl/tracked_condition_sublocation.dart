import 'dart:ffi';
import 'package:ffi/ffi.dart';
import 'package:navigine_sdk/com/_library_context.dart' as __lib;
import 'package:navigine_sdk/com/native_types.dart';
import 'package:navigine_sdk/com/to_native.dart';
import 'package:navigine_sdk/com/to_platform.dart';

part 'tracked_condition_sublocation.impl.dart';
/// Sublocation relationship of a tracked condition.
/// Referenced from: [TrackedConditionRelationships]
class TrackedConditionSublocation {
    /// Default constructor.
    TrackedConditionSublocation(this.id, this.name);
    /// Sublocation identifier.
    int id;
    /// Sublocation name.
    String name;
}
