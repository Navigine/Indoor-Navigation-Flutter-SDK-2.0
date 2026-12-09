part of 'tracking_mqtt_status.dart';

// TrackingMqttStatus "private" section, not exported.

extension TrackingMqttStatusImpl on TrackingMqttStatus  {
    static int toInt(TrackingMqttStatus e) => e.index;

    static TrackingMqttStatus fromInt(int val)  {
        if (val < 0 || val >= TrackingMqttStatus.values.length) {
          throw StateError('Invalid numeric value $val for TrackingMqttStatus enum.');
        }
        return TrackingMqttStatus.values[val];
    }

    static TrackingMqttStatus? fromPointer(Pointer<Void> ptr, {bool needFree = true})  {
        if (ptr == nullptr) {
          return null;
        }
        final result = fromInt(ptr.cast<Int32>().value);
        if (needFree) {
          malloc.free(ptr);
        }
        return result;
    }

    static Pointer<Void> toPointer(TrackingMqttStatus? val)  {
        if (val == null) {
          return nullptr;
        }
        final result = malloc<Int32>();
        result.value = toInt(val);
        return result.cast();
    }
}

// End of TrackingMqttStatus "private" section.
