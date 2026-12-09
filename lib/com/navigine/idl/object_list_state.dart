import 'dart:ffi';
import 'package:ffi/ffi.dart';
import 'package:navigine_sdk/com/_library_context.dart' as __lib;
import 'package:navigine_sdk/com/containers__conversion.dart';
import 'package:navigine_sdk/com/lazy_list.dart';
import 'package:navigine_sdk/com/lazy_map.dart';
import 'package:navigine_sdk/com/navigine/idl/tracked_condition.dart';
import 'package:navigine_sdk/com/navigine/idl/tracked_device.dart';
import 'package:navigine_sdk/com/navigine/idl/tracked_group.dart';
import 'package:navigine_sdk/com/navigine/idl/tracked_object.dart';

part 'object_list_state.impl.dart';
/// Snapshot of tracked objects, devices, groups and conditions for the selected application.
/// Referenced from: [ObjectListManager],
/// [ObjectListListener]
class ObjectListState {
    /// Default constructor.
    ObjectListState(this.objects, this.devices, this.groups, this.conditions);
    /// Tracked objects for the selected application.
    List<TrackedObject> objects;
    /// Tracked devices for the selected application.
    List<TrackedDevice> devices;
    /// Tracked groups for the selected application.
    List<TrackedGroup> groups;
    /// Tracked conditions for the selected application.
    List<TrackedCondition> conditions;
}
