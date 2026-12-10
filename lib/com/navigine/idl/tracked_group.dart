import 'dart:ffi';
import 'package:ffi/ffi.dart';
import 'package:navigine_sdk/com/_library_context.dart' as __lib;
import 'package:navigine_sdk/com/native_types.dart';
import 'package:navigine_sdk/com/to_native.dart';
import 'package:navigine_sdk/com/to_platform.dart';

part 'tracked_group.impl.dart';
/// Tracked group metadata from IMT API.
/// Referenced from: [ObjectListState]
class TrackedGroup {
    /// Default constructor.
    TrackedGroup(this.id, this.appId, this.title);
    /// Unique group identifier.
    int id;
    /// Application id this group belongs to.
    int appId;
    /// Display title.
    String title;
}
