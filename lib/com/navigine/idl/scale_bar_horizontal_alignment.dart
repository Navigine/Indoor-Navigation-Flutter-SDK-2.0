import 'dart:ffi';
import 'package:ffi/ffi.dart';

part 'scale_bar_horizontal_alignment.impl.dart';
/// Horizontal placement of the metric scale bar.
/// Used with [ScaleBarAlignment].
enum ScaleBarHorizontalAlignment {
    /// Align to the left edge of the map.
    LEFT,
    /// Center horizontally.
    CENTER,
    /// Align to the right edge of the map.
    RIGHT,
}
