import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20App/Customer%20Controller/CustomerApp%20Controller.dart';
import 'package:riviere/Modules/Customer%20App/views/SubscriberCustomer/Profile/previousloc_customer.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:riviere/GoogleMapLocation/locationPicker.dart';
import 'package:riviere/Modules/Customer%20App/views/Login%20Screen/registrationScreen.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Branch Manager (web)/Branch Controller/branchProvider.dart';
import '../BottomNavigation Bar/BottomNavigatioBarForSubscriberCustomer.dart';
import '../Home/views/HomeScreen/homeScreenForSubscriberApp.dart';

class ShiftlocCustomer extends StatelessWidget {
  const ShiftlocCustomer({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    final formKey = GlobalKey<FormState>();

    return Scaffold(
      backgroundColor: whiteFFFF,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: whiteFFFF,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios_new,
              color: Colors.black, size: 20),
        ),
        title: Text(
          'Shift location',
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontWeight: wt600,
            fontSize: width / 20,
          ),
        ),
        centerTitle: false,
      ),
      body: SafeArea(
        child: Form(
          key: formKey,
          child: Consumer<CustomerProvider>(
            builder: (context1, val, _) {
              if (val.regionModelList.isEmpty && !val.isLoadingRegions) {
                Future.microtask(() => val.getAllRegions());
              }
              return Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 10),
                      child: Column(
                        children: [
                          // Illustration card
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.03),
                                  blurRadius: 20,
                                  offset: const Offset(0, 10),
                                ),
                              ],
                              border: Border.all(
                                  color: Colors.grey.withOpacity(0.1)),
                            ),
                            child: Column(
                              children: [
                                Image.asset(
                                  "assets/gif/assets/gif/loc-ezgif.com-gif-to-webp-converter.webp", // Assuming this is the illustration
                                  height: 180,
                                  fit: BoxFit.contain,
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  "Shift location",
                                  style: GoogleFonts.poppins(
                                    fontSize: 14,
                                    fontWeight: wt500,
                                    color: Colors.black,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 25),

                          // 1. Emirates Dropdown
                          _buildImageStyleInput(
                            title: "Emirates",
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<String>(
                                isExpanded: true,
                                value: val.selectedShiftingRegionId,
                                hint: Text(
                                  "Select Emirates",
                                  style: GoogleFonts.poppins(
                                      fontSize: 14, color: Colors.grey),
                                ),
                                icon: const Icon(
                                    Icons.keyboard_arrow_down_rounded,
                                    color: Colors.grey),
                                items: val.regionModelList.map((region) {
                                  return DropdownMenuItem<String>(
                                    value: region.regionId,
                                    child: Text(
                                      region.regionName,
                                      style: GoogleFonts.poppins(
                                          fontSize: 15,
                                          fontWeight: wt500,
                                          color: Colors.black),
                                    ),
                                  );
                                }).toList(),
                                onChanged: (id) {
                                  if (id != null) {
                                    final reg = val.regionModelList
                                        .firstWhere((r) => r.regionId == id);
                                    val.setShiftingRegion(id, reg.regionName);
                                  }
                                },
                              ),
                            ),
                          ),
                          const SizedBox(height: 15),

                          // 2. Location (Map Picker)
                          _buildImageStyleInput(
                            title: "Location",
                            onTap: () {
                              callNext(DetailedMapScreen(
                                onLocationPicked: (loc, addr, street) {
                                  val.setShiftingLocation(loc, addr);
                                  back(context);
                                },
                              ), context);
                            },
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    val.selectedShiftingAddress.isEmpty
                                        ? "Select location"
                                        : val.selectedShiftingAddress,
                                    style: GoogleFonts.poppins(
                                      fontSize: 14,
                                      fontWeight: wt500,
                                      color: val.selectedShiftingAddress.isEmpty
                                          ? Colors.grey
                                          : const Color(0xFF00B2FF),
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.all(5),
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                  ),
                                  child: Image.asset("assets/icons/map.png",
                                      height: 30,
                                      errorBuilder: (c, e, s) => const Icon(
                                          Icons.location_on,
                                          size: 20,
                                          color: Colors.red)),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 15),

                          // 3. Main Road
                          _buildImageStyleTextField(
                            title: "Main Road",
                            controller: val.shiftingMainRoadController,
                            hint: "Main Road Name",
                          ),
                          const SizedBox(height: 15),

                          // 4. Street Name
                          _buildImageStyleTextField(
                            title: "Street Name",
                            controller: val.shiftingStreetController,
                            hint: "Street Name",
                            isRequired: false,
                          ),
                          const SizedBox(height: 15),

                          // 5. Landmark
                          _buildImageStyleTextField(
                            title: "Landmark",
                            controller: val.shiftingLandmarkController,
                            hint: "Landmark Name",
                            isRequired: false,
                          ),
                          const SizedBox(height: 15),

                          // 6. Building Name
                          _buildImageStyleTextField(
                            title: "Building Name",
                            controller: val.shiftingBuildingNameController,
                            hint: "Building Name",
                          ),
                          const SizedBox(height: 15),

                          // 7. Building Number
                          _buildImageStyleTextField(
                            title: "Building Number",
                            controller: val.shiftingBuildingNumberController,
                            hint: "Building Number",
                          ),
                          const SizedBox(height: 15),

                          // 8. Floor Number
                          _buildImageStyleTextField(
                            title: "Floor Number",
                            controller: val.shiftingFloorController,
                            hint: "Floor Number",
                          ),
                          const SizedBox(height: 15),

                          // 9. Room Number
                          _buildImageStyleTextField(
                            title: "Room Number",
                            controller: val.shiftingRoomNumberController,
                            hint: "Room Number",
                            isRequired: false,
                          ),
                          const SizedBox(height: 15),

                          // 10. Bottles carried during shift
                          _buildImageStyleTextField(
                            title: "Bottles carried during shift",
                            isBottleField: true,
                            controller: val.shiftingBottlesCarriedController,
                            hint: "Bottles carried",
                          ),
                          const SizedBox(height: 15),

                          // 11. Shifting Date
                          _buildImageStyleInput(
                            title: "Shifting Date",
                            onTap: () async {
                              final picked = await showDatePicker(
                                context: context,
                                initialDate: val.shiftingDate ?? DateTime.now(),
                                firstDate: DateTime.now(),
                                lastDate: DateTime(2030),
                              );
                              if (picked != null) {
                                val.setShiftingDate(picked);
                              }
                            },
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    val.shiftingDate != null
                                        ? "${val.shiftingDate!.day}-${val.shiftingDate!.month}-${val.shiftingDate!.year}"
                                        : "Select Date",
                                    style: GoogleFonts.poppins(
                                      fontSize: 14,
                                      fontWeight: wt500,
                                      color: val.shiftingDate == null
                                          ? Colors.grey
                                          : const Color(0xFF00B2FF),
                                    ),
                                  ),
                                ),
                                const Icon(Icons.calendar_month,
                                    color: Colors.grey, size: 20),
                              ],
                            ),
                          ),
                          const SizedBox(height: 15),

                          // 12. Bottles need in new location
                          _buildImageStyleTextField(
                            title: "Bottles need in new location",
                            isBottleField: true,
                            controller: val.shiftingBottlesNeededController,
                            hint: "Bottles needed",
                          ),
                          const SizedBox(height: 30),
                        ],
                      ),
                    ),
                  ),

                  // Continue Button
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
                    child: Container(
                      width: double.infinity,
                      height: 55,
                      decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF2E4095).withOpacity(0.2),
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          ),
                        ],
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: ElevatedButton(
                        onPressed: val.isShiftingLoading
                            ? null
                            : () {
                                // 1. Validate text fields
                                if (!formKey.currentState!.validate()) {
                                  return;
                                }

                                if (val.shiftingDate == null) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                        content: Text(
                                            "Please select shifting date")),
                                  );
                                  return;
                                }

                                // ✅ All good → submit
                                val.submitShiftingRequest(
                                    context, val.customer.customerId);
                              },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(
                              0xFF2E4095), // Matches the dark blue in image
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                          elevation: 0,
                        ),
                        child: val.isShiftingLoading
                            ? const CircularProgressIndicator(
                                color: Colors.white)
                            : Text(
                                "Continue",
                                style: GoogleFonts.poppins(
                                  color: Colors.white,
                                  fontWeight: wt600,
                                  fontSize: 16,
                                ),
                              ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildImageStyleInput(
      {required String title,
      required Widget child,
      VoidCallback? onTap,
      bool isRequired = true}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(15),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.02),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
          border: Border.all(color: Colors.grey.withOpacity(0.05)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: title,
                    style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: Colors.grey.withOpacity(0.8),
                        fontWeight: wt400),
                  ),
                  if (isRequired)
                    TextSpan(
                      text: " *",
                      style: GoogleFonts.poppins(
                          fontSize: 12, color: Colors.red, fontWeight: wt400),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 2),
            child,
          ],
        ),
      ),
    );
  }

  Widget _buildImageStyleTextField({
    required String title,
    required TextEditingController controller,
    required String hint,
    bool isRequired = true,
    bool isBottleField = false,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(color: Colors.grey.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: title,
                  style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: Colors.grey.withOpacity(0.8),
                      fontWeight: wt400),
                ),
                if (isRequired)
                  TextSpan(
                    text: " *",
                    style: GoogleFonts.poppins(
                        fontSize: 12, color: Colors.red, fontWeight: wt400),
                  ),
              ],
            ),
          ),
          TextFormField(
            controller: controller,
            keyboardType:
                isBottleField ? TextInputType.number : TextInputType.text,
            style: GoogleFonts.poppins(
                fontSize: 15, fontWeight: wt500, color: Colors.black),
            validator: (value) {
              if (isRequired && (value == null || value.trim().isEmpty)) {
                return "$title is required";
              }

              if (isBottleField && value!.isNotEmpty) {
                if (int.tryParse(value) == null) {
                  return "Enter valid number";
                }
              }

              return null;
            },
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: GoogleFonts.poppins(
                  fontSize: 15, color: Colors.grey.withOpacity(0.5)),
              border: InputBorder.none,
              isDense: true,
              contentPadding: const EdgeInsets.only(top: 5, bottom: 5),
            ),
          ),
        ],
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  final String label;
  final bool required;
  const _FieldLabel({required this.label, required this.required});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5, left: 2),
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: label,
              style: GoogleFonts.poppins(
                color: Colors.black87,
                fontSize: 12,
                fontWeight: wt500,
              ),
            ),
            if (required)
              const TextSpan(
                text: " *",
                style: TextStyle(color: Colors.red, fontSize: 14),
              ),
          ],
        ),
      ),
    );
  }
}
