import 'dart:ffi';
import 'package:ffi/ffi.dart';
import 'package:navigine_sdk/com/_library_context.dart' as __lib;
import 'package:navigine_sdk/com/navigine/idl/global_point.dart';

part 'bounding_box.impl.dart';
/// Axis-aligned bounding box defined by two WGS84 corners.
///
/// Example:
/// ```dart
/// BoundingBox boundingBox = BoundingBox(bottomLeft, topRight);
/// print("Created bounding box: bottomLeft(${boundingBox.bottomLeft.x}, ${boundingBox.bottomLeft.y}), topRight(${boundingBox.topRight.x}, ${boundingBox.topRight.y})");
/// ```
class BoundingBox {
    /// Default constructor.
    BoundingBox(this.bottomLeft, this.topRight);
    /// Lower-left corner of the bounding box [GlobalPoint].
    ///
    /// Example:
    /// ```dart
    /// Point leftCorner = boundingBox.bottomLeft;
    /// print("Bottom-left corner: (${leftCorner.x}, ${leftCorner.y})");
    /// ```
    GlobalPoint bottomLeft;
    /// Upper-right corner of the bounding box [GlobalPoint].
    ///
    /// Example:
    /// ```dart
    /// Point rightCorner = boundingBox.topRight;
    /// print("Top-right corner: (${rightCorner.x}, ${rightCorner.y})");
    /// ```
    GlobalPoint topRight;

    @override
    int get hashCode => Object.hashAll([bottomLeft, topRight]);

    @override
    bool operator==(covariant BoundingBox other) {
        if (identical(this, other)) {
            return true;
        }
        return bottomLeft == other.bottomLeft && topRight == other.topRight;
    }
}
