import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';

/// Initial card widget for Driver Daily Vehicle Checklist.
/// Collects vehicle plate number and driver name before starting inspection.
class InspectionStartCardWidget extends StatelessWidget {
  final TextEditingController vehiclePlateController;
  final TextEditingController driverNameController;
  final VoidCallback onStartInspection;
  final String displayDate;

  const InspectionStartCardWidget({
    super.key,
    required this.vehiclePlateController,
    required this.driverNameController,
    required this.onStartInspection,
    required this.displayDate,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Container(
          constraints: const BoxConstraints(maxWidth: 440),
          decoration: BoxDecoration(
            color: whiteFFFF,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.06),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
            border: Border.all(
              color: greyEDED,
              width: 1,
            ),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Truck Icon in soft blue container
              Container(
                width: 68,
                height: 68,
                decoration: BoxDecoration(
                  color: const Color(0xffEBF3FF),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Center(
                  child: Icon(
                    Icons.local_shipping_outlined,
                    color: blue4E9E,
                    size: 34,
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Title
              Text(
                'Daily Vehicle Checklist',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: font20,
                  fontWeight: wt600,
                  color: black1111,
                ),
              ),
              const SizedBox(height: 6),

              // Subtitle
              Text(
                'Enter your vehicle plate number to begin the pre-trip inspection.',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: font13,
                  fontWeight: wt400,
                  color: grey5A5A,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 24),

              // Vehicle Plate Number Field
              _buildFieldLabel('Vehicle Plate Number'),
              const SizedBox(height: 6),
              TextFormField(
                controller: vehiclePlateController,
                textCapitalization: TextCapitalization.characters,
                style: GoogleFonts.poppins(
                  fontSize: font14,
                  fontWeight: wt500,
                  color: black1111,
                ),
                decoration: _buildInputDecoration(
                  hintText: 'e.g. ABC-1234',
                  prefixIcon: Icons.directions_car_outlined,
                ),
              ),
              const SizedBox(height: 16),

              // Driver Name Field
              _buildFieldLabel('Driver Name'),
              const SizedBox(height: 6),
              TextFormField(
                controller: driverNameController,
                textCapitalization: TextCapitalization.words,
                style: GoogleFonts.poppins(
                  fontSize: font14,
                  fontWeight: wt500,
                  color: black1111,
                ),
                decoration: _buildInputDecoration(
                  hintText: 'e.g. John Smith',
                  prefixIcon: Icons.person_outline,
                ),
              ),
              const SizedBox(height: 24),

              // Start Inspection Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: onStartInspection,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: blue4E9E,
                    foregroundColor: whiteFFFF,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Start Inspection',
                        style: GoogleFonts.poppins(
                          fontSize: font15,
                          fontWeight: wt600,
                          color: whiteFFFF,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(
                        Icons.arrow_forward_rounded,
                        size: 18,
                        color: whiteFFFF,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 18),

              // Date
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.calendar_today_outlined,
                    size: 14,
                    color: grey8080,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    displayDate,
                    style: GoogleFonts.poppins(
                      fontSize: font12,
                      color: grey8080,
                      fontWeight: wt500,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFieldLabel(String label) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        label,
        style: GoogleFonts.poppins(
          fontSize: font13,
          fontWeight: wt500,
          color: black3333,
        ),
      ),
    );
  }

  InputDecoration _buildInputDecoration({
    required String hintText,
    required IconData prefixIcon,
  }) {
    return InputDecoration(
      hintText: hintText,
      hintStyle: GoogleFonts.poppins(
        fontSize: font13,
        fontWeight: wt400,
        color: grey9F9F,
      ),
      prefixIcon: Icon(
        prefixIcon,
        color: grey8080,
        size: 20,
      ),
      filled: true,
      fillColor: const Color(0xffF8FAFC),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: greyEDED, width: 1),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: greyEDED, width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: blue4E9E, width: 1.5),
      ),
    );
  }
}

