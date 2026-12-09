import 'dart:ffi';
import 'package:meta/meta.dart';
import 'package:navigine_sdk/com/_library_context.dart' as __lib;
import 'package:navigine_sdk/com/containers__conversion.dart';
import 'package:navigine_sdk/com/exception.dart' as exception;
import 'package:navigine_sdk/com/lazy_list.dart';
import 'package:navigine_sdk/com/lazy_map.dart';
import 'package:navigine_sdk/com/navigine/idl/application_info.dart';
import 'package:navigine_sdk/com/navigine/idl/application_list_listener.dart';

part 'application_manager.impl.dart';
/// Downloads and caches the list of tracking applications.
/// Referenced from [TrackingSdk].
abstract class ApplicationManager implements Finalizable {

    /// Adds [ApplicationListListener].
    /// **Note:** Do not forget to remove listener if it is no longer needed!
    void addApplicationListListener(ApplicationListListener listener);

    /// Removes previously added [ApplicationListListener].
    void removeApplicationListListener(ApplicationListListener listener);

    /// Forces reload of the applications list.
    void updateApplicationList();

    /// Returns the last cached applications list.
    List<ApplicationInfo> getApplicationList();

    /// Selects the active application for tracking (objects/devices).
    /// Must be an id from getApplicationList(). Pass 0 to clear selection.
    void setAppId(int appId);

    /// Returns currently selected application id, or 0 if none.
    int getAppId();



}
