part of 'live_objects_layer_mode.dart';

// LiveObjectsLayerMode "private" section, not exported.

extension LiveObjectsLayerModeImpl on LiveObjectsLayerMode  {
    static int toInt(LiveObjectsLayerMode e) => e.index;

    static LiveObjectsLayerMode fromInt(int val)  {
        if (val < 0 || val >= LiveObjectsLayerMode.values.length) {
          throw StateError('Invalid numeric value $val for LiveObjectsLayerMode enum.');
        }
        return LiveObjectsLayerMode.values[val];
    }

    static LiveObjectsLayerMode? fromPointer(Pointer<Void> ptr, {bool needFree = true})  {
        if (ptr == nullptr) {
          return null;
        }
        final result = fromInt(ptr.cast<Int32>().value);
        if (needFree) {
          malloc.free(ptr);
        }
        return result;
    }

    static Pointer<Void> toPointer(LiveObjectsLayerMode? val)  {
        if (val == null) {
          return nullptr;
        }
        final result = malloc<Int32>();
        result.value = toInt(val);
        return result.cast();
    }
}

// End of LiveObjectsLayerMode "private" section.
