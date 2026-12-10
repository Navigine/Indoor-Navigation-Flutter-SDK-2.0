import 'dart:ffi';
import 'package:ffi/ffi.dart';
import 'package:navigine_sdk/com/_library_context.dart' as __lib;
import 'package:navigine_sdk/com/native_types.dart';
import 'package:navigine_sdk/com/to_native.dart';
import 'package:navigine_sdk/com/to_platform.dart';

part 'tracked_condition_animation.impl.dart';
/// Animation relationship of a tracked condition.
/// Referenced from: [TrackedConditionRelationships]
class TrackedConditionAnimation {
    /// Default constructor.
    TrackedConditionAnimation(this.id, this.active, this.duration, this.timeUnit);
    /// Animation identifier.
    int id;
    /// Whether animation is active.
    bool active;
    /// Animation duration value.
    int duration;
    /// Duration time unit, e.g. "s".
    String timeUnit;
}
