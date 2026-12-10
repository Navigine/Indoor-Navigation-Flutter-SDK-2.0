import 'dart:ffi';
import 'package:navigine_sdk/com/_library_context.dart' as __lib;
import 'package:navigine_sdk/com/_weak_map.dart' as weak_map;
import 'package:navigine_sdk/com/containers__conversion.dart';
import 'package:navigine_sdk/com/exception.dart' as exception;
import 'package:navigine_sdk/com/lazy_list.dart';
import 'package:navigine_sdk/com/lazy_map.dart';
import 'package:navigine_sdk/com/navigine/idl/application_info.dart';
import 'package:navigine_sdk/error.dart';

part 'application_list_listener.impl.dart';
/// Callbacks for application list download status.
/// Referenced from [TrackingSdk].
/// **Note:** The callbacks are invoked in the UI thread.
abstract class ApplicationListListener {

    /// Called when a new list of applications has been downloaded from server.
    /// [applications] list of [ApplicationInfo].
    void onApplicationListLoaded(List<ApplicationInfo> applications);

    /// Called if unable to download the applications list.
    /// [error] handled error.
    void onApplicationListFailed(Error error);



}
