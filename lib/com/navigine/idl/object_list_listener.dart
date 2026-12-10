import 'dart:ffi';
import 'package:navigine_sdk/com/_library_context.dart' as __lib;
import 'package:navigine_sdk/com/_weak_map.dart' as weak_map;
import 'package:navigine_sdk/com/exception.dart' as exception;
import 'package:navigine_sdk/com/navigine/idl/object_list_state.dart';
import 'package:navigine_sdk/error.dart';

part 'object_list_listener.impl.dart';
/// Callbacks for object/device/group/condition list download status.
/// Referenced from [ObjectListManager].
/// **Note:** The callbacks are invoked in the UI thread.
abstract class ObjectListListener {

    /// Called when objects, devices, groups and conditions have been loaded or refreshed.
    void onObjectListUpdated(ObjectListState state);

    /// Called if unable to download objects/devices/groups/conditions.
    void onObjectListFailed(Error error);



}
