import 'dart:ffi';
import 'package:ffi/ffi.dart';

part 'live_objects_layer_mode.impl.dart';
/// @group classes
/// @group secondary_classes
/// Rendering mode for [LiveObjectsLayer].
/// Referenced from: [LiveObjectsLayer]
enum LiveObjectsLayerMode {
    /// Show live object icons (and optional footprint tracks).
    OBJECTS,
    /// Hide object icons/tracks; show per-zone object count badges.
    ZONES,
}
