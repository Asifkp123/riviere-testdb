import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import '../../../fleet_manager/checklist/models/fleet_checklist_model.dart';

/// Card widget matching the pre-trip checklist UI.
/// Layout:
/// - Circular number badge + Title
/// - Centered reference photo (if provided)
/// - Description text
/// - Pass / Fail toggle buttons
/// - Expandable defect details (if Fail is chosen)
class ChecklistItemCardWidget extends StatelessWidget {
  final FleetChecklistModel item;
  final int index;
  final String? status; // 'Pass', 'Fail', or null
  final ValueChanged<String> onStatusChanged;
  final TextEditingController defectNoteController;
  final String? noteError;
  final ValueChanged<String>? onNoteChanged;
  final XFile? defectPhoto;
  final bool isUploadingPhoto;
  final bool isPhotoUploaded;
  final String? uploadError;
  final VoidCallback onAddPhoto;
  final VoidCallback onRemovePhoto;
  final VoidCallback? onRetryPhoto;
  final ValueChanged<String> onViewPhoto;

  const ChecklistItemCardWidget({
    super.key,
    required this.item,
    required this.index,
    required this.status,
    required this.onStatusChanged,
    required this.defectNoteController,
    this.noteError,
    this.onNoteChanged,
    required this.defectPhoto,
    this.isUploadingPhoto = false,
    this.isPhotoUploaded = false,
    this.uploadError,
    required this.onAddPhoto,
    required this.onRemovePhoto,
    this.onRetryPhoto,
    required this.onViewPhoto,
  });

