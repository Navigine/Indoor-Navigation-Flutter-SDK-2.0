import 'dart:ffi';
import 'package:meta/meta.dart';
import 'package:navigine_sdk/com/_library_context.dart' as __lib;
import 'package:navigine_sdk/com/exception.dart' as exception;
import 'package:navigine_sdk/com/navigine/idl/object_list_listener.dart';
import 'package:navigine_sdk/com/navigine/idl/object_list_state.dart';

part 'object_list_manager.impl.dart';
/// Downloads and caches tracked objects, devices, groups and conditions for the selected application.
/// Referenced from [TrackingSdk].
/// **Note:** Requires ApplicationManager.setAppId before network loading starts.
abstract class ObjectListManager implements Finalizable {

    /// Adds [ObjectListListener].
    /// **Note:** Do not forget to remove listener if it is no longer needed!
    void addObjectListListener(ObjectListListener listener);

    /// Removes previously added [ObjectListListener].
    void removeObjectListListener(ObjectListListener listener);

    /// Returns the last cached objects/devices/groups/conditions snapshot.
    ObjectListState getState();

    /// Forces reload of objects, devices, groups and conditions for the selected application.
    void refresh();



}
