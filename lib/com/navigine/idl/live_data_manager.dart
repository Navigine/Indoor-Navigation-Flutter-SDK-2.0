import 'dart:ffi';
import 'package:meta/meta.dart';
import 'package:navigine_sdk/com/_library_context.dart' as __lib;
import 'package:navigine_sdk/com/exception.dart' as exception;
import 'package:navigine_sdk/com/navigine/idl/live_data_listener.dart';

part 'live_data_manager.impl.dart';
/// Streams live tracked-object positions via HTTP snapshot and MQTT updates.
/// Referenced from [TrackingSdk].
/// **Note:** Requires ApplicationManager.setAppId before HTTP snapshot and MQTT start.
/// MQTT uses RabbitMQ token auth (access token from AuthManager as password).
abstract class LiveDataManager implements Finalizable {

    /// Adds [LiveDataListener].
    /// **Note:** Do not forget to remove listener if it is no longer needed!
    void addLiveDataListener(LiveDataListener listener);

    /// Removes previously added [LiveDataListener].
    void removeLiveDataListener(LiveDataListener listener);



}
