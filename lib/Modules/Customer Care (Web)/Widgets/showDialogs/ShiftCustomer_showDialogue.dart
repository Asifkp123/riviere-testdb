import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/GoogleMapLocation/locationPicker.dart';
import 'package:riviere/GoogleMapLocation/locationPickerWeb.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/mapProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/PaymentType_Widget.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/assignto_chckbox.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/modalClass/activityModel.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../Admin(web)/models/adminModels.dart';
import '../../Controllers/CustomerCareWebMainProvider.dart';
import '../../Controllers/activityLogsProvider.dart';
import '../../modalClass/Ticket.dart';
import '../AddotherProduct_DropDown.dart';
import '../AssignCheckBoxForCustomer.dart';
import '../route_dropdown_widget.dart';

class ShiftCustomer_showDialogue extends StatelessWidget {
  String cusID;
  String? docId;
  bool isEditing;
  String region;
  String routeId;
  final _formKey = GlobalKey<FormState>();

  ShiftCustomer_showDialogue({super.key, required this.cusID, this.docId, this.isEditing = false, required this.region, required this.routeId});

  Future<void> _selectDate(BuildContext context) async {
    final provider = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: provider.shiftingDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      provider.setShiftingDate(picked);
    }
  }

  @override
  Widget build(BuildContext context) {

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    // Define a consistent TextFormField style
    InputDecoration textFieldDecoration = const InputDecoration(
      border: InputBorder.none,
      contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 0),
      isDense: true,
    );

    TextStyle textFieldStyle = TextStyle(
      fontSize: font10,
      fontWeight: wt400,
      color: black1111,
    );

    return  WillPopScope(
      onWillPop: () async{
        return false;
      },
      child: Consumer2<CustomerCareWebMainProvider,MapProvider>(
        builder: (context2, provider,mapPro, child) {
          return AlertDialog(
            backgroundColor: whiteF7F7,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,

              children: [
                // Fixed header row (no scrolling)
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const SizedBox(width: 200),
                      Text_Widget(
                        text: "Shift Location",
                        fontSize: font12,
                        fontweight: wt600,
                        color: black1111,
                      ),
                      sizedBoxWT100,
                      Padding(
                        padding: const EdgeInsets.only(right: 20.0),
                        child: InkWell(
                          onTap: () {
                            finish(context);
                          },
                          child: Icon(
                            Icons.cancel,
                            color: Colors.black,
                            size: 25,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    child: SizedBox(
                      width: width / 1.4,
                      child: Form(
                        key: _formKey,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [


                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                sizedBoxHT10,
                                Container(
                                  width: width / 1.1,
                                  decoration: BoxDecoration(
                                    border: Border.all(width: 1,color: Colors.black12),
                                    borderRadius: BorderRadius.circular(14),
                                    color: whiteFFFF,
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 10, top: 7),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text_Widget(
                                          text: "Customer Message",
                                          fontSize: font10,
                                          fontweight: wt400,
                                          color: Colors.black,
                                        ),
                                        TextFormField(
                                          // initialValue: provider.messageController.text,
                                          controller:provider.messageController ,
                                          readOnly: true,

                                          decoration: textFieldDecoration.copyWith(
                                            contentPadding: const EdgeInsets.only(top: 5),
                                          ),
                                          style: TextStyle(
                                            fontSize: font11,
                                            fontWeight: wt400,
                                            color: black1111,
                                          ),
                                          maxLines: 3,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Row(
                                  children: [
                                    Text(
                                      "Select Region",
                                      style: TextStyle(
                                        fontSize: font10,
                                        fontWeight: wt400,
                                        color: grey9B9B,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                SizedBox(
                                  child: Wrap(
                                    spacing: 10,
                                    runSpacing: 10,
                                    children: provider.regionsList.asMap().entries.map((entry) {
                                      final index = entry.key;
                                      final region = entry.value;
                                      return GestureDetector(
                                        onTap: () {
                                          provider.selectRegion(index);
                                          provider.toggleRegion(region.regionName,region.regionId);
                                        },
                                        child: Container(
                                          width: 210,

                                          height: height / 26,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(17),
                                            color: region.isSelected ? blue8ED0 : whiteFFFF,
                                          ),
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              Icon(
                                                Icons.location_on_rounded,
                                                color: region.isSelected ? whiteFFFF : grey5454,
                                                size: 14,
                                              ),
                                              sizedBoxWT5,
                                              Text(
                                                region.regionName,
                                                style: TextStyle(
                                                  fontSize: font10,
                                                  fontWeight: wt400,
                                                  color: region.isSelected ? whiteFFFF : grey5454,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      );
                                    }).toList(),
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      sizedBoxHT10,
                                      const RouteSelector(),
                                      sizedBoxHT10,
                                      Row(
                                        children: [
                                          Text_Widget(
                                            text: "Location",
                                            fontSize: font10,
                                            fontweight: wt400,
                                            color: grey9B9B,
                                          ),
                                        ],
                                      ),
                                      sizedBoxHT5,
                                      InkWell(
                                        onTap: () {
                                          callNext(
                                            DetailedMapWebScreen(
                                              onLocationPicked: (LatLng location, String address) {
                                                print('Picked location: $location, Address: $address');
                                                // Optionally, you can update your UI or state here with the picked location
                                              },
                                            ),
                                            context,
                                          );
                                        },
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                                          height: height / 22,
                                          width: MediaQuery.of(context).size.width * 0.8,
                                          decoration: BoxDecoration(
                                            color: whiteFFFF,
                                            borderRadius: BorderRadius.circular(12),
                                          ),
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text_Widget(
                                                text: mapPro.selectedLocation != null
                                                    ? ' ${mapPro.address}'
                                                    : 'No location selected',
                                                fontSize: font10,
                                                fontweight: wt400,
                                                color: blue8ED0,
                                              ),
                                              Image.asset("assets/mapButton.png"),
                                            ],
                                          ),
                                        ),
                                      ),
                                      sizedBoxHT20,
                                      Row(
                                        children: [
                                          Text_Widget(
                                            text: "Street Name",
                                            fontSize: font10,
                                            fontweight: wt400,
                                            color: grey9B9B,
                                          ),
                                        ],
                                      ),
                                      sizedBoxHT5,
                                      Container(
                                        padding: const EdgeInsets.symmetric(vertical: 10),
                                        height: height / 22,
                                        width: MediaQuery.of(context).size.width * 0.8,
                                        decoration: BoxDecoration(
                                          color: whiteFFFF,
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        child: TextFormField(
                                          controller: provider.streetNameForShiftCustomerController,
                                          decoration: textFieldDecoration,
                                          style: textFieldStyle,
                                        ),
                                      ),
                                      sizedBoxHT20,
                                      Row(
                                        children: [
                                          Text_Widget(
                                            text: "Landmark",
                                            fontSize: font10,
                                            fontweight: wt400,
                                            color: grey9B9B,
                                          ),
                                        ],
                                      ),
                                      sizedBoxHT5,
                                      Container(
                                        padding: const EdgeInsets.symmetric(vertical: 10),
                                        height: height / 22,
                                        width: MediaQuery.of(context).size.width * 0.8,
                                        decoration: BoxDecoration(
                                          color: whiteFFFF,
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        child: TextFormField(

                                          controller: provider.landmarkShiftCustomerController,
                                          decoration: textFieldDecoration,
                                          style: textFieldStyle,
                                        ),
                                      ),
                                      sizedBoxHT5,
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 20),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const SizedBox(height: 16),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          RichText(
                                            text: TextSpan(
                                              text: 'Building Number',
                                              style: TextStyle(
                                                fontSize: font10,
                                                fontWeight: wt400,
                                                color: grey9B9B,
                                              ),
                                              children: const [
                                                TextSpan(
                                                  text: ' *',
                                                  style: TextStyle(
                                                    color: Colors.red,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),

                                          // Floor Number with red star
                                          RichText(
                                            text: TextSpan(
                                              text: 'Floor Number',
                                              style: TextStyle(
                                                fontSize: font10,
                                                fontWeight: wt400,
                                                color: grey9B9B,
                                              ),
                                              children: const [
                                                TextSpan(
                                                  text: ' *',
                                                  style: TextStyle(
                                                    color: Colors.red,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),

                                          Text_Widget(
                                            text: "Room Number",
                                            fontSize: font10,
                                            fontweight: wt400,
                                            color: grey9B9B,
                                          ),
                                        ],
                                      ),
                                      sizedBoxHT5,
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Container(
                                              padding: const EdgeInsets.symmetric(vertical: 10),
                                              height: height / 22,
                                              decoration: BoxDecoration(
                                                color: whiteFFFF,
                                                borderRadius: BorderRadius.circular(12),
                                              ),
                                              child: TextFormField(
                                                controller: provider.buildingNumberShiftCustomerController,
                                                decoration: textFieldDecoration,
                                                style: textFieldStyle,
                                                validator: (value) {
                                                  if (value == null || value.isEmpty) {
                                                    return 'This cannot be empty';
                                                  }
                                                  return null;
                                                },
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 10),
                                          Expanded(
                                            child: Container(
                                              padding: const EdgeInsets.symmetric(vertical: 10),
                                              height: height / 22,
                                              decoration: BoxDecoration(
                                                color: whiteFFFF,
                                                borderRadius: BorderRadius.circular(12),
                                              ),
                                              child: TextFormField(
                                                controller: provider.floorNumberShiftCustomerController,
                                                decoration: textFieldDecoration,
                                                style: textFieldStyle,
                                                validator: (value) {
                                                  if (value == null || value.isEmpty) {
                                                    return 'This cannot be empty';
                                                  }
                                                  return null;
                                                },
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 10),
                                          Expanded(
                                            child: Container(
                                              padding: const EdgeInsets.symmetric(vertical: 10),
                                              height: height / 22,
                                              decoration: BoxDecoration(
                                                color: whiteFFFF,
                                                borderRadius: BorderRadius.circular(12),
                                              ),
                                              child: TextFormField(
                                                controller: provider.roomNumberShiftCustomerController,
                                                decoration: textFieldDecoration,
                                                style: textFieldStyle,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      sizedBoxHT10,
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          RichText(
                                            text: TextSpan(
                                              text: 'DSR',
                                              style: TextStyle(
                                                fontSize: font10,
                                                fontWeight: wt400,
                                                color: grey9B9B,
                                              ),
                                              children: const [
                                                TextSpan(
                                                  text: ' *',
                                                  style: TextStyle(
                                                    color: Colors.red,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          RichText(
                                            text: TextSpan(
                                              text: 'Bottles carried during shift',
                                              style: TextStyle(
                                                fontSize: font10,
                                                fontWeight: wt400,
                                                color: grey9B9B,
                                              ),
                                              children: const [
                                                TextSpan(
                                                  text: ' *',
                                                  style: TextStyle(
                                                    color: Colors.red,fontSize: 12
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),

                                      sizedBoxHT5,
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Container(
                                              padding: const EdgeInsets.symmetric(vertical: 10),
                                              height: height / 22,
                                              decoration: BoxDecoration(
                                                color: whiteFFFF,
                                                borderRadius: BorderRadius.circular(12),
                                              ),
                                              child: TextFormField(
                                                validator: (value) {
                                                  if (value == null || value.trim().isEmpty) {
                                                    return 'This cannot be empty';
                                                  }

                                                  return null;
                                                },
                                                enabled: false,
                                                initialValue: provider.dsrBottle,
                                                decoration: textFieldDecoration,
                                                style: textFieldStyle,
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 10),
                                          Expanded(
                                            child: Container(
                                              padding: const EdgeInsets.symmetric(vertical: 10),
                                              height: height / 22,
                                              decoration: BoxDecoration(
                                                color: whiteFFFF,
                                                borderRadius: BorderRadius.circular(12),
                                              ),
                                              child: TextFormField(
                                                validator: (value) {
                                                  if (value == null || value.isEmpty) {
                                                    return 'This cannot be empty';
                                                  }
                                                  return null;
                                                },
                                                controller: provider.bottlesCarriedShiftCustomerController,
                                                decoration: textFieldDecoration,
                                                style: textFieldStyle,
                                                keyboardType: TextInputType.number,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      sizedBoxHT10,
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          // Shifting Date with red asterisk
                                          RichText(
                                            text: TextSpan(
                                              text: 'Shifting Date',
                                              style: TextStyle(
                                                fontSize: font10,
                                                fontWeight: wt400,
                                                color: grey9B9B,
                                              ),
                                              children: const [
                                                TextSpan(
                                                  text: ' *',
                                                  style: TextStyle(
                                                    color: Colors.red,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),

                                          // Bottles need in new location with red asterisk
                                          RichText(
                                            text: TextSpan(
                                              text: 'Bottles need in new location',
                                              style: TextStyle(
                                                fontSize: font10,
                                                fontWeight: wt400,
                                                color: grey9B9B,
                                              ),
                                              children: const [
                                                TextSpan(
                                                  text: ' *',
                                                  style: TextStyle(
                                                    color: Colors.red,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),

                                      sizedBoxHT5,
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Consumer<CustomerCareWebMainProvider>(
                                              builder: (context, provider, _) {
                                                return Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    GestureDetector(
                                                      onTap: () => _selectDate(context),
                                                      child: Container(
                                                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                                                        height: height / 22,
                                                        decoration: BoxDecoration(
                                                          color: whiteFFFF,
                                                          borderRadius: BorderRadius.circular(12),
                                                          border: Border.all(color: Colors.black12),
                                                        ),
                                                        child: Row(
                                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                          children: [
                                                            Text_Widget(
                                                              text: provider.shiftingDate != null
                                                                  ? "${provider.shiftingDate!.day}-${provider.shiftingDate!.month}-${provider.shiftingDate!.year}"
                                                                  : "Select Date",
                                                              fontSize: font10,
                                                              fontweight: wt400,
                                                              color: black1111,
                                                            ),
                                                            const Icon(Icons.calendar_month, color: blue3F9D, size: 15),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                    if (provider.shiftingDateError != null)
                                                      Padding(
                                                        padding: const EdgeInsets.only(top: 5, left: 8),
                                                        child: Text(
                                                          provider.shiftingDateError!,
                                                          style: const TextStyle(color: Colors.red, fontSize: 10),
                                                        ),
                                                      ),
                                                  ],
                                                );
                                              },
                                            ),

                                          ),
                                          const SizedBox(width: 10),
                                          Expanded(
                                            child: Container(
                                              padding: const EdgeInsets.symmetric(vertical: 10),
                                              height: height / 22,
                                              decoration: BoxDecoration(
                                                color: whiteFFFF,
                                                borderRadius: BorderRadius.circular(12),
                                              ),
                                              child: TextFormField(
                                                validator: (value) {
                                                  if (value == null || value.isEmpty) {
                                                    return 'This cannot be empty';
                                                  }
                                                  return null;
                                                },
                                                controller: provider.bottlesNeededShiftCustomerController,
                                                decoration: textFieldDecoration,
                                                style: textFieldStyle,
                                                keyboardType: TextInputType.number,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      sizedBoxHT10,
                                      Row(
                                        children: [
                                          RichText(
                                            text: TextSpan(
                                              text: 'Building Name',
                                              style: TextStyle(
                                                fontSize: font10,
                                                fontWeight: wt400,
                                                color: grey9B9B,
                                              ),
                                              children: const [
                                                TextSpan(
                                                  text: ' *',
                                                  style: TextStyle(
                                                    color: Colors.red,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),

                                        ],
                                      ),
                                      sizedBoxHT10,
                                      Container(
                                        padding: const EdgeInsets.symmetric(vertical: 10),
                                        height: height / 22,
                                        width: MediaQuery.of(context).size.width * 0.45,
                                        decoration: BoxDecoration(
                                          color: whiteFFFF,
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        child: TextFormField(
                                          validator: (value) {
                                            if (value == null || value.isEmpty) {
                                              return 'This cannot be empty';
                                            }
                                            return null;
                                          },
                                          controller: provider.buildingNameShiftCustomerController,
                                          decoration: textFieldDecoration,
                                          style: textFieldStyle,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                    text: "Upload Photo",
                                    fontSize: font11,
                                    color: grey5454,
                                    fontweight: wt400,
                                  ),
                                  sizedBoxHT5,
                                  Consumer<CustomerCareWebMainProvider>(
                                    builder: (context, value12, child) {
                                      return value12.selectedShiftLocationImage != null
                                          ? GestureDetector(
                                        onTap: () {
                                          value12.pickTicketImage(context, "shift_location","",0);
                                        },
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(vertical: 10),
                                          height: height / 4,
                                          width: width/4,
                                          // width: formElementWidth,
                                          decoration: BoxDecoration(
                                            color: whiteF4F4,
                                            borderRadius: BorderRadius.circular(12),
                                          ),
                                          child: Image.memory(
                                            value12.selectedShiftLocationImage!,
                                            fit: BoxFit.contain,
                                          ),
                                        ),
                                      )
                                          : InkWell(
                                        onTap: () {
                                          value12.pickTicketImage(context, "shift_location","",0);
                                        },
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                                          height: height / 15.5,
                                          width: width/4,
                                          // width: formElementWidth,
                                          decoration: BoxDecoration(
                                            color: blueDBF3,
                                            borderRadius: BorderRadius.circular(12),
                                          ),
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Align(
                                                alignment: Alignment.centerLeft,
                                                child: Text_Widget(
                                                  text: "Upload Photo",
                                                  fontSize: font11,
                                                  fontweight: wt400,
                                                  color: black1111,
                                                ),
                                              ),
                                              Icon(Icons.add_photo_alternate_outlined, color: violet3F9D,)
                                            ],
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),
                            Column(
                              children: [
                                sizedBoxHT20,
                                // InkWell(
                                //   onTap: () {
                                //     provider.selectionOnProduct();
                                //   },
                                //   child: Container(
                                //     height: height / 23,
                                //     width: width,
                                //     decoration: BoxDecoration(
                                //       color: whiteFFFF,
                                //       borderRadius: BorderRadius.circular(12),
                                //     ),
                                //     child: Padding(
                                //       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                                //       child: Row(
                                //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                //         children: [
                                //           Text_Widget(
                                //             text: "Order",
                                //             fontSize: font11,
                                //             fontweight: wt700,
                                //             color: black1111,
                                //           ),
                                //           provider.isOrderclicked?
                                //           const Icon(Icons.keyboard_arrow_up_sharp)
                                //               : const Icon(Icons.keyboard_arrow_down)
                                //         ],
                                //       ),
                                //     ),
                                //   ),
                                // ),
                                // sizedBoxHT10,
                                // provider.isOrderclicked==true?
                                // Container(
                                //   width: width,
                                //   padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
                                //   decoration: BoxDecoration(
                                //     color: const Color(0xffF4F4F4),
                                //     borderRadius: BorderRadius.circular(23),
                                //   ),
                                //   child: Column(
                                //     mainAxisSize: MainAxisSize.min,
                                //     children: [
                                //       sizedBoxHT5,
                                //       Row(
                                //         children: [
                                //           Text_Widget(
                                //             text: "Delivery Date",
                                //             fontSize: font12,
                                //             fontweight: wt400,
                                //             color: grey9B9B,
                                //           ),
                                //         ],
                                //       ),
                                //       sizedBoxHT10,
                                //       Container(
                                //         padding: const EdgeInsets.symmetric(vertical: 13),
                                //         decoration: BoxDecoration(
                                //           color: Colors.white,
                                //           borderRadius: BorderRadius.circular(12),
                                //         ),
                                //         child: Padding(
                                //           padding: const EdgeInsets.symmetric(horizontal: 10),
                                //           child: Row(
                                //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                //             children: [
                                //               Text(
                                //                 provider.selectedDate != null
                                //                     ? "${provider.selectedDate!.day}/${provider.selectedDate!.month}/${provider.selectedDate!.year}"
                                //                     : "Delivery Date",
                                //                 style: const TextStyle(
                                //                   fontSize: 12,
                                //                   fontWeight: FontWeight.w400,
                                //                   color: Colors.black,
                                //                 ),
                                //               ),
                                //               GestureDetector(
                                //                 onTap: () async {
                                //                   DateTime? pickedDate = await showDatePicker(
                                //                     context: context,
                                //                     initialDate: DateTime.now(),
                                //                     firstDate: DateTime(2000),
                                //                     lastDate: DateTime(2101),
                                //                   );
                                //                   if (pickedDate != null) {
                                //                     provider.updateDate(pickedDate);
                                //                   }
                                //                 },
                                //                 child: const Icon(
                                //                   Icons.calendar_month,
                                //                   color: Colors.blue,
                                //                   size: 15,
                                //                 ),
                                //               ),
                                //             ],
                                //           ),
                                //         ),
                                //       ),
                                //       sizedBoxHT5,
                                //       provider.selectedProductsForCC.isNotEmpty
                                //           ? ListView.builder(
                                //         shrinkWrap: true,
                                //         physics: const NeverScrollableScrollPhysics(),
                                //         itemCount: provider.selectedProductsForCC.where((product) => product.productName != "Empty Five Gallon Bottle").length,
                                //         itemBuilder: (context, index) {
                                //           final filteredProducts = provider.selectedProductsForCC.where((product) => product.productName != "Empty Five Gallon Bottle").toList();
                                //           final product = filteredProducts[index];
                                //           return Container(
                                //             padding: const EdgeInsets.symmetric(vertical: 4),
                                //             margin: const EdgeInsets.symmetric(vertical: 4),
                                //             decoration: BoxDecoration(
                                //               color: whiteFFFF,
                                //               borderRadius: BorderRadius.circular(12),
                                //             ),
                                //             child: Padding(
                                //               padding: const EdgeInsets.symmetric(
                                //                 horizontal: 10,
                                //                 vertical: 12,
                                //               ),
                                //               child: Column(
                                //                 children: [
                                //                   Row(
                                //                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                //                     children: [
                                //                       Text_Widget(
                                //                         text: product.productName!,
                                //                         fontSize: font14,
                                //                         fontweight: wt500,
                                //                         color: blue3F9D,
                                //                       ),
                                //                       Text_Widget(
                                //                         text: product.displayPrice,
                                //                         fontSize: font14,
                                //                         fontweight: wt500,
                                //                         color: blue3F9D,
                                //                       ),
                                //                     ],
                                //                   ),
                                //                   sizedBoxHT15,
                                //                   Row(
                                //                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                //                     children: [
                                //                       Row(
                                //                         children: [
                                //                           const Icon(Icons.sell_outlined, size: 17),
                                //                           sizedBoxWT10,
                                //                           Text_Widget(
                                //                             text: "Sales",
                                //                             fontSize: font12,
                                //                             fontweight: wt600,
                                //                             color: black1111,
                                //                           ),
                                //                         ],
                                //                       ),
                                //                       Row(
                                //                         children: [
                                //                           GestureDetector(
                                //                             onTap: () {
                                //                               print(index);
                                //                               print("asdasdasdads");
                                //                               print(provider.selectedProductsForCC.length.toString() + "asdvascasd");
                                //                               provider.decrement(index);
                                //                               provider.selectedProducts[index].proQuantity.text =
                                //                                   provider.getCount(index).toStringAsFixed(1);
                                //                             },
                                //                             child: const CircleAvatar(
                                //                               backgroundColor: blueF3FF,
                                //                               radius: 12,
                                //                               child: Icon(
                                //                                 Icons.remove,
                                //                                 color: blue3F9D,
                                //                                 size: 15,
                                //                               ),
                                //                             ),
                                //                           ),
                                //                           sizedBoxWT10,
                                //                           SizedBox(
                                //                             width: 50,
                                //                             child: TextField(
                                //                               controller: provider.selectedProducts[index].proQuantity,
                                //                               keyboardType: const TextInputType.numberWithOptions(decimal: true),
                                //                               textAlign: TextAlign.center,
                                //                               style: TextStyle(
                                //                                 fontSize: font14,
                                //                                 fontWeight: FontWeight.w500,
                                //                                 color: black1111,
                                //                               ),
                                //                               decoration: const InputDecoration(
                                //                                 border: InputBorder.none,
                                //                                 contentPadding: EdgeInsets.zero,
                                //                               ),
                                //                               inputFormatters: [
                                //                                 FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}')),
                                //                               ],
                                //                               onChanged: (newValue) {
                                //                                 final parsedValue = double.tryParse(newValue) ?? 1.0;
                                //                                 provider.updateQuantity(index, parsedValue);
                                //                               },
                                //                             ),
                                //                           ),
                                //                           sizedBoxWT10,
                                //                           GestureDetector(
                                //                             onTap: () {
                                //                               provider.increment(index);
                                //                               provider.selectedProducts[index].proQuantity.text =
                                //                                   provider.getCount(index).toStringAsFixed(1);
                                //                             },
                                //                             child: const CircleAvatar(
                                //                               radius: 12,
                                //                               backgroundColor: blueF3FF,
                                //                               child: Icon(
                                //                                 Icons.add,
                                //                                 color: blue3F9D,
                                //                                 size: 15,
                                //                               ),
                                //                             ),
                                //                           ),
                                //                         ],
                                //                       ),
                                //                     ],
                                //                   ),
                                //                 ],
                                //               ),
                                //             ),
                                //           );
                                //         },
                                //       )
                                //           : const Text("No Products"),
                                //       sizedBoxHT10,
                                //       // AddOtherProductDropDown(region: region, from: '',),
                                //
                                //       sizedBoxHT15,
                                //     ],
                                //   ),
                                // ):const SizedBox(),
                                // Row(
                                //   children: [
                                //     const Icon(
                                //       Icons.verified,
                                //       color: greenC759,
                                //       size: 17,
                                //     ),
                                //     sizedBoxWT5,
                                //     Text_Widget(
                                //       text: "Very Urgent Order",
                                //       fontSize: font10,
                                //       fontweight: wt500,
                                //       color: grey5454,
                                //     )
                                //   ],
                                // ),
                                sizedBoxHT10,
                                // const PaymentType_Widget(),
                                const AssigncheckboxforcustomerShiftLocation(),
                                Consumer<CustomerCareWebMainProvider>(
                                    builder: (context1, provider, child) {
                                      return Align(
                                          alignment: Alignment.bottomLeft,
                                          child: Text( provider.selectedAgents.map((a) => a.agentName).join(', ')));
                                    }
                                ),
                                sizedBoxHT25,
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    InkWell(
                                      onTap: () {
                                        finish(context);
                                      },
                                      child: Container(
                                        height:48,
                                        width: width / 3.9,
                                        decoration: BoxDecoration(
                                          color: whiteFFFF,
                                          borderRadius: BorderRadius.circular(25),
                                          boxShadow: [
                                            BoxShadow(
                                                color: Colors.black12,
                                                blurStyle: BlurStyle.outer,
                                                blurRadius: 5

                                            )
                                          ],
                                          border: Border.all(
                                            color: black0000.withAlpha(20),
                                          ),
                                        ),
                                        child: Center(
                                          child: Text_Widget(
                                            text: "Cancel",
                                            fontSize: font11,
                                            fontweight: wt600,
                                            color: blue3F9D,
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 15,),
                                    Consumer<CustomerCareWebMainProvider>(
                                      builder: (context1, value10, child) {
                                        return InkWell(
                                          onTap: () async {
                                            if (!_formKey.currentState!.validate()) return;

                                            if (provider.shiftingDate == null) {
                                              provider.setShiftingDateError("Please select a shifting date");
                                              return;
                                            } else {
                                              provider.setShiftingDateError(null);
                                            }
                                            final jobRoleError = provider.jobRollValidationShiftLocations();
                                            if (jobRoleError != null) {

                                              showDialog(
                                                context: context,
                                                builder: (context) => AlertDialog(
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius: BorderRadius.circular(15),
                                                  ),
                                                  backgroundColor: Colors.white,
                                                  title: const Row(
                                                    children: [
                                                      Icon(Icons.warning_amber_rounded, color: Colors.orange),

                                                    ],
                                                  ),
                                                  content: Text(
                                                    jobRoleError,
                                                    style: const TextStyle(fontSize: 14, color: Colors.black87,fontWeight: FontWeight.bold),
                                                  ),
                                                  actions: [
                                                    TextButton(
                                                      onPressed: () => Navigator.pop(context),
                                                      child: const Text(
                                                        "OK",
                                                        style: TextStyle(
                                                          fontWeight: FontWeight.w600,
                                                          color: Colors.blue,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              );

                                              return;
                                            }
                                            final selectedRegion = provider.regionsList.any((region) => region.isSelected);

                                            if (!selectedRegion) {
                                              ScaffoldMessenger.of(context).showSnackBar(
                                                const SnackBar(
                                                  content: Text("Please select a region"),
                                                  backgroundColor: Colors.red,
                                                ),
                                              );
                                              return;
                                            }

                                            String? error = value10.jobRollValidationShiftLocation(selectedAgents: provider.selectedAgents);

                                            TicketResult result;
                                            if (isEditing) {
                                              result = await value10.editShiftLocation(cusID, "SHIFT_LOCATION", docId!, context, routeId);
                                            } else {
                                              result = await value10.addShiftLocation(cusID, context, routeId);
                                            }

                                            ScaffoldMessenger.of(context).showSnackBar(
                                              SnackBar(
                                                content: Text(result.message),
                                                backgroundColor: result.success ? Colors.green : Colors.red,
                                                duration: const Duration(seconds: 2),
                                              ),
                                            );

                                            if (result.success) {
                                              value10.clearShiftCustomer();
                                              Navigator.of(context).pop();
                                            }
                                          },

                                          //                   onTap: () async {
                        //                     final selectedRegion = provider.regionsList.any((region) => region.isSelected);
                        //
                        //                     if (!selectedRegion) {
                        //                       ScaffoldMessenger.of(context).showSnackBar(
                        //                         const SnackBar(
                        //                           content: Text("Please select a region"),
                        //                           backgroundColor: Colors.red,
                        //                         ),
                        //                       );
                        //                       return;
                        //                     }
                        //                     String? error = value10.jobRollValidationShiftLocation(selectedAgents: provider.selectedAgents);
                        //
                        //                     // if (error == null) {
                        //                       TicketResult result;
                        //                       if (isEditing) {
                        //                         result = await value10.editShiftLocation(cusID, "SHIFT_LOCATION", docId!, context,routeId);
                        //                       } else {
                        //                         result = await value10.addShiftLocation(cusID, context,routeId);
                        //                       }
                        //
                        //                       ScaffoldMessenger.of(context).showSnackBar(
                        //                         SnackBar(
                        //                           content: Text(result.message),
                        //                           backgroundColor: result.success ? Colors.green : Colors.red,
                        //                           duration: const Duration(seconds: 2),
                        //                         ),
                        //                       );
                        //
                        //                       if (result.success) {
                        //                         value10.clearShiftCustomer();
                        //                         Navigator.of(context).pop();
                        //                       }
                        //                     // }
                        //                     // else {
                        //                     //   ScaffoldMessenger.of(context).showSnackBar(
                        //                     //     SnackBar(
                        //                     //       content: Text(error),
                        //                     //       backgroundColor: Colors.red,
                        //                     //       duration: const Duration(seconds: 2),
                        //                     //     ),
                        //                     //   );
                        //                     // }
                        // },
                                          child: Container(
                                            height:48,
                                            width: width / 3.9,
                                            decoration: BoxDecoration(
                                              color: blue3F9D,
                                              boxShadow: [
                                                BoxShadow(
                                                    color: Colors.black12,
                                                    blurStyle: BlurStyle.outer,
                                                    blurRadius: 5

                                                )
                                              ],
                                              borderRadius: BorderRadius.circular(25),
                                            ),
                                            child: Center(
                                              child: Text_Widget(
                                                text: "Submit",
                                                fontSize: font11,
                                                fontweight: wt600,
                                                color: whiteFFFF,
                                              ),
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }


}

class AssigncheckboxforcustomerShiftLocation extends StatelessWidget {
  const AssigncheckboxforcustomerShiftLocation({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<CustomerCareWebMainProvider>(
      builder: (context, provider, child) {
        if (provider.isLoadingJobRoles) {
          return const Center(child: CircularProgressIndicator());
        }
        if (provider.hasError) {
          return Center(child: Text('Error: ${provider.errorMessage}'));
        }
        if (provider.fetchShiftLocationJobRolesList.isEmpty) {
          return const Center(child: Text('No job roles available'));
        }

        return Column(
          children: [
            for (int i = 0; i < provider.fetchShiftLocationJobRolesList.length; i += 4)
              Row(
                children: [
                  for (int j = 0; j < 4 && (i + j) < provider.fetchShiftLocationJobRolesList.length; j++) ...[
                    _buildCheckbox(context, provider, i + j),
                    if (j < 4 && (i + j + 1) < provider.fetchShiftLocationJobRolesList.length) sizedBoxWT25,
                  ],
                ],
              ),
          ],
        );
      },
    );
  }

  Widget _buildCheckbox(BuildContext context, CustomerCareWebMainProvider provider, int index) {
    return Row(
      children: [
        Transform.scale(
          scale: 0.99,

          child: Consumer<ActivityLogsProvider>(
              builder: (context,value,child) {
                return Checkbox(
                  value: provider.fetchShiftLocationJobRolesList[index].isJobRollSelected,
                  activeColor: blue8ED0,
                  onChanged: (bool? newValue) async {
                    if (newValue == true) {
                      provider.selectedAgents.clear();
                      provider. selectedAll = false;
                      provider.notifyListeners();
                      provider.selectSingleRoleShiftLocation(index);
                      if(provider.fetchShiftLocationJobRolesList[index].jobRollName=='Sales Manager'){
                        await provider.fetchSalesMangerData('',context,value.selectedCustomerRouteId);
                        print("im seletceddddddd ");

                        selectStaffListShiftLocation(context,'');
                      }

                      print("vmbjdd "+provider.fetchShiftLocationJobRolesList[index].jobRollID.toString());// Call method to select only this role
                    }
                  },
                );
              }
          ),
        ),
        Text_Widget(
          text: provider.fetchShiftLocationJobRolesList[index].jobRollName,
          fontSize: font16,
          fontweight: wt400,
          color: black1111,
        ),
      ],
    );
  }
}
void selectStaffListShiftLocation(BuildContext context, String customer) {
  var height = MediaQuery.of(context).size.height;

  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      return Dialog(
        backgroundColor: Colors.transparent, // to avoid double shadow
        child: Consumer<CustomerCareWebMainProvider>(
          builder: (context1, provider, child) {
            return Container(
              width: 350,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  /// Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Assign to',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          if (provider.fetchShiftLocationJobRolesList.isNotEmpty) {
                            provider.fetchShiftLocationJobRolesList[0].isJobRollSelected = false;
                            provider.selectedAgents.clear();
                            provider.selectedAll = false;
                            provider.notifyListeners();
                          }
                          Navigator.pop(context);
                        } ,
                        child: const Icon(Icons.close, size: 20),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  provider.isLoadingAgents
                      ? const Center(child: CircularProgressIndicator(color: Colors.blue))
                      : Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SizedBox(
                      height: 250,
                      child: ListView.builder(
                        shrinkWrap: true,
                        physics: const ScrollPhysics(),
                        itemCount: provider.salesAgentList.length + 1, // +1 for "All"
                        itemBuilder: (context, index) {
                          if (index == 0) {
                            // All Option
                            final isSelected = provider.selectedAll;
                            return GestureDetector(
                              onTap: () {
                                provider.selectAllAgents();
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
                                decoration: BoxDecoration(
                                  color: isSelected ? const Color(0xffDBF3FF) : Colors.transparent,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Text(
                                  "All Sales Managers",
                                  style: TextStyle(color: Color(0xff545454), fontWeight: FontWeight.w400, fontSize: 14),
                                ),
                              ),
                            );
                          } else {
                            final agent = provider.salesAgentList[index - 1];
                            final isSelected = provider.isAgentSelected(agent);

                            return GestureDetector(
                              onTap: () {
                                provider.toggleAgentSelection(agent);
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
                                decoration: BoxDecoration(
                                  color: isSelected ? const Color(0xffDBF3FF) : Colors.transparent,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(
                                  agent.agentName,
                                  style: const TextStyle(color: Color(0xff545454), fontWeight: FontWeight.w400, fontSize: 14),
                                ),
                              ),
                            );
                          }
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          height: 45,
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(30),
                          ),
                          alignment: Alignment.centerLeft,
                          child: Text(
                            provider.selectedAll
                                ? "All Sales Managers"
                                : provider.selectedAgents.map((a) => a.agentName).join(', '),
                            style: const TextStyle(color: Color(0xff545454), fontSize: 12, fontWeight: FontWeight.w400),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      GestureDetector(
                        onTap: () {
                          if (provider.selectedAgents.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Please assign to at least one staff"),
                                backgroundColor: Colors.red,
                              ),
                            );
                          } else {
                            Navigator.pop(context); // close the dialog
                            // Proceed with assignment logic here
                          }

                          // Send selected agents logic
                        },
                        child: CircleAvatar(
                          backgroundColor: Colors.indigo,
                          radius: 22,
                          child: const Icon(Icons.send, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            );
          },
        ),
      );
    },
  );


  /// Buttons
  // Row(
  //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //   children: [
  //     /// To All
  //     Expanded(
  //       child: ElevatedButton(
  //         onPressed: () {
  //           provider.addCustomerMessageToFirestore(
  //             customerId: customer,
  //             context: context,
  //             from: "ToAll",
  //           );
  //         },
  //         style: ElevatedButton.styleFrom(
  //           backgroundColor: Colors.blue,
  //           foregroundColor: Colors.white,
  //           shape: RoundedRectangleBorder(
  //             borderRadius: BorderRadius.circular(30),
  //           ),
  //           padding: const EdgeInsets.symmetric(vertical: 12),
  //         ),
  //         child: const Text("To All"),
  //       ),
  //     ),
  //
  //     const SizedBox(width: 12),
  //
  //     /// Submit
  //     Expanded(
  //       child: ElevatedButton(
  //         onPressed: provider.selectedAgent == null
  //             ? null
  //             : () {
  //           provider.addCustomerMessageToFirestore(
  //             customerId: customer,
  //             context: context,
  //             from: "ToOne",
  //             selectedAgentID: provider.selectedAgent!.agentID,
  //           );
  //         },
  //         style: ElevatedButton.styleFrom(
  //           backgroundColor: provider.selectedAgent == null
  //               ? Colors.grey[300]
  //               : Colors.grey[600],
  //           foregroundColor: Colors.white,
  //           shape: RoundedRectangleBorder(
  //             borderRadius: BorderRadius.circular(30),
  //           ),
  //           padding: const EdgeInsets.symmetric(vertical: 12),
  //         ),
  //         child: const Text("Submit"),
  //       ),
  //     ),
  //   ],
  // ),

  //         Consumer<CustomerCareWebMainProvider>(
//           builder: (context1, value100, child) {
//             return SizedBox(
//               width: 300,
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   CallBackScreen(customer: customer),
//                   const SizedBox(height: 10),
// /*
//                   InkWell(
//                     onTap: value100.selectedAgent == null
//                         ? null
//                         : () {
//                       // value100.addCustomerMessageToFirestore(
//                       //   customerId: customer,
//                       //   context: context,
//                       //   agent: value100.selectedAgent!,
//                       // );
//                     },
//                     child: Container(
//                       width: 100,
//                       height: height / 27,
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(20),
//                         color: blue3F9D,
//                       ),
//                       child: Center(
//                         child: Text_Widget(
//                           text: "Save",
//                           fontSize: font10,
//                           fontweight: wt500,
//                           color: whiteFFFF,
//                         ),
//                       ),
//                     ),
//                   ),
// */
//                 ],
//               ),
//             );
//           },
//         ),
}