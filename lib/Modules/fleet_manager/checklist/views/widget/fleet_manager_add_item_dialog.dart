import 'dart:io';
import 'package:dotted_border/dotted_border.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'image_crop_screen.dart';

/// Modal dialog matching the design mock for adding or editing a checklist item.
class FleetManagerAddItemDialog extends StatefulWidget {
  final bool isEdit;
  final String? initialHeading;
  final String? initialDescription;
  final String? initialInspectionFrequency;
  final String? initialPhotoUrl;
  final Future<void> Function(
    String heading,
    String description,
    String inspectionFrequency,
    PlatformFile? referenceImage,
    String? existingPhotoUrl,
  ) onAddItem;

  const FleetManagerAddItemDialog({
    super.key,
    this.isEdit = false,
    this.initialHeading,
    this.initialDescription,
    this.initialInspectionFrequency,
    this.initialPhotoUrl,
    required this.onAddItem,
  });

  @override
  State<FleetManagerAddItemDialog> createState() =>
      _FleetManagerAddItemDialogState();
}

class _FleetManagerAddItemDialogState extends State<FleetManagerAddItemDialog> {
  static const List<String> _frequencyOptions = ['Daily', 'Weekly', 'Monthly'];

  late final TextEditingController _headingController;
  late final TextEditingController _descController;
  String? _selectedFrequency;
  PlatformFile? _pickedImage;
  String? _existingPhotoUrl;
  bool _isSubmitting = false;
  String? _headingError;
  String? _descError;
  String? _frequencyError;

  String _resolvePreviewUrl(String url) {
    final trimmed = url.trim();
    if (trimmed.isEmpty) return '';
    if (kIsWeb &&
        trimmed.startsWith('http') &&
        !trimmed.contains('cors-anywhere')) {
      return 'https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/$trimmed';
    }
    return trimmed;
  }

  @override
  void initState() {
    super.initState();
    _headingController =
        TextEditingController(text: widget.initialHeading ?? "");
    _descController =
        TextEditingController(text: widget.initialDescription ?? "");
    _existingPhotoUrl = widget.initialPhotoUrl;
    if (widget.initialInspectionFrequency != null &&
        widget.initialInspectionFrequency!.trim().isNotEmpty) {
      final lower = widget.initialInspectionFrequency!.trim().toLowerCase();
      if (lower == 'weekly') {
        _selectedFrequency = 'Weekly';
      } else if (lower == 'monthly') {
        _selectedFrequency = 'Monthly';
      } else {
        _selectedFrequency = 'Daily';
      }
    } else if (widget.isEdit) {
      _selectedFrequency = 'Daily';
    }
  }

