import 'dart:math';
import 'dart:ui' as ui;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image/image.dart' as img;

/// Parameters passed to background isolate for cropping and rotating.
class CropParameters {
  final Uint8List imageBytes;
  final double cropLeftNorm;
  final double cropTopNorm;
  final double cropWidthNorm;
  final double cropHeightNorm;
  final int rotationAngle;

  const CropParameters({
    required this.imageBytes,
    required this.cropLeftNorm,
    required this.cropTopNorm,
    required this.cropWidthNorm,
    required this.cropHeightNorm,
    required this.rotationAngle,
  });
}

/// Standalone top-level isolate function for image cropping and encoding.
Uint8List? _performCropTask(CropParameters params) {
  try {
    img.Image? decoded = img.decodeImage(params.imageBytes);
    if (decoded == null) return null;

    // Auto-bake orientation from EXIF if needed
    decoded = img.bakeOrientation(decoded);

    // Rotate orthogonal angles
    if (params.rotationAngle != 0) {
      decoded = img.copyRotate(decoded, angle: params.rotationAngle);
    }

    final int x =
        (params.cropLeftNorm * decoded.width).round().clamp(0, decoded.width - 1);
    final int y =
        (params.cropTopNorm * decoded.height).round().clamp(0, decoded.height - 1);
    final int w =
        (params.cropWidthNorm * decoded.width).round().clamp(1, decoded.width - x);
    final int h =
        (params.cropHeightNorm * decoded.height).round().clamp(1, decoded.height - y);

    final img.Image cropped =
        img.copyCrop(decoded, x: x, y: y, width: w, height: h);

    return Uint8List.fromList(img.encodeJpg(cropped, quality: 90));
  } catch (e) {
    debugPrint("Image crop task failed: $e");
    return null;
  }
}

enum _DragHandle {
  none,
  inside,
  pan,
  topLeft,
  topRight,
  bottomLeft,
  bottomRight,
  top,
  bottom,
  left,
  right,
}

/// Modal dialog interactive image cropping, zooming, and adjusting screen.
class ImageCropScreen extends StatefulWidget {
  final Uint8List imageBytes;
  final String? imageName;

  const ImageCropScreen({
    super.key,
    required this.imageBytes,
    this.imageName,
  });

  /// Displays [ImageCropScreen] as a modal dialog.
  static Future<Uint8List?> show(
    BuildContext context, {
    required Uint8List imageBytes,
    String? imageName,
  }) {
    return showDialog<Uint8List?>(
      context: context,
      useRootNavigator: true,
      barrierDismissible: false,
      builder: (ctx) => ImageCropScreen(
        imageBytes: imageBytes,
        imageName: imageName,
      ),
    );
  }

  @override
  State<ImageCropScreen> createState() => _ImageCropScreenState();
}

class _ImageCropScreenState extends State<ImageCropScreen> {
  bool _isImageLoaded = false;
  double _rawImageWidth = 100;
  double _rawImageHeight = 100;

  int _rotationAngle = 0; // 0, 90, 180, 270
  double _zoomLevel = 1.0; // 1.0 to 3.0
  Offset _panOffset = Offset.zero;

  Rect? _cropRect;
  Size? _viewportSize;
  double? _selectedAspectRatio; // null = freeform, 1.0, 4/3, 16/9
  String _aspectRatioLabel = "Free";

  _DragHandle _activeHandle = _DragHandle.none;
  Offset _dragStartTouch = Offset.zero;
  Rect _dragStartCropRect = Rect.zero;
  Offset _dragStartPanOffset = Offset.zero;

  bool _isProcessing = false;

  @override
  void initState() {
    super.initState();
    _loadImageMetadata();
  }

  @override
  void dispose() {
    _isProcessing = false;
    super.dispose();
  }

  void _loadImageMetadata() {
    ui.decodeImageFromList(widget.imageBytes, (ui.Image img) {
      final double w = img.width.toDouble();
      final double h = img.height.toDouble();
      img.dispose(); // Cleanly dispose GPU texture on Web/CanvasKit

      if (!mounted) return;
      setState(() {
        _rawImageWidth = w;
        _rawImageHeight = h;
        _isImageLoaded = true;
      });
    });
  }

