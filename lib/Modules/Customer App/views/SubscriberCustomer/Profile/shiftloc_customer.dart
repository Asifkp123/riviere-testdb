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

      return Scaffold(
        backgroundColor: whiteFFFF,
        body: SafeArea(
          child: Column(
          children: [
            AppBar(
              scrolledUnderElevation: 0,
              leading: IconButton(
                onPressed: () {
                  back(context);
                },
                icon: Icon(
                  Icons.arrow_back_ios,
                  size: 18,
                ),
              ),
              centerTitle: true,
              title: Text(
                'Shift Location',
                style: GoogleFonts.poppins(
                  color: Colors.black,
                  fontWeight: wt500,
                  fontSize: width / 22.83,
                ),
              ),
              backgroundColor: Colors.grey.withOpacity(0.10),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                  child: Consumer<CustomerProvider>(
                    builder: (context1, val, _) {
                      if (val.regionModelList.isEmpty && !val.isLoadingRegions) {
                        Future.microtask(() => val.getAllRegions());
                      }
                      return Column(
                        children: [
                            // Header GIF Container
                            Container(
                              width: width,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                color: Colors.white,
                                boxShadow: const [
                                  BoxShadow(
                                    color: Color(0x0F000000),
                                    offset: Offset(0, 0),
                                    blurRadius: 10,
                                    spreadRadius: 0.2,
                                  ),
                                ],
                              ),
                              child: Column(
                                children: [
                                  Container(
                                    width: width / 3,
                                    height: 180,
                                    decoration: const BoxDecoration(
                                        image: DecorationImage(
                                            image: AssetImage("assets/gif/loc.gif"),
                                            fit: BoxFit.fill)),
                                  ),
                                  InkWell(
                                    onTap: () {
                                      callNext(const PreviouslocCustomer(), context);
                                    },
                                    child: Container(
                                      width: width / 2.5,
                                      margin: const EdgeInsets.only(bottom: 20),
                                      padding: const EdgeInsets.symmetric(vertical: 10),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(20),
                                        color: Colors.white,
                                        boxShadow: const [
                                          BoxShadow(
                                            color: Color(0x0F000000),
                                            offset: Offset(0, 0),
                                            blurRadius: 10,
                                            spreadRadius: 0.2,
                                          ),
                                        ],
                                      ),
                                      child: Center(
                                        child: Text(
                                          "View Previous",
                                          style: GoogleFonts.poppins(
                                              color: blue2C3F,
                                              fontWeight: wt500,
                                              fontSize: width / 31.0),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            sizedBoxHT20,

                            // Shifting Form
                            Text(
                              "New Shifting Details",
                              style: GoogleFonts.poppins(
                                  fontWeight: wt600, fontSize: width / 25),
                            ),
                            sizedBoxHT15,

                            // Emirate Dropdown
                            const _FieldLabel(label: "Select Emirate", required: true),
                            DropdownButtonFormField<String>(
                              value: val.selectedShiftingRegionId,
                              hint: const Text("Choose Emirate"),
                              decoration: _inputDecoration(),
                              items: val.regionModelList.map((region) {
                                return DropdownMenuItem<String>(
                                  value: region.regionId,
                                  child: Text(region.regionName),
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
                            sizedBoxHT15,

                            // Location Picker
                            const _FieldLabel(label: "Select New Location", required: true),
                            InkWell(
                              onTap: () {
                                callNext(
                                    DetailedMapScreen(
                                      onLocationPicked: (loc, addr, street) {
                                        val.setShiftingLocation(loc, addr);
                                        val.shiftingStreetController.text = street;
                                      },
                                    ),
                                    context);
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 15, vertical: 12),
                                decoration: _containerDecoration(),
                                child: Row(
                                  children: [
                                    const Icon(Icons.location_on, color: Colors.blue),
                                    sizedBoxWT10,
                                    Expanded(
                                      child: Text(
                                        val.selectedShiftingAddress.isEmpty
                                            ? "Tap to pick location on map"
                                            : val.selectedShiftingAddress,
                                        style: GoogleFonts.poppins(
                                          fontSize: width / 32,
                                          color: val.selectedShiftingAddress.isEmpty
                                              ? Colors.grey
                                              : Colors.black,
                                        ),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    const Icon(Icons.map, color: Colors.grey, size: 20),
                                  ],
                                ),
                              ),
                            ),
                            sizedBoxHT15,

                            // Specialized Fields
                            Row(
                              children: [
                                Expanded(child: _buildTextField("Building Name", val.shiftingBuildingNameController)),
                                sizedBoxWT10,
                                Expanded(child: _buildTextField("Building No.", val.shiftingBuildingNumberController)),
                              ],
                            ),
                            sizedBoxHT15,

                            Row(
                              children: [
                                Expanded(child: _buildTextField("Floor", val.shiftingFloorController)),
                                sizedBoxWT10,
                                Expanded(child: _buildTextField("Room/Flat No.", val.shiftingRoomController)),
                              ],
                            ),
                            sizedBoxHT15,

                            _buildTextField("Street Name", val.shiftingStreetController),
                            sizedBoxHT15,

                            _buildTextField("Landmark", val.shiftingLandmarkController),
                            sizedBoxHT15,

                            const Divider(),
                            sizedBoxHT10,
                            Text(
                              "Bottle Information",
                              style: GoogleFonts.poppins(
                                  fontWeight: wt600, fontSize: width / 28),
                            ),
                            sizedBoxHT10,

                            Row(
                              children: [
                                Expanded(
                                    child: _buildTextField(
                                        "Bottles with you (DSR)",
                                        val.shiftingBottlesCarriedController,
                                        keyboardType: TextInputType.number)),
                                sizedBoxWT10,
                                Expanded(
                                    child: _buildTextField(
                                        "Bottles Required",
                                        val.shiftingBottlesNeededController,
                                        keyboardType: TextInputType.number)),
                              ],
                            ),
                            sizedBoxHT30,

                            // Submit Button
                            Center(
                              child: val.isShiftingLoading
                                  ? const CircularProgressIndicator()
                                  : InkWell(
                                      onTap: () {
                                        val.submitShiftingRequest(
                                            context, val.customer.customerId);
                                      },
                                      child: Container(
                                        width: width / 1.5,
                                        padding: const EdgeInsets.symmetric(vertical: 15),
                                        decoration: BoxDecoration(
                                          color: blue2C3F,
                                          borderRadius: BorderRadius.circular(15),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.black.withOpacity(0.1),
                                              blurRadius: 10,
                                              offset: const Offset(0, 5),
                                            ),
                                          ],
                                        ),
                                        child: Center(
                                          child: Text(
                                            "Submit Shift Request",
                                            style: GoogleFonts.poppins(
                                              color: Colors.white,
                                              fontWeight: wt600,
                                              fontSize: width / 26,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                            ),
                            sizedBoxHT40,
                          ],
                        );
                    }
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  BoxDecoration _containerDecoration() {
    return BoxDecoration(
      color: Colors.grey.withOpacity(0.05),
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: Colors.grey.withOpacity(0.2)),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller,
      {TextInputType keyboardType = TextInputType.text}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _FieldLabel(label: label, required: false),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          style: GoogleFonts.poppins(fontSize: 14),
          decoration: _inputDecoration(),
        ),
      ],
    );
  }

  InputDecoration _inputDecoration() {
    return InputDecoration(
      filled: true,
      fillColor: Colors.grey.withOpacity(0.05),
      contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.withOpacity(0.2)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.withOpacity(0.2)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: blue2C3F),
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