  @override
  void dispose() {
    _headingController.dispose();
    _descController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['png', 'jpg', 'jpeg'],
        withData: true,
      );
      if (result != null && result.files.isNotEmpty) {
        final file = result.files.first;
        Uint8List? bytes = file.bytes;
        if (bytes == null &&
            !kIsWeb &&
            file.path != null &&
            file.path!.isNotEmpty) {
          try {
            bytes = await File(file.path!).readAsBytes();
          } catch (e) {
            debugPrint("Error reading bytes from file path: $e");
          }
        }
        final nonNullBytes = bytes;
        if (nonNullBytes != null && mounted) {
          setState(() {
            _pickedImage = PlatformFile(
              name: file.name,
              size: nonNullBytes.length,
              bytes: nonNullBytes,
              path: kIsWeb ? null : file.path,
            );
          });
        }
      }
    } catch (e) {
      debugPrint("Error picking image: $e");
    }
  }

  Future<void> _openCropScreen() async {
    Uint8List? sourceBytes = _pickedImage?.bytes;

    if (sourceBytes == null &&
        _existingPhotoUrl != null &&
        _existingPhotoUrl!.isNotEmpty) {
      try {
        final res =
            await http.get(Uri.parse(_resolvePreviewUrl(_existingPhotoUrl!)));
        if (res.statusCode == 200) {
          sourceBytes = res.bodyBytes;
        }
      } catch (e) {
        debugPrint("Error downloading existing photo for crop: $e");
      }
    }

    if (sourceBytes == null) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("No image available to crop."),
            backgroundColor: Colors.redAccent,
          ),
        );
      }
      return;
    }

    if (!mounted) return;

    final croppedBytes = await ImageCropScreen.show(
      context,
      imageBytes: sourceBytes,
      imageName: _pickedImage?.name ?? "checklist_item.jpg",
    );

    if (croppedBytes != null && mounted) {
      final String originalName = _pickedImage?.name ?? "checklist_item.jpg";
      final String newName = originalName.startsWith("cropped_")
          ? originalName
          : "cropped_$originalName";

      setState(() {
        _pickedImage = PlatformFile(
          name: newName,
          size: croppedBytes.length,
          bytes: croppedBytes,
          path: kIsWeb ? null : _pickedImage?.path,
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 500;

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.symmetric(
        horizontal: isMobile ? 12 : 20,
        vertical: 24,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Container(
            padding: EdgeInsets.all(isMobile ? 18 : 28),
            decoration: BoxDecoration(
              color: whiteFFFF,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: black0000.withValues(alpha: 0.12),
                  blurRadius: 30,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 1. Header (Title, Subtitle & Circular Close Button)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.isEdit
                                  ? "Edit checklist item"
                                  : "Add Item",
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF111827),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              "Update what drivers need to inspect.",
                              style: TextStyle(
                                fontSize: font12,
                                fontWeight: wt400,
                                color: const Color(0xFF6B7280),
                              ),
                            ),
                          ],
                        ),
                      ),
                      InkWell(
                        onTap: () => Navigator.pop(context),
                        borderRadius: BorderRadius.circular(20),
                        child: Container(
                          width: 34,
                          height: 34,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: const Color(0xFFE5E7EB),
                              width: 1,
                            ),
                          ),
                          alignment: Alignment.center,
                          child: const Icon(
                            Icons.close_rounded,
                            size: 16,
                            color: Color(0xFF6B7280),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // 2. Heading Input Field
                  const Row(
                    children: [
                      Text(
                        "Heading",
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF111827),
                        ),
                      ),
                      SizedBox(width: 4),
                      Text(
                        "*",
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFFEF4444),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _headingController,
                    onChanged: (val) {
                      if (_headingError != null) {
                        setState(() => _headingError = null);
                      }
                    },
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF111827),
                    ),
                    decoration: InputDecoration(
                      hintText: "Enter Heading",
                      errorText: _headingError,
                      hintStyle: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF9CA3AF),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 12,
                      ),
                      filled: true,
                      fillColor: whiteFFFF,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(
                          color: Color(0xFFE5E7EB),
                          width: 1,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(
                          color: Color(0xFFE5E7EB),
                          width: 1,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(
                          color: Color(0xFF0077D7),
                          width: 1.5,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  // 3. Description Input Field
                  const Row(
                    children: [
                      Text(
                        "Description",
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF111827),
                        ),
                      ),
                      SizedBox(width: 4),
                      Text(
                        "*",
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFFEF4444),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _descController,
                    maxLines: 3,
                    onChanged: (val) {
                      if (_descError != null) {
                        setState(() => _descError = null);
                      }
                    },
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF111827),
                    ),
                    decoration: InputDecoration(
                      hintText: "Enter Description",
                      errorText: _descError,
                      hintStyle: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF9CA3AF),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 12,
                      ),
                      filled: true,
                      fillColor: whiteFFFF,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(
                          color: Color(0xFFE5E7EB),
                          width: 1,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(
                          color: Color(0xFFE5E7EB),
                          width: 1,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(
                          color: Color(0xFF0077D7),
                          width: 1.5,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    "Keep instructions short and easy to understand.",
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w400,
                      color: Color(0xFF9CA3AF),
                    ),
                  ),

                  const SizedBox(height: 18),

                  // 3b. Inspection Frequency (Required Row Container: Daily, Weekly, Monthly)
                  const Row(
                    children: [
                      Text(
                        "Inspection Frequency",
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF111827),
                        ),
                      ),
                      SizedBox(width: 4),
                      Text(
                        "*",
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFFEF4444),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: _frequencyOptions.asMap().entries.map((entry) {
                      final idx = entry.key;
                      final freq = entry.value;
                      final isSelected = _selectedFrequency == freq;
                      return Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(
                            right: idx < _frequencyOptions.length - 1 ? 8 : 0,
                          ),
                          child: InkWell(
                            onTap: () {
                              setState(() {
                                _selectedFrequency = freq;
                                _frequencyError = null;
                              });
                            },
                            borderRadius: BorderRadius.circular(10),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                vertical: 11,
                                horizontal: 8,
                              ),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? const Color(0xFFEBF4FC)
                                    : whiteFFFF,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: _frequencyError != null
                                      ? const Color(0xFFEF4444)
                                      : (isSelected
                                          ? const Color(0xFF0077D7)
                                          : const Color(0xFFE5E7EB)),
                                  width: isSelected ? 1.5 : 1,
                                ),
                              ),
                              alignment: Alignment.center,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    isSelected
                                        ? Icons.radio_button_checked
                                        : Icons.radio_button_unchecked,
                                    size: 15,
                                    color: isSelected
                                        ? const Color(0xFF0077D7)
                                        : const Color(0xFF9CA3AF),
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    freq,
                                    style: TextStyle(
                                      fontSize: 12.5,
                                      fontWeight: isSelected
                                          ? FontWeight.w600
                                          : FontWeight.w500,
                                      color: isSelected
                                          ? const Color(0xFF0077D7)
                                          : const Color(0xFF374151),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  if (_frequencyError != null) ...[
                    const SizedBox(height: 6),
                    Text(
                      _frequencyError!,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFFDC2626),
                      ),
                    ),
                  ],

                  const SizedBox(height: 18),

                  // 4. Reference image upload
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Reference image",
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF111827),
                        ),
                      ),
                      Text(
                        "Optional",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: Color(0xFF9CA3AF),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  if (_pickedImage != null)
                    // 2. Display the selected image in the image preview widget
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: const Color(0xFFF3F4F6),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: const Color(0xFFE5E7EB),
                            width: 1.2,
                          ),
                        ),
                        child: Stack(
                          children: [
                            ConstrainedBox(
                              constraints: const BoxConstraints(
                                maxHeight: 220,
                                minHeight: 140,
                              ),
                              child: Container(
                                width: double.infinity,
                                alignment: Alignment.center,
                                color: const Color(0xFFF9FAFB),
                                child: _pickedImage!.bytes != null
                                    ? Image.memory(
                                        _pickedImage!.bytes!,
                                        width: double.infinity,
                                        height: 200,
                                        fit: BoxFit.cover,
                                      )
                                    : const Icon(
                                        Icons.broken_image,
                                        size: 40,
                                        color: Color(0xFF9CA3AF),
                                      ),
                              ),
                            ),

                            // Top gradient shadow for button contrast
                            Positioned(
                              top: 0,
                              left: 0,
                              right: 0,
                              height: 56,
                              child: Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Colors.black.withValues(alpha: 0.6),
                                      Colors.transparent,
                                    ],
                                  ),
                                ),
                              ),
                            ),

                            // 3. Show a Crop IconButton over the selected image
                            Positioned(
                              top: 10,
                              right: 10,
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Material(
                                    color: Colors.black.withValues(alpha: 0.65),
                                    shape: const CircleBorder(),
                                    child: Tooltip(
                                      message: "Crop and adjust image",
                                      child: InkWell(
                                        borderRadius: BorderRadius.circular(20),
                                        onTap: _openCropScreen,
                                        child: const Padding(
                                          padding: EdgeInsets.all(7.0),
                                          child: Icon(
                                            Icons.crop,
                                            color: Colors.white,
                                            size: 18,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Material(
                                    color: Colors.black.withValues(alpha: 0.65),
                                    shape: const CircleBorder(),
                                    child: Tooltip(
                                      message: "Remove image",
                                      child: InkWell(
                                        borderRadius: BorderRadius.circular(20),
                                        onTap: () {
                                          setState(() {
                                            _pickedImage = null;
                                          });
                                        },
                                        child: const Padding(
                                          padding: EdgeInsets.all(7.0),
                                          child: Icon(
                                            Icons.close_rounded,
                                            color: Colors.white,
                                            size: 18,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // Bottom file badge with quick Crop & Change triggers
                            Positioned(
                              bottom: 8,
                              left: 8,
                              right: 8,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.black.withValues(alpha: 0.72),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Row(
                                  children: [
                                    const Icon(
                                      Icons.check_circle_rounded,
                                      size: 14,
                                      color: Color(0xFF10B981),
                                    ),
                                    const SizedBox(width: 6),
                                    Expanded(
                                      child: Text(
                                        _pickedImage!.name,
                                        style: const TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w500,
                                          color: Colors.white,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    InkWell(
                                      onTap: _openCropScreen,
                                      child: const Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            Icons.crop,
                                            size: 12,
                                            color: Color(0xFF60A5FA),
                                          ),
                                          SizedBox(width: 3),
                                          Text(
                                            "Crop",
                                            style: TextStyle(
                                              fontSize: 11,
                                              fontWeight: FontWeight.w600,
                                              color: Color(0xFF60A5FA),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    InkWell(
                                      onTap: _pickImage,
                                      child: const Text(
                                        "Change",
                                        style: TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.white70,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  else if (_existingPhotoUrl != null &&
                      _existingPhotoUrl!.isNotEmpty)
                    // Existing image preview with Crop and Remove options
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: const Color(0xFFF3F4F6),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: const Color(0xFFE5E7EB),
                            width: 1.2,
                          ),
                        ),
                        child: Stack(
                          children: [
                            ConstrainedBox(
                              constraints: const BoxConstraints(
                                maxHeight: 220,
                                minHeight: 140,
                              ),
                              child: Container(
                                width: double.infinity,
                                alignment: Alignment.center,
                                color: const Color(0xFFF9FAFB),
                                child: Image.network(
                                  _resolvePreviewUrl(_existingPhotoUrl!),
                                  width: double.infinity,
                                  height: 200,
                                  fit: BoxFit.cover,
                                  errorBuilder: (c, e, s) => Image.network(
                                    _existingPhotoUrl!,
                                    width: double.infinity,
                                    height: 200,
                                    fit: BoxFit.cover,
                                    errorBuilder: (c, e, s) => const Icon(
                                      Icons.broken_image,
                                      size: 40,
                                      color: Color(0xFF9CA3AF),
                                    ),
                                  ),
                                ),
                              ),
                            ),

                            // Top gradient shadow
                            Positioned(
                              top: 0,
                              left: 0,
                              right: 0,
                              height: 56,
                              child: Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Colors.black.withValues(alpha: 0.6),
                                      Colors.transparent,
                                    ],
                                  ),
                                ),
                              ),
                            ),

                            // Crop & Remove IconButtons
                            Positioned(
                              top: 10,
                              right: 10,
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Material(
                                    color: Colors.black.withValues(alpha: 0.65),
                                    shape: const CircleBorder(),
                                    child: Tooltip(
                                      message: "Crop and adjust image",
                                      child: InkWell(
                                        borderRadius: BorderRadius.circular(20),
                                        onTap: _openCropScreen,
                                        child: const Padding(
                                          padding: EdgeInsets.all(7.0),
                                          child: Icon(
                                            Icons.crop,
                                            color: Colors.white,
                                            size: 18,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Material(
                                    color: Colors.black.withValues(alpha: 0.65),
                                    shape: const CircleBorder(),
                                    child: Tooltip(
                                      message: "Remove image",
                                      child: InkWell(
                                        borderRadius: BorderRadius.circular(20),
                                        onTap: () {
                                          setState(() {
                                            _existingPhotoUrl = null;
                                          });
                                        },
                                        child: const Padding(
                                          padding: EdgeInsets.all(7.0),
                                          child: Icon(
                                            Icons.close_rounded,
                                            color: Colors.white,
                                            size: 18,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // Bottom badge
                            Positioned(
                              bottom: 8,
                              left: 8,
                              right: 8,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.black.withValues(alpha: 0.72),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Row(
                                  children: [
                                    const Expanded(
                                      child: Text(
                                        "Current reference image",
                                        style: TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w500,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                    InkWell(
                                      onTap: _openCropScreen,
                                      child: const Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            Icons.crop,
                                            size: 12,
                                            color: Color(0xFF60A5FA),
                                          ),
                                          SizedBox(width: 3),
                                          Text(
                                            "Crop",
                                            style: TextStyle(
                                              fontSize: 11,
                                              fontWeight: FontWeight.w600,
                                              color: Color(0xFF60A5FA),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    InkWell(
                                      onTap: _pickImage,
                                      child: const Text(
                                        "Replace",
                                        style: TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.white70,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  else
                    // 1. Click Upload Image button to select image from device
                    InkWell(
                      onTap: _pickImage,
                      borderRadius: BorderRadius.circular(12),
                      child: DottedBorder(
                        color: const Color(0xFFCBD5E1),
                        strokeWidth: 1.2,
                        dashPattern: const [5, 4],
                        borderType: BorderType.RRect,
                        radius: const Radius.circular(12),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                            vertical: 22,
                            horizontal: 16,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF9FAFB),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.cloud_upload_outlined,
                                size: 36,
                                color: Color(0xFF0077D7),
                              ),
                              const SizedBox(height: 8),
                              RichText(
                                textAlign: TextAlign.center,
                                text: const TextSpan(
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                    color: Color(0xFF374151),
                                  ),
                                  children: [
                                    TextSpan(text: "Drop an image here, or "),
                                    TextSpan(
                                      text: "browse",
                                      style: TextStyle(
                                        color: Color(0xFF0077D7),
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 4),
                              const Text(
                                "PNG, JPG, or JPEG up to 5 MB",
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xFF9CA3AF),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                  const SizedBox(height: 24),

                  // 5. Actions (Cancel & Add Item)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(
                            color: Color(0xFFE5E7EB),
                            width: 1,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 22,
                            vertical: 11,
                          ),
                          backgroundColor: whiteFFFF,
                        ),
                        child: const Text(
                          "Cancel",
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF374151),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      ElevatedButton(
                        onPressed: _isSubmitting
                            ? null
                            : () async {
                                final heading = _headingController.text.trim();
                                final desc = _descController.text.trim();
                                bool hasError = false;

                                if (heading.isEmpty) {
                                  _headingError = "Heading is required";
                                  hasError = true;
                                } else {
                                  _headingError = null;
                                }

                                if (desc.isEmpty) {
                                  _descError = "Description is required";
                                  hasError = true;
                                } else {
                                  _descError = null;
                                }

                                if (_selectedFrequency == null ||
                                    _selectedFrequency!.isEmpty) {
                                  _frequencyError =
                                      "Inspection frequency is required";
                                  hasError = true;
                                } else {
                                  _frequencyError = null;
                                }

                                if (hasError) {
                                  setState(() {});
                                  return;
                                }

                                setState(() => _isSubmitting = true);
                                try {
                                  await widget.onAddItem(
                                    heading,
                                    desc,
                                    _selectedFrequency!,
                                    _pickedImage,
                                    _existingPhotoUrl,
                                  );
                                  if (context.mounted) {
                                    Navigator.pop(context);
                                  }
                                } catch (e) {
                                  debugPrint("Error in onAddItem: $e");
                                } finally {
                                  if (mounted) {
                                    setState(() => _isSubmitting = false);
                                  }
                                }
                              },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF0077D7),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 11,
                          ),
                        ),
                        child: _isSubmitting
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            : Text(
                                widget.isEdit ? "Save changes" : "Add Item",
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
