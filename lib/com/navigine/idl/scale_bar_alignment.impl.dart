part of 'scale_bar_alignment.dart';

// ScaleBarAlignment "private" section, not exported.

final class ScaleBarAlignmentNative extends Struct {
    @Uint32()
    external int horizontalAlignment;
    @Uint32()
    external int verticalAlignment;
}

final ScaleBarAlignmentNative Function(int, int) _ScaleBarAlignmentNativeInit = __lib.catchArgumentError(() => __lib.nativeLibrary
  .lookup<NativeFunction<ScaleBarAlignmentNative Function(Uint32, Uint32)>>('navigine_sdk_flutter_ScaleBarAlignment_init')
  .asFunction<ScaleBarAlignmentNative Function(int, int)>(isLeaf: true));

extension ScaleBarAlignmentImpl on ScaleBarAlignment  {
    static ScaleBarAlignment fromNative(ScaleBarAlignmentNative native, {bool takeOwnership = true})  {
        return ScaleBarAlignment(
          horizontalAlignment: ScaleBarHorizontalAlignmentImpl.fromInt(native.horizontalAlignment),
          verticalAlignment: ScaleBarVerticalAlignmentImpl.fromInt(native.verticalAlignment),
        );
    }

    static ScaleBarAlignmentNative toNative(ScaleBarAlignment obj)  {
        return _ScaleBarAlignmentNativeInit(
          ScaleBarHorizontalAlignmentImpl.toInt(obj.horizontalAlignment),
          ScaleBarVerticalAlignmentImpl.toInt(obj.verticalAlignment),
        );
    }

    static ScaleBarAlignment? fromPointer(Pointer<Void> ptr, {bool needFree = true, bool takeOwnership = true})  {
        if (ptr == nullptr) {
          return null;
        }
        final result = ScaleBarAlignmentImpl.fromNative(ptr.cast<ScaleBarAlignmentNative>().ref, takeOwnership: takeOwnership);
        if (needFree) {
          malloc.free(ptr);
        }
        return result;
    }

    static Pointer<Void> toPointer(ScaleBarAlignment? val)  {
        if (val == null) {
          return nullptr;
        }
        final result = malloc<ScaleBarAlignmentNative>();
        result.ref = toNative(val);
        return result.cast();
    }
}

// End of ScaleBarAlignment "private" section.
