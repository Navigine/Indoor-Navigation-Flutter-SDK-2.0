import 'dart:ffi';
import 'package:ffi/ffi.dart';
import 'package:navigine_sdk/com/_library_context.dart' as __lib;
import 'package:navigine_sdk/com/native_types.dart';
import 'package:navigine_sdk/com/to_native.dart';
import 'package:navigine_sdk/com/to_platform.dart';

part 'tracked_condition_attributes.impl.dart';
/// Attributes of a tracked condition from IMT API.
/// Referenced from: [TrackedCondition]
class TrackedConditionAttributes {
    /// Default constructor.
    TrackedConditionAttributes(this.time, this.condition, this.createdAt, this.updatedAt, this.deletedAt, this.priority, this.name);
    /// Condition timeout / duration value from API (stringified number).
    String time;
    /// Condition type, e.g. ENTRY / EXIT / STANDING.
    String condition;
    /// Unix timestamp when the condition was created.
    int createdAt;
    /// Unix timestamp when the condition was last updated.
    int updatedAt;
    /// Unix timestamp when soft-deleted, or 0 if active.
    int deletedAt;
    /// Priority, e.g. LOW / MEDIUM / HIGH.
    String priority;
    /// Display name.
    String name;
}
