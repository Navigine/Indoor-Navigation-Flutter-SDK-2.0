import 'dart:ffi';
import 'package:ffi/ffi.dart';

part 'tracked_object_size.impl.dart';
/// @group classes
/// @group secondary_classes
/// Pin size for a tracked object on the map.
/// Referenced from: [TrackedObject]
enum TrackedObjectSize {
    /// Small pin size.
    SMALL,
    /// Normal pin size (default).
    NORMAL,
    /// Large pin size.
    LARGE,
}