  bool get isPassed => status == 'Pass';
  bool get isFailed => status == 'Fail';

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xffE2E8F0),
          width: 1.0,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Header Row: Number circle badge + Title
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Number Circle Badge
                Container(
                  width: 26,
                  height: 26,
                  decoration: const BoxDecoration(
                    color: Color(0xffF1F5F9),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      '${index + 1}',
                      style: GoogleFonts.poppins(
                        fontSize: font12,
                        fontWeight: wt600,
                        color: const Color(0xff334155),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),

                // Title
                Expanded(
                  child: Text(
                    item.title,
                    style: GoogleFonts.poppins(
                      fontSize: font14,
                      fontWeight: wt600,
                      color: const Color(0xff0F172A),
                      height: 1.3,
                    ),
                  ),
                ),
              ],
            ),

            // 2. Reference Image (Centered)
            if (item.photo.isNotEmpty) ...[
              const SizedBox(height: 12),
              Center(
                child: GestureDetector(
                  onTap: () => onViewPhoto(item.photo),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      item.photo,
                      height: 110,
                      fit: BoxFit.contain,
                      loadingBuilder: (context, child, progress) {
                        if (progress == null) return child;
                        return Container(
                          height: 110,
                          color: const Color(0xffF8FAFC),
                          child: const Center(
                            child: SizedBox(
                              width: 24,
                              height: 24,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor:
                                    AlwaysStoppedAnimation<Color>(blue4E9E),
                              ),
                            ),
                          ),
                        );
                      },
                      errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                    ),
                  ),
                ),
              ),
            ],

            // 3. Description
            if (item.description.isNotEmpty) ...[
              const SizedBox(height: 10),
              Text(
                item.description,
                style: GoogleFonts.poppins(
                  fontSize: font12,
                  fontWeight: wt400,
                  color: const Color(0xff64748B),
                  height: 1.4,
                ),
              ),
            ],

            const SizedBox(height: 14),

            // 4. Pass / Fail Selection Buttons
            Row(
              children: [
                // Pass Button
                Expanded(
                  child: SizedBox(
                    height: 42,
                    child: OutlinedButton(
                      onPressed: () => onStatusChanged('Pass'),
                      style: OutlinedButton.styleFrom(
                        backgroundColor: isPassed
                            ? const Color(0xff10B981)
                            : whiteFFFF,
                        foregroundColor: isPassed
                            ? whiteFFFF
                            : const Color(0xff334155),
                        side: BorderSide(
                          color: isPassed
                              ? const Color(0xff10B981)
                              : const Color(0xffE2E8F0),
                          width: 1.0,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding: EdgeInsets.zero,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            isPassed
                                ? Icons.check_circle
                                : Icons.check_circle_outline,
                            size: 18,
                            color: isPassed
                                ? whiteFFFF
                                : const Color(0xff475569),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Pass',
                            style: GoogleFonts.poppins(
                              fontSize: font13,
                              fontWeight: isPassed ? wt600 : wt500,
                              color: isPassed
                                  ? whiteFFFF
                                  : const Color(0xff334155),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),

                // Fail Button
                Expanded(
                  child: SizedBox(
                    height: 42,
                    child: OutlinedButton(
                      onPressed: () => onStatusChanged('Fail'),
                      style: OutlinedButton.styleFrom(
                        backgroundColor: isFailed
                            ? const Color(0xffEF4444)
                            : whiteFFFF,
                        foregroundColor: isFailed
                            ? whiteFFFF
                            : const Color(0xff334155),
                        side: BorderSide(
                          color: isFailed
                              ? const Color(0xffEF4444)
                              : const Color(0xffE2E8F0),
                          width: 1.0,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding: EdgeInsets.zero,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            isFailed
                                ? Icons.warning_rounded
                                : Icons.warning_amber_rounded,
                            size: 18,
                            color: isFailed
                                ? whiteFFFF
                                : const Color(0xff475569),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Fail',
                            style: GoogleFonts.poppins(
                              fontSize: font13,
                              fontWeight: isFailed ? wt600 : wt500,
                              color: isFailed
                                  ? whiteFFFF
                                  : const Color(0xff334155),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),

            // 5. Defect details section (shown only when status == 'Fail')
            if (isFailed) ...[
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xffFEF2F2),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: const Color(0xffFECACA),
                    width: 1,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.warning_amber_rounded,
                          size: 16,
                          color: Color(0xffDC2626),
                        ),
                        const SizedBox(width: 6),
                        RichText(
                          text: TextSpan(
                            style: GoogleFonts.poppins(
                              fontSize: font12,
                              fontWeight: wt600,
                              color: const Color(0xff991B1B),
                            ),
                            children: [
                              const TextSpan(text: 'Defect Details '),
                              TextSpan(
                                text: '*',
                                style: GoogleFonts.poppins(
                                  fontSize: font13,
                                  fontWeight: wt700,
                                  color: const Color(0xffDC2626),
                                ),
                              ),
                              
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),

                    // Defect Note Input
                    TextFormField(
                      controller: defectNoteController,
                      maxLines: 2,
                      onChanged: onNoteChanged,
                      style: GoogleFonts.poppins(
                        fontSize: font13,
                        fontWeight: wt400,
                        color: black1111,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Describe defect or issue (Required)...',
                        hintStyle: GoogleFonts.poppins(
                          fontSize: font12,
                          color: grey9F9F,
                        ),
                        errorText: noteError,
                        errorStyle: GoogleFonts.poppins(
                          fontSize: font11,
                          fontWeight: wt500,
                          color: const Color(0xffDC2626),
                        ),
                        filled: true,
                        fillColor: whiteFFFF,
                        contentPadding: const EdgeInsets.all(10),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(
                            color: Color(0xffFCA5A5),
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(
                            color: noteError != null
                                ? const Color(0xffDC2626)
                                : const Color(0xffFCA5A5),
                            width: noteError != null ? 1.5 : 1.0,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(
                            color: Color(0xffDC2626),
                            width: 1.5,
                          ),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(
                            color: Color(0xffDC2626),
                            width: 1.5,
                          ),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(
                            color: Color(0xffDC2626),
                            width: 1.5,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),

                    // Defect Photo Picker / Preview
                    if (defectPhoto != null)
                      Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: kIsWeb
                                ? Image.network(
                                    defectPhoto!.path,
                                    width: 56,
                                    height: 56,
                                    fit: BoxFit.cover,
                                  )
                                : Image.file(
                                    File(defectPhoto!.path),
                                    width: 56,
                                    height: 56,
                                    fit: BoxFit.cover,
                                  ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (isUploadingPhoto)
                                  Row(
                                    children: [
                                      const SizedBox(
                                        width: 12,
                                        height: 12,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          valueColor:
                                              AlwaysStoppedAnimation<Color>(
                                                  blue4E9E),
                                        ),
                                      ),
                                      const SizedBox(width: 6),
                                      Text(
                                        'Uploading image...',
                                        style: GoogleFonts.poppins(
                                          fontSize: font12,
                                          fontWeight: wt500,
                                          color: blue4E9E,
                                        ),
                                      ),
                                    ],
                                  )
                                else if (uploadError != null)
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          const Icon(
                                            Icons.error_outline_rounded,
                                            size: 14,
                                            color: Color(0xffDC2626),
                                          ),
                                          const SizedBox(width: 4),
                                          Text(
                                            'Upload failed',
                                            style: GoogleFonts.poppins(
                                              fontSize: font12,
                                              fontWeight: wt600,
                                              color: const Color(0xffDC2626),
                                            ),
                                          ),
                                        ],
                                      ),
                                      if (onRetryPhoto != null)
                                        InkWell(
                                          onTap: onRetryPhoto,
                                          child: Text(
                                            'Tap to retry',
                                            style: GoogleFonts.poppins(
                                              fontSize: font11,
                                              fontWeight: wt500,
                                              color: blue4E9E,
                                              decoration:
                                                  TextDecoration.underline,
                                            ),
                                          ),
                                        ),
                                    ],
                                  )
                                else if (isPhotoUploaded)
                                  Row(
                                    children: [
                                      const Icon(
                                        Icons.check_circle_rounded,
                                        size: 14,
                                        color: Color(0xff059669),
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        'Photo uploaded',
                                        style: GoogleFonts.poppins(
                                          fontSize: font12,
                                          fontWeight: wt500,
                                          color: const Color(0xff059669),
                                        ),
                                      ),
                                    ],
                                  )
                                else
                                  Text(
                                    'Photo attached',
                                    style: GoogleFonts.poppins(
                                      fontSize: font12,
                                      fontWeight: wt500,
                                      color: const Color(0xff991B1B),
                                    ),
                                  ),
                                const SizedBox(height: 2),
                                InkWell(
                                  onTap: isUploadingPhoto ? null : onAddPhoto,
                                  child: Text(
                                    'Change Photo',
                                    style: GoogleFonts.poppins(
                                      fontSize: font11,
                                      fontWeight: wt500,
                                      color: isUploadingPhoto
                                          ? grey9F9F
                                          : blue4E9E,
                                      decoration: isUploadingPhoto
                                          ? TextDecoration.none
                                          : TextDecoration.underline,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            icon: const Icon(
                              Icons.delete_outline,
                              color: Color(0xffDC2626),
                              size: 20,
                            ),
                            onPressed: onRemovePhoto,
                          ),
                        ],
                      )
                    else
                      SizedBox(
                        height: 36,
                        child: OutlinedButton.icon(
                          onPressed: onAddPhoto,
                          icon: const Icon(
                            Icons.camera_alt_outlined,
                            size: 16,
                            color: Color(0xffDC2626),
                          ),
                          label: Text(
                            'Add Defect Photo',
                            style: GoogleFonts.poppins(
                              fontSize: font12,
                              fontWeight: wt500,
                              color: const Color(0xffDC2626),
                            ),
                          ),
                          style: OutlinedButton.styleFrom(
                            backgroundColor: whiteFFFF,
                            side: const BorderSide(
                              color: Color(0xffFCA5A5),
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
