import 'dart:ffi';
import 'package:ffi/ffi.dart';
import 'package:navigine_sdk/com/_library_context.dart' as __lib;
import 'package:navigine_sdk/com/native_types.dart';
import 'package:navigine_sdk/com/navigine/idl/log_level.dart';
import 'package:navigine_sdk/com/to_native.dart';
import 'package:navigine_sdk/com/to_platform.dart';

part 'log_message.impl.dart';
class LogMessage {
    /// Default constructor.
    LogMessage(this.time, this.level, this.scope, this.message, this.verboseInfo);
    int time;
    LogLevel level;
    String scope;
    String message;
    String verboseInfo;

    @override
    int get hashCode => Object.hashAll([time, level, scope, message, verboseInfo]);

    @override
    bool operator==(covariant LogMessage other) {
        if (identical(this, other)) {
            return true;
        }
        return time == other.time && level == other.level && scope == other.scope && message == other.message && verboseInfo == other.verboseInfo;
    }
}