  double get _effectiveImageWidth {
    return (_rotationAngle == 90 || _rotationAngle == 270)
        ? _rawImageHeight
        : _rawImageWidth;
  }

  double get _effectiveImageHeight {
    return (_rotationAngle == 90 || _rotationAngle == 270)
        ? _rawImageWidth
        : _rawImageHeight;
  }

  Rect _calculateImageBounds(Size viewportSize) {
    final imageAspect = _effectiveImageWidth / _effectiveImageHeight;
    final viewportAspect = viewportSize.width / viewportSize.height;

    double baseW, baseH;
    if (imageAspect > viewportAspect) {
      baseW = viewportSize.width * 0.95;
      baseH = baseW / imageAspect;
    } else {
      baseH = viewportSize.height * 0.95;
      baseW = baseH * imageAspect;
    }

    final scaledW = baseW * _zoomLevel;
    final scaledH = baseH * _zoomLevel;

    final centerX = (viewportSize.width - scaledW) / 2 + _panOffset.dx;
    final centerY = (viewportSize.height - scaledH) / 2 + _panOffset.dy;

    return Rect.fromLTWH(centerX, centerY, scaledW, scaledH);
  }

  Rect _calculateDefaultCropRect(Size viewportSize) {
    final imgBounds = _calculateImageBounds(viewportSize);

    double targetW = imgBounds.width * 0.85;
    double targetH = imgBounds.height * 0.85;

    if (_selectedAspectRatio != null) {
      if (targetW / targetH > _selectedAspectRatio!) {
        targetW = targetH * _selectedAspectRatio!;
      } else {
        targetH = targetW / _selectedAspectRatio!;
      }
    }

    final left = imgBounds.left + (imgBounds.width - targetW) / 2;
    final top = imgBounds.top + (imgBounds.height - targetH) / 2;

    return Rect.fromLTWH(left, top, targetW, targetH);
  }

  void _rotateClockwise(Size viewportSize) {
    setState(() {
      _rotationAngle = (_rotationAngle + 90) % 360;
      _panOffset = Offset.zero;
      _zoomLevel = 1.0;
      _cropRect = _calculateDefaultCropRect(viewportSize);
    });
  }

  void _resetCrop(Size viewportSize) {
    setState(() {
      _rotationAngle = 0;
      _zoomLevel = 1.0;
      _panOffset = Offset.zero;
      _selectedAspectRatio = null;
      _aspectRatioLabel = "Free";
      _cropRect = _calculateDefaultCropRect(viewportSize);
    });
  }

  void _setAspectRatio(double? ratio, String label, Size viewportSize) {
    setState(() {
      _selectedAspectRatio = ratio;
      _aspectRatioLabel = label;
      _cropRect = _calculateDefaultCropRect(viewportSize);
    });
  }

  _DragHandle _hitTestHandle(Offset pos, Rect crop) {
    const handleTouchRadius = 26.0;

    if ((pos - crop.topLeft).distance <= handleTouchRadius) {
      return _DragHandle.topLeft;
    }
    if ((pos - crop.topRight).distance <= handleTouchRadius) {
      return _DragHandle.topRight;
    }
    if ((pos - crop.bottomLeft).distance <= handleTouchRadius) {
      return _DragHandle.bottomLeft;
    }
    if ((pos - crop.bottomRight).distance <= handleTouchRadius) {
      return _DragHandle.bottomRight;
    }

    // Mid edges
    if ((pos.dy - crop.top).abs() <= 18 &&
        pos.dx >= crop.left &&
        pos.dx <= crop.right) {
      return _DragHandle.top;
    }
    if ((pos.dy - crop.bottom).abs() <= 18 &&
        pos.dx >= crop.left &&
        pos.dx <= crop.right) {
      return _DragHandle.bottom;
    }
    if ((pos.dx - crop.left).abs() <= 18 &&
        pos.dy >= crop.top &&
        pos.dy <= crop.bottom) {
      return _DragHandle.left;
    }
    if ((pos.dx - crop.right).abs() <= 18 &&
        pos.dy >= crop.top &&
        pos.dy <= crop.bottom) {
      return _DragHandle.right;
    }

    if (crop.contains(pos)) {
      return _DragHandle.inside;
    }

    return _DragHandle.pan;
  }

