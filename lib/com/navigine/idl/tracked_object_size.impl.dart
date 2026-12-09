part of 'tracked_object_size.dart';

// TrackedObjectSize "private" section, not exported.

extension TrackedObjectSizeImpl on TrackedObjectSize  {
    static int toInt(TrackedObjectSize e) => e.index;

    static TrackedObjectSize fromInt(int val)  {
        if (val < 0 || val >= TrackedObjectSize.values.length) {
          throw StateError('Invalid numeric value $val for TrackedObjectSize enum.');
        }
        return TrackedObjectSize.values[val];
    }

    static TrackedObjectSize? fromPointer(Pointer<Void> ptr, {bool needFree = true})  {
        if (ptr == nullptr) {
          return null;
        }
        final result = fromInt(ptr.cast<Int32>().value);
        if (needFree) {
          malloc.free(ptr);
        }
        return result;
    }

    static Pointer<Void> toPointer(TrackedObjectSize? val)  {
        if (val == null) {
          return nullptr;
        }
        final result = malloc<Int32>();
        result.value = toInt(val);
        return result.cast();
    }
}

// End of TrackedObjectSize "private" section.
