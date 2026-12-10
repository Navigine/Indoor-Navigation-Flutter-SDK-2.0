import 'dart:ffi';
import 'dart:ui';
import 'package:ffi/ffi.dart';
import 'package:navigine_sdk/com/_library_context.dart' as __lib;
import 'package:navigine_sdk/com/native_types.dart';
import 'package:navigine_sdk/com/navigine/idl/tracked_object_size.dart';
import 'package:navigine_sdk/com/to_native.dart';
import 'package:navigine_sdk/com/to_platform.dart';

part 'tracked_object.impl.dart';
/// @group classes
/// @group secondary_classes
/// Tracked object metadata from IMT API.
/// Referenced from: [ObjectListState]
class TrackedObject {
    /// Default constructor.
    TrackedObject(this.id, this.appId, this.title, this.groupId, this.iconUrl, this.color, this.size, this.trackColor);
    /// Unique object identifier.
    int id;
    /// Application id this object belongs to.
    int appId;
    /// Display title.
    String title;
    /// Linked group id, if any.
    int? groupId;
    /// Optional custom icon URL from attributes.url.
    String? iconUrl;
    /// Optional pin fill color from properties.objectColor.
    Color? color;
    /// Optional pin size from properties.sizeObject.
    TrackedObjectSize? size;
    /// Optional footprint track color from attributes.color.
    Color? trackColor;
}