  void _onPointerDown(PointerDownEvent e, Rect imgBounds) {
    if (_cropRect == null) return;
    final pos = e.localPosition;
    _activeHandle = _hitTestHandle(pos, _cropRect!);
    _dragStartTouch = pos;
    _dragStartCropRect = _cropRect!;
    _dragStartPanOffset = _panOffset;
  }

  void _onPointerMove(PointerMoveEvent e, Rect imgBounds) {
    if (_cropRect == null || _activeHandle == _DragHandle.none) return;

    final delta = e.localPosition - _dragStartTouch;
    const minSize = 40.0;

    setState(() {
      if (_activeHandle == _DragHandle.pan) {
        _panOffset = _dragStartPanOffset + delta;
      } else if (_activeHandle == _DragHandle.inside) {
        // Move whole crop rect, clamped within image bounds
        double newLeft = _dragStartCropRect.left + delta.dx;
        double newTop = _dragStartCropRect.top + delta.dy;

        newLeft = newLeft.clamp(
          imgBounds.left,
          imgBounds.right - _dragStartCropRect.width,
        );
        newTop = newTop.clamp(
          imgBounds.top,
          imgBounds.bottom - _dragStartCropRect.height,
        );

        _cropRect = Rect.fromLTWH(
          newLeft,
          newTop,
          _dragStartCropRect.width,
          _dragStartCropRect.height,
        );
      } else {
        // Resize handle
        double left = _dragStartCropRect.left;
        double top = _dragStartCropRect.top;
        double right = _dragStartCropRect.right;
        double bottom = _dragStartCropRect.bottom;

        switch (_activeHandle) {
          case _DragHandle.topLeft:
            left = min(_dragStartCropRect.right - minSize,
                max(imgBounds.left, _dragStartCropRect.left + delta.dx));
            top = min(_dragStartCropRect.bottom - minSize,
                max(imgBounds.top, _dragStartCropRect.top + delta.dy));
            break;
          case _DragHandle.topRight:
            right = max(_dragStartCropRect.left + minSize,
                min(imgBounds.right, _dragStartCropRect.right + delta.dx));
            top = min(_dragStartCropRect.bottom - minSize,
                max(imgBounds.top, _dragStartCropRect.top + delta.dy));
            break;
          case _DragHandle.bottomLeft:
            left = min(_dragStartCropRect.right - minSize,
                max(imgBounds.left, _dragStartCropRect.left + delta.dx));
            bottom = max(_dragStartCropRect.top + minSize,
                min(imgBounds.bottom, _dragStartCropRect.bottom + delta.dy));
            break;
          case _DragHandle.bottomRight:
            right = max(_dragStartCropRect.left + minSize,
                min(imgBounds.right, _dragStartCropRect.right + delta.dx));
            bottom = max(_dragStartCropRect.top + minSize,
                min(imgBounds.bottom, _dragStartCropRect.bottom + delta.dy));
            break;
          case _DragHandle.top:
            top = min(_dragStartCropRect.bottom - minSize,
                max(imgBounds.top, _dragStartCropRect.top + delta.dy));
            break;
          case _DragHandle.bottom:
            bottom = max(_dragStartCropRect.top + minSize,
                min(imgBounds.bottom, _dragStartCropRect.bottom + delta.dy));
            break;
          case _DragHandle.left:
            left = min(_dragStartCropRect.right - minSize,
                max(imgBounds.left, _dragStartCropRect.left + delta.dx));
            break;
          case _DragHandle.right:
            right = max(_dragStartCropRect.left + minSize,
                min(imgBounds.right, _dragStartCropRect.right + delta.dx));
            break;
          default:
            break;
        }

        // Apply aspect ratio if locked
        if (_selectedAspectRatio != null) {
          double w = right - left;
          double h = w / _selectedAspectRatio!;

          if (top + h > imgBounds.bottom) {
            h = imgBounds.bottom - top;
            w = h * _selectedAspectRatio!;
          }
          if (left + w > imgBounds.right) {
            w = imgBounds.right - left;
            h = w / _selectedAspectRatio!;
          }

          right = left + max(minSize, w);
          bottom = top + max(minSize, h);
        }

        _cropRect = Rect.fromLTRB(left, top, right, bottom);
      }
    });
  }

