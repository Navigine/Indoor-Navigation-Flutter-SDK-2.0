part of 'tracking_auth_status.dart';

// TrackingAuthStatus "private" section, not exported.

extension TrackingAuthStatusImpl on TrackingAuthStatus  {
    static int toInt(TrackingAuthStatus e) => e.index;

    static TrackingAuthStatus fromInt(int val)  {
        if (val < 0 || val >= TrackingAuthStatus.values.length) {
          throw StateError('Invalid numeric value $val for TrackingAuthStatus enum.');
        }
        return TrackingAuthStatus.values[val];
    }

    static TrackingAuthStatus? fromPointer(Pointer<Void> ptr, {bool needFree = true})  {
        if (ptr == nullptr) {
          return null;
        }
        final result = fromInt(ptr.cast<Int32>().value);
        if (needFree) {
          malloc.free(ptr);
        }
        return result;
    }

    static Pointer<Void> toPointer(TrackingAuthStatus? val)  {
        if (val == null) {
          return nullptr;
        }
        final result = malloc<Int32>();
        result.value = toInt(val);
        return result.cast();
    }
}

// End of TrackingAuthStatus "private" section.
