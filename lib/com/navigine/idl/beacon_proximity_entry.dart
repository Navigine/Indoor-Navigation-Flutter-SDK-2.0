import 'dart:ffi';
import 'package:ffi/ffi.dart';
import 'package:navigine_sdk/com/_library_context.dart' as __lib;
import 'package:navigine_sdk/com/native_types.dart';
import 'package:navigine_sdk/com/to_native.dart';
import 'package:navigine_sdk/com/to_platform.dart';

part 'beacon_proximity_entry.impl.dart';
class BeaconProximityEntry {
    /// Default constructor.
    BeaconProximityEntry(this.major, this.minor, this.uuid, this.rssi, this.frequency, this.quality, this.distance);
    int major;
    int minor;
    String uuid;
    double rssi;
    double frequency;
    double quality;
    double? distance;

    @override
    int get hashCode => Object.hashAll([major, minor, uuid, rssi, frequency, quality, distance]);

    @override
    bool operator==(covariant BeaconProximityEntry other) {
        if (identical(this, other)) {
            return true;
        }
        return major == other.major && minor == other.minor && uuid == other.uuid && rssi == other.rssi && frequency == other.frequency && quality == other.quality && distance == other.distance;
    }
}
