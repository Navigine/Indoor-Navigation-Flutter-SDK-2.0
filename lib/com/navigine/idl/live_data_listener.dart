import 'dart:ffi';
import 'package:navigine_sdk/com/_library_context.dart' as __lib;
import 'package:navigine_sdk/com/_weak_map.dart' as weak_map;
import 'package:navigine_sdk/com/exception.dart' as exception;
import 'package:navigine_sdk/com/navigine/idl/live_object.dart';
import 'package:navigine_sdk/error.dart';

part 'live_data_listener.impl.dart';
/// Callbacks for live tracked-object updates.
/// Referenced from [LiveDataManager].
/// **Note:** The callbacks are invoked in the UI thread.
abstract class LiveDataListener {

    /// Called when an object is seen for the first time (HTTP snapshot or MQTT).
    void onLiveObjectAppeared(LiveObject object);

    /// Called when an already tracked object receives a new position/metadata.
    void onLiveObjectUpdated(LiveObject object);

    /// Called when an object has not been updated for object_ttl seconds, or app changes.
    void onLiveObjectGone(int objectId);

    /// Called if unable to load live data or MQTT fails critically.
    void onLiveDataFailed(Error error);



}
