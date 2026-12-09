import 'dart:ffi';
import 'package:ffi/ffi.dart';
import 'package:navigine_sdk/com/_library_context.dart' as __lib;
import 'package:navigine_sdk/com/native_types.dart';
import 'package:navigine_sdk/com/to_native.dart';
import 'package:navigine_sdk/com/to_platform.dart';

part 'tracked_condition_location.impl.dart';
/// Location relationship of a tracked condition.
/// Referenced from: [TrackedConditionRelationships]
class TrackedConditionLocation {
    /// Default constructor.
    TrackedConditionLocation(this.id, this.title, this.desc, this.sort, this.state, this.updateState);
    /// Location identifier.
    int id;
    /// Location title.
    String title;
    /// Location description.
    String desc;
    /// Sort order.
    int sort;
    /// Location state.
    int state;
    /// Location update state.
    int updateState;
}
