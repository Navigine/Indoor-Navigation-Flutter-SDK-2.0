import 'dart:ffi';
import 'package:ffi/ffi.dart';
import 'package:navigine_sdk/com/_library_context.dart' as __lib;
import 'package:navigine_sdk/com/containers__conversion.dart';
import 'package:navigine_sdk/com/lazy_list.dart';
import 'package:navigine_sdk/com/lazy_map.dart';
import 'package:navigine_sdk/com/native_types.dart';
import 'package:navigine_sdk/com/navigine/idl/location_info.dart';
import 'package:navigine_sdk/com/to_native.dart';
import 'package:navigine_sdk/com/to_platform.dart';

part 'application_info.impl.dart';
/// General information about a tracking application
/// Referenced from: [ApplicationListListener],
/// [TrackingSdk]
class ApplicationInfo {
    /// Default constructor.
    ApplicationInfo(this.id, this.title, this.apiKey, this.properties, this.locations);
    /// Unique application identifier.
    int id;
    /// Application display name.
    String title;
    /// Application API key.
    String apiKey;
    /// Application properties map {type -> value}.
    Map<String, String> properties;
    /// Locations attached to the application.
    List<LocationInfo> locations;
}