  void _onPointerUp(PointerUpEvent e) {
    _activeHandle = _DragHandle.none;
  }

  void _handleDone() {
    if (_isProcessing) return;

    final Size vpSize = _viewportSize ??
        Size(
          min(MediaQuery.of(context).size.width * 0.9, 720.0),
          min(MediaQuery.of(context).size.height * 0.88, 620.0) - 130,
        );

    final imgBounds = _calculateImageBounds(vpSize);
    _onDonePressed(imgBounds);
  }

  Future<void> _onDonePressed(Rect imgBounds) async {
    if (_isProcessing) return;

    final cropRect = _cropRect ?? _calculateDefaultCropRect(imgBounds.size);

    setState(() => _isProcessing = true);

    // Yield to the event loop so Flutter paints the circle processing indicator
    await Future.delayed(const Duration(milliseconds: 60));
    if (!mounted) return;

    try {
      final normLeft =
          ((cropRect.left - imgBounds.left) / imgBounds.width).clamp(0.0, 1.0);
      final normTop =
          ((cropRect.top - imgBounds.top) / imgBounds.height).clamp(0.0, 1.0);
      final normWidth =
          (cropRect.width / imgBounds.width).clamp(0.0, 1.0 - normLeft);
      final normHeight =
          (cropRect.height / imgBounds.height).clamp(0.0, 1.0 - normTop);

      final params = CropParameters(
        imageBytes: widget.imageBytes,
        cropLeftNorm: normLeft,
        cropTopNorm: normTop,
        cropWidthNorm: normWidth,
        cropHeightNorm: normHeight,
        rotationAngle: _rotationAngle,
      );

      final croppedBytes = kIsWeb
          ? _performCropTask(params)
          : await compute(_performCropTask, params);

      if (!mounted) return;

      if (croppedBytes != null) {
        // Stop tickers before dismissing to prevent Flutter Web scheduler assertion
        setState(() => _isProcessing = false);

        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            Navigator.of(context, rootNavigator: true).pop(croppedBytes);
          }
        });
        return;
      } else {
        setState(() => _isProcessing = false);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Failed to crop image. Please try again."),
            backgroundColor: Colors.redAccent,
          ),
        );
      }
    } catch (e) {
      debugPrint("Crop error: $e");
      if (mounted) {
        setState(() => _isProcessing = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Error: $e"),
            backgroundColor: Colors.redAccent,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final isMobile = screenSize.width < 600;

    final dialogWidth =
        isMobile ? screenSize.width - 24 : min(screenSize.width * 0.9, 720.0);
    final dialogHeight =
        isMobile ? screenSize.height - 36 : min(screenSize.height * 0.88, 620.0);

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.symmetric(
        horizontal: isMobile ? 12 : 24,
        vertical: isMobile ? 16 : 24,
      ),
      child: Center(
        child: Container(
          width: dialogWidth,
          height: dialogHeight,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: const Color(0xFF0F172A),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.45),
                blurRadius: 30,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Stack(
            children: [
              Column(
                children: [
              // 1. Header (Title, Subtitle, Reset, Done, and Close button)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 12,
                ),
                decoration: const BoxDecoration(
                  color: Color(0xFF1E293B),
                  border: Border(
                    bottom: BorderSide(color: Color(0xFF334155), width: 1),
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            widget.imageName != null &&
                                    widget.imageName!.isNotEmpty
                                ? "Crop ${widget.imageName}"
                                : "Crop & Adjust Image",
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 2),
                          const Text(
                            "Adjust crop area, zoom, and rotate",
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w400,
                              color: Color(0xFF94A3B8),
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(
                        Icons.refresh_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                      tooltip: "Reset All",
                      onPressed: _isProcessing
                          ? null
                          : () {
                              if (_viewportSize != null) {
                                _resetCrop(_viewportSize!);
                              }
                            },
                    ),
                    const SizedBox(width: 4),
                    // Done button with circular processing indicator
                    ElevatedButton(
                      onPressed: _isProcessing ? null : _handleDone,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0077D7),
                        disabledBackgroundColor:
                            const Color(0xFF0077D7).withValues(alpha: 0.7),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                      ),
                      child: _isProcessing
                          ? const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                SizedBox(
                                  width: 14,
                                  height: 14,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 2,
                                  ),
                                ),
                                SizedBox(width: 8),
                                Text(
                                  "Saving...",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            )
                          : const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.check_rounded,
                                  size: 16,
                                  color: Colors.white,
                                ),
                                SizedBox(width: 6),
                                Text(
                                  "Done",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                    ),
                    const SizedBox(width: 8),
                    InkWell(
                      onTap: _isProcessing
                          ? null
                          : () => Navigator.of(context, rootNavigator: true).pop(null),
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        width: 32,
                        height: 32,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0xFF334155),
                        ),
                        alignment: Alignment.center,
                        child: const Icon(
                          Icons.close_rounded,
                          size: 16,
                          color: Colors.white70,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // 2. Viewport
              Expanded(
                child: !_isImageLoaded
                    ? const Center(
                        child:
                            CircularProgressIndicator(color: Color(0xFF0077D7)),
                      )
                    : LayoutBuilder(
                        builder: (context, constraints) {
                          final viewportSize =
                              Size(constraints.maxWidth, constraints.maxHeight);
                          _viewportSize = viewportSize;
                          final imgBounds = _calculateImageBounds(viewportSize);

                          final activeCropRect = _cropRect ??
                              _calculateDefaultCropRect(viewportSize);
                          _cropRect = activeCropRect;

                          return Listener(
                            onPointerDown: (e) => _onPointerDown(e, imgBounds),
                            onPointerMove: (e) => _onPointerMove(e, imgBounds),
                            onPointerUp: _onPointerUp,
                            child: Stack(
                              children: [
                                Positioned(
                                  left: imgBounds.left,
                                  top: imgBounds.top,
                                  width: imgBounds.width,
                                  height: imgBounds.height,
                                  child: RotatedBox(
                                    quarterTurns: _rotationAngle ~/ 90,
                                    child: Image.memory(
                                      widget.imageBytes,
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                ),
                                if (_cropRect != null)
                                  Positioned.fill(
                                    child: CustomPaint(
                                      painter: _CropOverlayPainter(
                                        cropRect: _cropRect!,
                                        imageRect: imgBounds,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          );
                        },
                      ),
              ),

              // 3. Bottom Controls
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                decoration: const BoxDecoration(
                  color: Color(0xFF1E293B),
                  border: Border(
                    top: BorderSide(color: Color(0xFF334155), width: 1),
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _buildAspectChip(
                            label: "Free",
                            ratio: null,
                            onTap: () {
                              if (_viewportSize != null) {
                                _setAspectRatio(null, "Free", _viewportSize!);
                              }
                            },
                          ),
                          const SizedBox(width: 8),
                          _buildAspectChip(
                            label: "1:1",
                            ratio: 1.0,
                            onTap: () {
                              if (_viewportSize != null) {
                                _setAspectRatio(1.0, "1:1", _viewportSize!);
                              }
                            },
                          ),
                          const SizedBox(width: 8),
                          _buildAspectChip(
                            label: "4:3",
                            ratio: 4.0 / 3.0,
                            onTap: () {
                              if (_viewportSize != null) {
                                _setAspectRatio(
                                    4.0 / 3.0, "4:3", _viewportSize!);
                              }
                            },
                          ),
                          const SizedBox(width: 8),
                          _buildAspectChip(
                            label: "16:9",
                            ratio: 16.0 / 9.0,
                            onTap: () {
                              if (_viewportSize != null) {
                                _setAspectRatio(
                                    16.0 / 9.0, "16:9", _viewportSize!);
                              }
                            },
                          ),
                          const SizedBox(width: 14),
                          OutlinedButton.icon(
                            onPressed: () {
                              if (_viewportSize != null) {
                                _rotateClockwise(_viewportSize!);
                              }
                            },
                            icon: const Icon(
                              Icons.rotate_right_rounded,
                              size: 16,
                              color: Colors.white,
                            ),
                            label: const Text(
                              "Rotate 90°",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(color: Color(0xFF334155)),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 8,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        IconButton(
                          icon: const Icon(
                            Icons.zoom_out,
                            color: Colors.white,
                            size: 20,
                          ),
                          tooltip: "Zoom Out",
                          onPressed: () {
                            setState(() {
                              _zoomLevel = max(1.0, _zoomLevel - 0.2);
                            });
                          },
                        ),
                        Expanded(
                          child: SliderTheme(
                            data: SliderTheme.of(context).copyWith(
                              activeTrackColor: const Color(0xFF0077D7),
                              inactiveTrackColor: const Color(0xFF334155),
                              thumbColor: Colors.white,
                              overlayColor:
                                  const Color(0xFF0077D7).withValues(alpha: 0.2),
                              trackHeight: 3,
                              thumbShape: const RoundSliderThumbShape(
                                enabledThumbRadius: 7,
                              ),
                            ),
                            child: Slider(
                              value: _zoomLevel,
                              min: 1.0,
                              max: 3.0,
                              onChanged: (val) {
                                setState(() {
                                  _zoomLevel = val;
                                });
                              },
                            ),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(
                            Icons.zoom_in,
                            color: Colors.white,
                            size: 20,
                          ),
                          tooltip: "Zoom In",
                          onPressed: () {
                            setState(() {
                              _zoomLevel = min(3.0, _zoomLevel + 0.2);
                            });
                          },
                        ),
                        const SizedBox(width: 4),
                        Text(
                          "${_zoomLevel.toStringAsFixed(1)}x",
                          style: const TextStyle(
                            color: Color(0xFF94A3B8),
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),

          // Full Dialog Circle Processing Overlay
          if (_isProcessing)
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.65),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 28,
                      vertical: 22,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1E293B),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: const Color(0xFF334155),
                        width: 1,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.45),
                          blurRadius: 24,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: const Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(
                          width: 38,
                          height: 38,
                          child: CircularProgressIndicator(
                            color: Color(0xFF0077D7),
                            strokeWidth: 3.2,
                          ),
                        ),
                        SizedBox(height: 14),
                        Text(
                          "Cropping image...",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          "Please wait while processing completes",
                          style: TextStyle(
                            color: Color(0xFF94A3B8),
                            fontSize: 11,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
        ),
      ),
    );
  }

  Widget _buildAspectChip({
    required String label,
    required double? ratio,
    required VoidCallback onTap,
  }) {
    final isSelected = _aspectRatioLabel == label;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF0077D7) : const Color(0xFF334155),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}

/// Custom painter for dimmed outside mask, white crop border, 3x3 grid, and L-shaped handles.
class _CropOverlayPainter extends CustomPainter {
  final Rect cropRect;
  final Rect imageRect;

  _CropOverlayPainter({
    required this.cropRect,
    required this.imageRect,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final viewportRect = Rect.fromLTWH(0, 0, size.width, size.height);

    // 1. Dimmed mask outside cropRect
    final dimPaint = Paint()
      ..color = Colors.black.withValues(alpha: 0.65)
      ..style = PaintingStyle.fill;

    final path = Path()
      ..addRect(viewportRect)
      ..addRect(cropRect)
      ..fillType = PathFillType.evenOdd;
    canvas.drawPath(path, dimPaint);

    // 2. White crop border
    final borderPaint = Paint()
      ..color = Colors.white
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke;
    canvas.drawRect(cropRect, borderPaint);

    // 3. Rule of thirds grid lines
    final gridPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.35)
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    final stepX = cropRect.width / 3.0;
    final stepY = cropRect.height / 3.0;

    canvas.drawLine(
      Offset(cropRect.left + stepX, cropRect.top),
      Offset(cropRect.left + stepX, cropRect.bottom),
      gridPaint,
    );
    canvas.drawLine(
      Offset(cropRect.left + stepX * 2, cropRect.top),
      Offset(cropRect.left + stepX * 2, cropRect.bottom),
      gridPaint,
    );
    canvas.drawLine(
      Offset(cropRect.left, cropRect.top + stepY),
      Offset(cropRect.right, cropRect.top + stepY),
      gridPaint,
    );
    canvas.drawLine(
      Offset(cropRect.left, cropRect.top + stepY * 2),
      Offset(cropRect.right, cropRect.top + stepY * 2),
      gridPaint,
    );

    // 4. L-shaped Corner Handles
    final handlePaint = Paint()
      ..color = const Color(0xFF0077D7)
      ..strokeWidth = 4.0
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final handleLength = min(22.0, min(cropRect.width, cropRect.height) / 3);

    // Top-Left
    canvas.drawLine(
      Offset(cropRect.left, cropRect.top + handleLength),
      Offset(cropRect.left, cropRect.top),
      handlePaint,
    );
    canvas.drawLine(
      Offset(cropRect.left, cropRect.top),
      Offset(cropRect.left + handleLength, cropRect.top),
      handlePaint,
    );

    // Top-Right
    canvas.drawLine(
      Offset(cropRect.right - handleLength, cropRect.top),
      Offset(cropRect.right, cropRect.top),
      handlePaint,
    );
    canvas.drawLine(
      Offset(cropRect.right, cropRect.top),
      Offset(cropRect.right, cropRect.top + handleLength),
      handlePaint,
    );

    // Bottom-Left
    canvas.drawLine(
      Offset(cropRect.left, cropRect.bottom - handleLength),
      Offset(cropRect.left, cropRect.bottom),
      handlePaint,
    );
    canvas.drawLine(
      Offset(cropRect.left, cropRect.bottom),
      Offset(cropRect.left + handleLength, cropRect.bottom),
      handlePaint,
    );

    // Bottom-Right
    canvas.drawLine(
      Offset(cropRect.right - handleLength, cropRect.bottom),
      Offset(cropRect.right, cropRect.bottom),
      handlePaint,
    );
    canvas.drawLine(
      Offset(cropRect.right, cropRect.bottom),
      Offset(cropRect.right, cropRect.bottom - handleLength),
      handlePaint,
    );

    // 5. Mid Edge Handles
    final edgePaint = Paint()
      ..color = Colors.white
      ..strokeWidth = 3.5
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final edgeLength = min(16.0, min(cropRect.width, cropRect.height) / 4);

    canvas.drawLine(
      Offset(cropRect.center.dx - edgeLength, cropRect.top),
      Offset(cropRect.center.dx + edgeLength, cropRect.top),
      edgePaint,
    );
    canvas.drawLine(
      Offset(cropRect.center.dx - edgeLength, cropRect.bottom),
      Offset(cropRect.center.dx + edgeLength, cropRect.bottom),
      edgePaint,
    );
    canvas.drawLine(
      Offset(cropRect.left, cropRect.center.dy - edgeLength),
      Offset(cropRect.left, cropRect.center.dy + edgeLength),
      edgePaint,
    );
    canvas.drawLine(
      Offset(cropRect.right, cropRect.center.dy - edgeLength),
      Offset(cropRect.right, cropRect.center.dy + edgeLength),
      edgePaint,
    );
  }

  @override
  bool shouldRepaint(covariant _CropOverlayPainter oldDelegate) {
    return oldDelegate.cropRect != cropRect ||
        oldDelegate.imageRect != imageRect;
  }
}
