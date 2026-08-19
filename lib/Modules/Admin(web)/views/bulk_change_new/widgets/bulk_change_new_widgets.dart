import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/SizedBox.dart';
import '../models/bulk_customer_change_model.dart';

/// Progress overlay / dialog for real-time operation updates
class BulkChangeProgressOverlay extends StatelessWidget {
  final BulkChangeProgressModel progress;
  final VoidCallback onDismiss;

  const BulkChangeProgressOverlay({
    super.key,
    required this.progress,
    required this.onDismiss,
  });

  @override
  Widget build(BuildContext context) {
    if (!progress.isUpdating &&
        progress.errorMessage == null &&
        progress.successMessage == null) {
      return const SizedBox.shrink();
    }

    final isPartialFailure = progress.status == 'PARTIALLY_FAILED';
    final isFailure = progress.status == 'FAILED' ||
        (progress.errorMessage != null && !isPartialFailure);

    return Container(
      color: Colors.black.withValues(alpha: 0.5),
      child: Center(
        child: Container(
          width: 480,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: const [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 10,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (progress.isUpdating) ...[
                const CircularProgressIndicator(color: Color(0xff2C3F9D)),
                const SizedBox(height: 20),
                Text(
                  "Updating Customers",
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: black1111,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  progress.currentStep,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: grey5454,
                  ),
                ),
                const SizedBox(height: 16),
                LinearProgressIndicator(
                  value: progress.progressPercentage,
                  backgroundColor: greyEBEB,
                  valueColor:
                      const AlwaysStoppedAnimation<Color>(Color(0xff2C3F9D)),
                ),
                const SizedBox(height: 8),
                Text(
                  "${progress.processedCustomers} / ${progress.totalCustomers} (${(progress.progressPercentage * 100).toStringAsFixed(0)}%)",
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: grey5454,
                  ),
                ),
              ] else if (isPartialFailure) ...[
                const Icon(Icons.warning_amber_rounded,
                    color: Colors.orange, size: 48),
                const SizedBox(height: 12),
                Text(
                  "Operation Partially Completed",
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.orange.shade800,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  progress.errorMessage ?? "Bulk change stopped partially.",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: grey5454,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.orange.shade50,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    "Successfully updated: ${progress.successfulCustomers} / ${progress.totalCustomers}",
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Colors.orange.shade900,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: onDismiss,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange.shade800,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: Text(
                    "Close",
                    style: GoogleFonts.poppins(color: Colors.white),
                  ),
                ),
              ] else if (isFailure) ...[
                const Icon(Icons.error_outline, color: Colors.red, size: 48),
                const SizedBox(height: 12),
                Text(
                  "Operation Failed",
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.red,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  progress.errorMessage!,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: grey5454,
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: onDismiss,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: Text(
                    "Close",
                    style: GoogleFonts.poppins(color: Colors.white),
                  ),
                ),
              ] else if (progress.successMessage != null) ...[
                const Icon(Icons.check_circle_outline,
                    color: Colors.green, size: 48),
                const SizedBox(height: 12),
                Text(
                  "Bulk Change Complete",
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.green,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  progress.successMessage!,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: grey5454,
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: onDismiss,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff2C3F9D),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: Text(
                    "Done",
                    style: GoogleFonts.poppins(color: Colors.white),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// History card widget matching existing UI design
class BulkChangeHistoryCardNew extends StatelessWidget {
  final int index;
  final BulkChangeNewModel item;

  const BulkChangeHistoryCardNew({
    super.key,
    required this.index,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: clFFFFFF,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: greyEBEB, width: 1),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "$index.",
            style: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: black1111,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _buildColumn(
              "From",
              item.fromRegion,
              item.fromRoute,
              item.fromLocation,
              item.fromSalesExecutive,
              item.fromBuilding,
              item.fromBuildingNumber,
              item.fromServiceDay.join(', '),
              item.fromCustomerPrice,
              item.fromFoc,
              item.fromMfoc,
              item.fromCustomerStatus,
              item.fromCustomerCategory,
              item.fromCustomerType,
              item.fromVatCategory,
              item.fromSection,
            ),
          ),
          sizedBoxWT20,
          Expanded(
            child: _buildColumn(
              "To",
              item.toRegion,
              item.toRoute,
              item.toLocation,
              item.toSalesExecutive,
              item.toBuilding,
              item.toBuildingNumber,
              item.toServiceDay.join(', '),
              item.toCustomerPrice,
              item.toFoc,
              item.toMfoc,
              item.toCustomerStatus,
              item.toCustomerCategory,
              item.toCustomerType,
              item.toVatCategory,
              item.toSection,
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                DateFormat("dd-MM-yyyy").format(item.addedTime),
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: grey5454,
                ),
              ),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: item.status == 'COMPLETED'
                      ? Colors.green.shade50
                      : (item.status == 'PARTIALLY_FAILED'
                          ? Colors.orange.shade50
                          : Colors.blue.shade50),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: item.status == 'COMPLETED'
                        ? Colors.green
                        : (item.status == 'PARTIALLY_FAILED'
                            ? Colors.orange
                            : Colors.blue),
                  ),
                ),
                child: Text(
                  "${item.changedCustomers} Customers",
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: item.status == 'COMPLETED'
                        ? Colors.green.shade800
                        : (item.status == 'PARTIALLY_FAILED'
                            ? Colors.orange.shade900
                            : Colors.blue.shade800),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildColumn(
    String title,
    String region,
    String route,
    String location,
    String salesExecutive,
    String building,
    String buildingNumber,
    String serviceDay,
    String customerPrice,
    String foc,
    String mFoc,
    String customerStatus,
    String customerCategory,
    String customerType,
    String vatCategory,
    String section,
  ) {
    TextStyle bold = GoogleFonts.poppins(fontWeight: FontWeight.w500);
    TextStyle normal = GoogleFonts.poppins(fontWeight: FontWeight.w400);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: bold.copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: grey5454,
          ),
        ),
        const SizedBox(height: 10),
        _infoRow("Region", region, bold, normal),
        _infoRow("Route", route, bold, normal),
        _infoRow("Location", location, bold, normal),
        _infoRow("Customer Price", customerPrice, bold, normal),
        _infoRow("Foc", foc, bold, normal),
        _infoRow("Mfoc", mFoc, bold, normal),
        _infoRow("Customer Status", customerStatus, bold, normal),
        _infoRow("Customer Category", customerCategory, bold, normal),
        _infoRow("Customer Type", customerType, bold, normal),
        _infoRow("Customer VAT Category", vatCategory, bold, normal),
        _infoRow("Section", section, bold, normal),
        _infoRow("Added By", salesExecutive, bold, normal),
        _infoRow("Building", building, bold, normal),
        _infoRow("Building Number", buildingNumber, bold, normal),
        _infoRow("Service Day", serviceDay, bold, normal),
      ],
    );
  }

  Widget _infoRow(
      String label, String value, TextStyle bold, TextStyle normal) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6.0),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: normal.copyWith(color: grey5454, fontSize: 14),
            ),
          ),
          Expanded(
            child: Text(
              value.isNotEmpty ? value : '-',
              style: bold.copyWith(color: black1111, fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}
