import 'dart:ffi';
import 'package:ffi/ffi.dart';

part 'scale_bar_vertical_alignment.impl.dart';
/// Vertical placement of the metric scale bar.
/// Used with [ScaleBarAlignment].
enum ScaleBarVerticalAlignment {
    /// Align to the top edge of the map.
    TOP,
    /// Align to the bottom edge of the map.
    BOTTOM,
}
