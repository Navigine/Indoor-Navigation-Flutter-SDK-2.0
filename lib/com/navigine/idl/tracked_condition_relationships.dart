import 'dart:ffi';
import 'package:ffi/ffi.dart';
import 'package:navigine_sdk/com/_library_context.dart' as __lib;
import 'package:navigine_sdk/com/containers__conversion.dart';
import 'package:navigine_sdk/com/lazy_list.dart';
import 'package:navigine_sdk/com/lazy_map.dart';
import 'package:navigine_sdk/com/native_types.dart';
import 'package:navigine_sdk/com/navigine/idl/tracked_condition_animation.dart';
import 'package:navigine_sdk/com/navigine/idl/tracked_condition_group.dart';
import 'package:navigine_sdk/com/navigine/idl/tracked_condition_location.dart';
import 'package:navigine_sdk/com/navigine/idl/tracked_condition_sublocation.dart';
import 'package:navigine_sdk/com/navigine/idl/tracked_condition_zone.dart';
import 'package:navigine_sdk/com/to_native.dart';
import 'package:navigine_sdk/com/to_platform.dart';

part 'tracked_condition_relationships.impl.dart';
/// Relationships of a tracked condition from IMT API (without links).
/// Referenced from: [TrackedCondition]
class TrackedConditionRelationships {
    /// Default constructor.
    TrackedConditionRelationships(this.location, this.sublocation, this.zone, this.trackedGroups, this.animation, this.soundFile);
    /// Related location, if present.
    TrackedConditionLocation? location;
    /// Related sublocation, if present.
    TrackedConditionSublocation? sublocation;
    /// Related zone, if present.
    TrackedConditionZone? zone;
    /// Related tracked groups.
    List<TrackedConditionGroup> trackedGroups;
    /// Related animation, if present.
    TrackedConditionAnimation? animation;
    /// Sound file URL, empty if absent.
    String soundFile;
}
