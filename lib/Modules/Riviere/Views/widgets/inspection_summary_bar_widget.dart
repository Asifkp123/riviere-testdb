import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';

/// Bottom sticky action bar with inspection stats and submit button.
class InspectionSummaryBarWidget extends StatelessWidget {
  final int totalItems;
  final int passedCount;
  final int failedCount;
  final bool isSubmitting;
  final bool isUploading;
  final VoidCallback onSubmit;

  const InspectionSummaryBarWidget({
    super.key,
    required this.totalItems,
    required this.passedCount,
    required this.failedCount,
    required this.isSubmitting,
    this.isUploading = false,
    required this.onSubmit,
  });

  int get completedCount => passedCount + failedCount;
  bool get isAllAnswered => totalItems > 0 && completedCount >= totalItems;
  double get progress => totalItems > 0 ? (completedCount / totalItems) : 0.0;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: whiteFFFF,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
        border: const Border(
          top: BorderSide(color: Color(0xffE2E8F0), width: 1),
        ),
      ),
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 12,
        bottom: 12 + MediaQuery.of(context).padding.bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Progress line
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: progress.clamp(0.0, 1.0),
              minHeight: 4,
              backgroundColor: const Color(0xffE2E8F0),
              valueColor: AlwaysStoppedAnimation<Color>(
                isAllAnswered ? const Color(0xff10B981) : blue4E9E,
              ),
            ),
          ),
          const SizedBox(height: 10),

          // Stats and Submit row
          Row(
            children: [
              // Passed Pill
              _buildStatPill(
                label: 'Pass',
                count: passedCount,
                color: const Color(0xff059669),
                bgColor: const Color(0xffECFDF5),
                icon: Icons.check_circle_outline,
              ),
              const SizedBox(width: 8),

              // Failed Pill
              _buildStatPill(
                label: 'Fail',
                count: failedCount,
                color: const Color(0xffDC2626),
                bgColor: const Color(0xffFEF2F2),
                icon: Icons.cancel_outlined,
              ),
              const SizedBox(width: 8),

              // Total/Pending Counter
              Text(
                '$completedCount/$totalItems',
                style: GoogleFonts.poppins(
                  fontSize: font12,
                  fontWeight: wt600,
                  color: isAllAnswered ? const Color(0xff10B981) : grey5A5A,
                ),
              ),

              const Spacer(),

              // Submit Button
              SizedBox(
                height: 44,
                child: ElevatedButton(
                  onPressed: isSubmitting || isUploading || !isAllAnswered
                      ? null
                      : onSubmit,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: blue4E9E,
                    disabledBackgroundColor: const Color(0xff94A3B8),
                    foregroundColor: whiteFFFF,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: isSubmitting
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor:
                                AlwaysStoppedAnimation<Color>(Colors.white),
                          ),
                        )
                      : Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              isUploading
                                  ? Icons.cloud_upload_outlined
                                  : Icons.check_rounded,
                              size: 18,
                              color: whiteFFFF,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              isUploading ? 'Uploading...' : 'Submit',
                              style: GoogleFonts.poppins(
                                fontSize: font14,
                                fontWeight: wt600,
                                color: whiteFFFF,
                              ),
                            ),
                          ],
                        ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatPill({
    required String label,
    required int count,
    required Color color,
    required Color bgColor,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 4),
          Text(
            '$count',
            style: GoogleFonts.poppins(
              fontSize: font12,
              fontWeight: wt600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

