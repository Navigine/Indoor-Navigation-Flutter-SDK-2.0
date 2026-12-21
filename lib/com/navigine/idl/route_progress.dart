import 'dart:ffi';
import 'package:ffi/ffi.dart';
import 'package:navigine_sdk/com/_library_context.dart' as __lib;
import 'package:navigine_sdk/com/navigine/idl/global_point.dart';
import 'package:navigine_sdk/com/to_native.dart';
import 'package:navigine_sdk/com/to_platform.dart';

part 'route_progress.impl.dart';
class RouteProgress {
    /// Default constructor.
    RouteProgress(this.point, this.sublocationId, this.advance, this.remainingDistance, this.remainingTime, this.legIndex);
    GlobalPoint point;
    int? sublocationId;
    double advance;
    double remainingDistance;
    /// Pedestrian ETA in seconds for the part of the route still ahead.
    /// Outdoor legs use the OSRM duration scaled by the remaining fraction.
    /// Indoor legs use a fixed walking speed (1.4 m/s). Not a traffic ETA.
    double remainingTime;
    int legIndex;

    @override
    int get hashCode => Object.hashAll([point, sublocationId, advance, remainingDistance, remainingTime, legIndex]);

    @override
    bool operator==(covariant RouteProgress other) {
        if (identical(this, other)) {
            return true;
        }
        return point == other.point && sublocationId == other.sublocationId && advance == other.advance && remainingDistance == other.remainingDistance && remainingTime == other.remainingTime && legIndex == other.legIndex;
    }
}
