import 'dart:ffi';
import 'package:ffi/ffi.dart';
import 'package:navigine_sdk/com/_library_context.dart' as __lib;
import 'package:navigine_sdk/com/navigine/idl/scale_bar_horizontal_alignment.dart';
import 'package:navigine_sdk/com/navigine/idl/scale_bar_vertical_alignment.dart';

part 'scale_bar_alignment.impl.dart';
/// Screen placement of the metric scale bar.
/// Default: left + bottom, opposite the OSM attribution badge.
/// Referenced from [LocationWindow] `scaleBarAlignment`.
class ScaleBarAlignment {
    /// Default constructor.
    ScaleBarAlignment({this.horizontalAlignment = ScaleBarHorizontalAlignment.LEFT, this.verticalAlignment = ScaleBarVerticalAlignment.BOTTOM});
    ///
    /// Example:
    /// ```dart
    /// final scaleAlignment = ScaleBarAlignment(
    ///  ScaleBarHorizontalAlignment.LEFT,
    ///  ScaleBarVerticalAlignment.BOTTOM,
    /// );
    /// ```
    /// Horizontal edge or center [ScaleBarHorizontalAlignment].
    ScaleBarHorizontalAlignment horizontalAlignment;
    /// Vertical edge [ScaleBarVerticalAlignment].
    ScaleBarVerticalAlignment verticalAlignment;

    @override
    int get hashCode => Object.hashAll([horizontalAlignment, verticalAlignment]);

    @override
    bool operator==(covariant ScaleBarAlignment other) {
        if (identical(this, other)) {
            return true;
        }
        return horizontalAlignment == other.horizontalAlignment && verticalAlignment == other.verticalAlignment;
    }
}
