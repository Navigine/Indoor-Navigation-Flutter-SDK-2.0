part of 'scale_bar_horizontal_alignment.dart';

// ScaleBarHorizontalAlignment "private" section, not exported.

extension ScaleBarHorizontalAlignmentImpl on ScaleBarHorizontalAlignment  {
    static int toInt(ScaleBarHorizontalAlignment e) => e.index;

    static ScaleBarHorizontalAlignment fromInt(int val)  {
        if (val < 0 || val >= ScaleBarHorizontalAlignment.values.length) {
          throw StateError('Invalid numeric value $val for ScaleBarHorizontalAlignment enum.');
        }
        return ScaleBarHorizontalAlignment.values[val];
    }

    static ScaleBarHorizontalAlignment? fromPointer(Pointer<Void> ptr, {bool needFree = true})  {
        if (ptr == nullptr) {
          return null;
        }
        final result = fromInt(ptr.cast<Int32>().value);
        if (needFree) {
          malloc.free(ptr);
        }
        return result;
    }

    static Pointer<Void> toPointer(ScaleBarHorizontalAlignment? val)  {
        if (val == null) {
          return nullptr;
        }
        final result = malloc<Int32>();
        result.value = toInt(val);
        return result.cast();
    }
}

// End of ScaleBarHorizontalAlignment "private" section.
