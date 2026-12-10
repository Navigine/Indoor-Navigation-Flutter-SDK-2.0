import 'dart:ffi' hide Size;
import 'dart:ui' as ui;

import 'package:ffi/ffi.dart';
import 'package:flutter/material.dart';

import 'package:navigine_sdk/com/_library_context.dart' as __lib;
import 'package:navigine_sdk/platform_view.dart';
import 'package:navigine_sdk/com/navigine/idl/location_window.dart';
import 'package:navigine_sdk/com/navigine/idl/navigine_sdk.dart';

/// Asks [LocationView] to build a map frame. [LocationView.onPaintOverlay] runs from that frame.
class LocationOverlayController {
  void updateOverlay() {
    _update?.call();
  }

  void Function()? _update;
}

/**
 * @file com/location_view.dart
 * @brief @copybrief LocationView
 */
/**
 * @ingroup navigine_dart_classes
 * @ingroup navigine_dart_location_view
 *
 * @brief Class is used to display a Navigine location via Flutter StatefulWidget.
 *
 * `void Function(LocationWindow) onViewCreated` callback provides access to location view's main class
 *
 */
class LocationView extends StatefulWidget {
  const LocationView({
    Key? key,
    required this.onViewCreated,
    this.textDirection,
    this.onPaintOverlay,
    this.overlayController,
  }) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _LocationViewState();
  }

  /**
   * @brief callback provides access to location view's main class.
   *
   * Class is used to interact with the view.
   */
  final void Function(LocationWindow) onViewCreated;
  final TextDirection? textDirection;

  /// Screen-space paint in logical pixels. The map calls this when it builds a
  /// frame. `toImage` is asynchronous, so the bitmap arrives on a later frame.
  final void Function(Canvas canvas, Size size)? onPaintOverlay;

  final LocationOverlayController? overlayController;
}

class _LocationViewState extends State<LocationView> {
  static final Map<int, _LocationViewState> _byView = {};
  static NativeCallable<Void Function(Int64, Int32, Int32)>? _notify;

  PlatformView? _platformView;
  bool _painting = false;
  bool _paintAgain = false;
  int _pendingWidth = 0;
  int _pendingHeight = 0;
  bool _hadOverlay = false;

  static void _onNativePaint(int address, int width, int height) {
    _byView[address]?._paint(width, height);
  }

  static void _ensureNotify() {
    _notify ??= NativeCallable<Void Function(Int64, Int32, Int32)>.listener(
      _onNativePaint,
    );
  }

  @override
  void initState() {
    super.initState();
    widget.overlayController?._update = _requestFrame;
  }

  @override
  void didUpdateWidget(LocationView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.overlayController != widget.overlayController) {
      oldWidget.overlayController?._update = null;
      widget.overlayController?._update = _requestFrame;
    }
    if (oldWidget.onPaintOverlay != widget.onPaintOverlay) {
      _syncHook();
    }
  }

  @override
  void dispose() {
    widget.overlayController?._update = null;
    final view = _platformView;
    if (view != null) {
      _byView.remove(view.nativePtr.address);
      _bindHook(view.nativePtr, false);
      if (_hadOverlay) {
        _push(view.nativePtr, null, 0, 0);
      }
    }
    super.dispose();
  }

  void _requestFrame() {
    final view = _platformView;
    if (view == null) {
      return;
    }
    _requestUpdate(view.nativePtr);
  }

  void _syncHook() {
    final view = _platformView;
    if (view == null) {
      return;
    }
    if (widget.onPaintOverlay == null) {
      _bindHook(view.nativePtr, false);
      if (_hadOverlay) {
        _hadOverlay = false;
        _push(view.nativePtr, null, 0, 0);
      }
      return;
    }
    _ensureNotify();
    _byView[view.nativePtr.address] = this;
    _bindHook(view.nativePtr, true);
    _requestFrame();
  }

  void _bindHook(Pointer<Void> view, bool enabled) {
    final notify = _notify;
    if (!enabled || notify == null) {
      _setHook(
        view,
        Pointer<NativeFunction<Void Function(Int64, Int32, Int32)>>.fromAddress(0),
      );
      return;
    }
    _setHook(view, notify.nativeFunction);
  }

  Future<void> _paint(int width, int height) async {
    final view = _platformView;
    final callback = widget.onPaintOverlay;
    if (view == null || callback == null || !mounted || width <= 0 || height <= 0) {
      return;
    }
    if (_painting) {
      _pendingWidth = width;
      _pendingHeight = height;
      _paintAgain = true;
      return;
    }
    _painting = true;
    final dpr = MediaQuery.devicePixelRatioOf(context);
    final size = Size(width / dpr, height / dpr);
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);
    canvas.scale(dpr, dpr);
    callback(canvas, size);
    final picture = recorder.endRecording();
    final image = await picture.toImage(width, height);
    if (!mounted) {
      image.dispose();
      _painting = false;
      return;
    }
    final data = await image.toByteData(format: ui.ImageByteFormat.rawRgba);
    image.dispose();
    _painting = false;
    if (data != null && data.lengthInBytes >= width * height * 4 && mounted) {
      _hadOverlay = true;
      _push(view.nativePtr, data.buffer.asUint8List(), width, height);
    }
    if (_paintAgain && mounted) {
      final nextWidth = _pendingWidth;
      final nextHeight = _pendingHeight;
      _paintAgain = false;
      _pendingWidth = 0;
      _pendingHeight = 0;
      _paint(nextWidth, nextHeight);
    }
  }

  void _push(Pointer<Void> view, List<int>? rgba, int width, int height) {
    if (view.address == 0) {
      return;
    }
    if (rgba == null || width == 0 || height == 0) {
      _setOverlayPixels(view, Pointer<Uint8>.fromAddress(0), 0, 0);
      return;
    }
    final ptr = malloc<Uint8>(rgba.length);
    try {
      ptr.asTypedList(rgba.length).setAll(0, rgba);
      _setOverlayPixels(view, ptr, width, height);
    } finally {
      malloc.free(ptr);
    }
  }

  @override
  Widget build(BuildContext context) {
    return PlatformView.create(
      (view) {
        if (!mounted) {
          return false;
        }
        _platformView = view;
        final window = NavigineSdk.getInstance().createLocationWindow(view);
        widget.onViewCreated(window);
        _syncHook();
        return true;
      },
      textDirection: widget.textDirection,
    );
  }
}

final void Function(Pointer<Void>, Pointer<NativeFunction<Void Function(Int64, Int32, Int32)>>)
    _setHook = __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
        Void Function(Pointer<Void>, Pointer<NativeFunction<Void Function(Int64, Int32, Int32)>>),
        void Function(Pointer<Void>, Pointer<NativeFunction<Void Function(Int64, Int32, Int32)>>)>(
      'navigine_set_overlay_paint',
    ));

final void Function(Pointer<Void>) _requestUpdate = __lib.catchArgumentError(
    () => __lib.nativeLibrary.lookupFunction<Void Function(Pointer<Void>), void Function(Pointer<Void>)>(
          'navigine_request_update',
        ));

final void Function(Pointer<Void>, Pointer<Uint8>, int, int) _setOverlayPixels =
    __lib.catchArgumentError(() => __lib.nativeLibrary.lookupFunction<
        Void Function(Pointer<Void>, Pointer<Uint8>, Uint32, Uint32),
        void Function(Pointer<Void>, Pointer<Uint8>, int, int)>(
      'navigine_set_overlay_pixels',
    ));
