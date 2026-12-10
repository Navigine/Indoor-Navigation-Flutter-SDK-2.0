import 'dart:ffi';
import 'package:ffi/ffi.dart';
import 'package:navigine_sdk/com/_library_context.dart' as __lib;
import 'package:navigine_sdk/com/navigine/idl/tracked_device.dart';
import 'package:navigine_sdk/com/navigine/idl/tracked_group.dart';
import 'package:navigine_sdk/com/navigine/idl/tracked_object.dart';
import 'package:navigine_sdk/com/to_native.dart';
import 'package:navigine_sdk/com/to_platform.dart';

part 'live_tracked_object_info.impl.dart';
/// @group classes
/// @group location_view
/// Domain payload for a live object selected on the map.
/// Built by [LiveObjectsLayer] from [ObjectListManager]
/// state when the user taps an icon or a cluster.
class LiveTrackedObjectInfo {
    /// Default constructor.
    LiveTrackedObjectInfo(this.object, this.group, this.device);
    /// Tracked object metadata.
    TrackedObject object;
    /// Linked group, if present in the object list and referenced by object.groupId.
    TrackedGroup? group;
    /// First device linked to this object (`device.objectId == object.id`), if any.
    TrackedDevice? device;
}
