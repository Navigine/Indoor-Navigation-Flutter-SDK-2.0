part of 'scale_bar_vertical_alignment.dart';

// ScaleBarVerticalAlignment "private" section, not exported.

extension ScaleBarVerticalAlignmentImpl on ScaleBarVerticalAlignment  {
    static int toInt(ScaleBarVerticalAlignment e) => e.index;

    static ScaleBarVerticalAlignment fromInt(int val)  {
        if (val < 0 || val >= ScaleBarVerticalAlignment.values.length) {
          throw StateError('Invalid numeric value $val for ScaleBarVerticalAlignment enum.');
        }
        return ScaleBarVerticalAlignment.values[val];
    }

    static ScaleBarVerticalAlignment? fromPointer(Pointer<Void> ptr, {bool needFree = true})  {
        if (ptr == nullptr) {
          return null;
        }
        final result = fromInt(ptr.cast<Int32>().value);
        if (needFree) {
          malloc.free(ptr);
        }
        return result;
    }

    static Pointer<Void> toPointer(ScaleBarVerticalAlignment? val)  {
        if (val == null) {
          return nullptr;
        }
        final result = malloc<Int32>();
        result.value = toInt(val);
        return result.cast();
    }
}

// End of ScaleBarVerticalAlignment "private" section.
