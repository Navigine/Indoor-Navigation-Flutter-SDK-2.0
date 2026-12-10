import 'dart:ffi';
import 'package:ffi/ffi.dart';
import 'package:navigine_sdk/com/_library_context.dart' as __lib;
import 'package:navigine_sdk/com/native_types.dart';
import 'package:navigine_sdk/com/navigine/idl/tracked_condition_attributes.dart';
import 'package:navigine_sdk/com/navigine/idl/tracked_condition_relationships.dart';
import 'package:navigine_sdk/com/to_native.dart';
import 'package:navigine_sdk/com/to_platform.dart';

part 'tracked_condition.impl.dart';
/// Tracked condition metadata from IMT API.
/// Referenced from: [ObjectListState]
class TrackedCondition {
    /// Default constructor.
    TrackedCondition(this.type, this.id, this.appId, this.attributes, this.relationships);
    /// Resource type from API, typically "tracked-conditions".
    String type;
    /// Unique condition identifier.
    int id;
    /// Application id this condition belongs to.
    int appId;
    /// Condition attributes.
    TrackedConditionAttributes attributes;
    /// Condition relationships.
    TrackedConditionRelationships relationships;
}
