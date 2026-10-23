import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Service%20Technician/controllers/serviceTech_Provider.dart';
import 'package:riviere/Modules/Service%20Technician/views/homeScreen/serviceTechnician_HomeScreen.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../Constants/fontSize.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Models/productModel.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import '../../Salesman/controllers/ServiceRequestControllers.dart';
import '../../Salesman/models/serviceRequestSalesman.dart';
import '../../Salesman/views/homeScreen/views/phoneOrderScreen/scanqrforreplace.dart';
import '../../Salesman/views/homeScreen/views/phoneOrderScreen/service_screen_for_phone_orders.dart';
import '../../Salesman/views/homeScreen/views/phoneOrderScreen/standby_for_product.dart';
import '../../Salesman/views/serviceAgreementScreen/views/Service Agreement For PhoneOrder.dart';
import '../views/homeScreen/facilityPickedUpServiceDetails_Screen.dart';
import '../views/homeScreen/salesPending_ServiceDetailsInvoice_Screen.dart';

void dateTimeUpdateAlertDialog(
    BuildContext context, String from, String requestId, String serialNo) {
  Future<void> _selectDate(BuildContext context) async {
    final homeProvider =
        Provider.of<ServiceTechProvider>(context, listen: false);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: homeProvider.selectedDate,
      lastDate: DateTime(2200),
      firstDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
              colorScheme: const ColorScheme.light(primary: blue3F9D)),
          child: child!,
        );
      },
    );

    if (picked != null && picked != homeProvider.selectedDate) {
      homeProvider.updateDate(picked);
    }
  }

  Future<void> _selectTime(BuildContext context) async {
    final homeProvider =
        Provider.of<ServiceTechProvider>(context, listen: false);
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (picked != null) {
      homeProvider.updateTime(picked);
    }
  }

  showDialog(
    context: context,
    builder: (context) {
      var height = MediaQuery.of(context).size.height;
      var width = MediaQuery.of(context).size.width;
      return AlertDialog(
        backgroundColor: whiteFFFF,
        insetPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        content: Consumer2<ServiceTechProvider, MainProvider>(
            builder: (context, SerTechPro, mainPro, _) {
          return Container(
            width: width,
            // padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22), color: whiteFFFF),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text_Widget(
                  text: from == "IN_PROGRESS"
                      ? "Edit Estimate Date & Time"
                      : "Add Estimate Date & Time",
                  fontSize: 14,
                  fontweight: FontWeight.w600,
                  color: black1111,
                ),
                const SizedBox(
                  height: 20,
                ),
                const Padding(
                  padding: EdgeInsets.only(left: 2),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text_Widget(
                      text: "Date",
                      fontSize: 14,
                      fontweight: FontWeight.w400,
                      color: grey9B9B,
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      height: 45,
                      width: width / 1.6,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: greyEBEB,
                      ),
                      child: TextFormField(
                        controller: SerTechPro.selectedDateController,
                        decoration: InputDecoration(
                          hintText: "Set Date",
                          hintStyle: GoogleFonts.poppins(
                            fontWeight: FontWeight.w400,
                            fontSize: 14,
                            color: grey9B9B,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.transparent),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.transparent),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.transparent),
                          ),
                          disabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.transparent),
                          ),
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () => _selectDate(context),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 10.5, horizontal: 12),
                        decoration: BoxDecoration(
                          color: greyEBEB,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Center(
                            child: Icon(
                          Icons.calendar_month_outlined,
                          color: black1111,
                          size: 25,
                        )),
                      ),
                    )
                  ],
                ),
                const SizedBox(
                  height: 10,
                ),
                const Padding(
                  padding: EdgeInsets.only(left: 2),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text_Widget(
                      text: "Time",
                      fontSize: 14,
                      fontweight: FontWeight.w400,
                      color: grey9B9B,
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      height: 45,
                      width: width / 1.6,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: greyEBEB,
                      ),
                      child: TextFormField(
                        controller: SerTechPro.selectedTimeController,
                        decoration: InputDecoration(
                          hintText: "Set Time",
                          hintStyle: GoogleFonts.poppins(
                            fontWeight: FontWeight.w400,
                            fontSize: 14,
                            color: grey9B9B,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                                color:
                                    Colors.transparent), // Remove border here
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                                color:
                                    Colors.transparent), // Remove border here
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                                color:
                                    Colors.transparent), // Remove border here
                          ),
                          disabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                                color:
                                    Colors.transparent), // Remove border here
                          ),
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () => _selectTime(context),
                      child: Container(
                        padding:
                            EdgeInsets.symmetric(vertical: 11, horizontal: 15),
                        decoration: BoxDecoration(
                          color: greyEBEB,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                            child: Image.asset(
                          "assets/images/scannerIcon.png",
                          scale: 4.5,
                          color: black1111,
                        )),
                      ),
                    )
                  ],
                ),
                sizedBoxHT15,
                SizedBox(
                  height: 37,
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InkWell(
                        onTap: () {
                          finish(context);
                        },
                        child: Container(
                          width: width / 2.6,
                          padding: const EdgeInsets.symmetric(
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(50),
                              color: whiteF4F4,
                              border: Border.all(color: blue2C3F, width: 1)),
                          child: Center(
                            child: Text_Widget(
                              text: 'Cancel',
                              fontSize: font14,
                              color: blue2C3F,
                              fontweight: wt600,
                            ),
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: () async {
                          final updatedDate = SerTechPro.selectedDate;
                          final updatedTime = SerTechPro.selectedTime;
                          Servicerequestcontrollers servReq =
                              Provider.of<Servicerequestcontrollers>(context,
                                  listen: false);

                          if (updatedDate != null && updatedTime != null) {
                            final updatedDateTime = DateTime(
                                updatedDate.year,
                                updatedDate.month,
                                updatedDate.day,
                                updatedTime.hour,
                                updatedTime.minute);

                            print(updatedDateTime.toString);
                            print("fggggggggggggggggggg $requestId");
                            SerTechPro.updateServicePendingDate(from, serialNo,
                                requestId, updatedDateTime, servReq);
                            finish(context);
                          }
                          // if (from == "POSTPONED") {
                          //   mainPro.setServiceTechCategory("Postponed");
                          // } else {
                          //   mainPro.setServiceTechCategory("In Progress");
                          // }
                        },
                        child: Container(
                          width: width / 2.6,
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(50),
                            color: blue2C3F,
                          ),
                          child: Center(
                            child: Text_Widget(
                              text: 'Update',
                              fontSize: font14,
                              color: whiteFFFF,
                              fontweight: wt600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          );
        }),
      );
    },
  );
}

void showServicedSuccessDialog({
  required BuildContext context,
  required VoidCallback onDismiss,
  String title = "Serviced",
  String message =
      "Your assigned task has been completed successfully. Keep up the excellent work!",
  String imagePath = " assets/images/Comfirm_Successfull-ezgif.com-gif-to-webp-converter.webp",
}) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (dialogContext) {
      final width = MediaQuery.of(context).size.width;

      // Use the screen context, not dialogContext
      Future.delayed(const Duration(seconds: 3), () {
        if (Navigator.of(context).mounted) {
          Navigator.of(context).pop(); // close dialog
          onDismiss();
        }
      });

      return AlertDialog(
        backgroundColor: const Color(0xFFF3F3F3),
        insetPadding: const EdgeInsets.symmetric(horizontal: 20),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        content: SizedBox(
          width: width * 0.7,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                imagePath,
                width: width * 0.3,
                height: width * 0.3,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 15),
              Text(
                title,
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                message,
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                  color: const Color(0xFF545454),
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    },
  );
}

void servicedSuccessAlertDialogForSales(
    BuildContext context,
    String userName,
    String userId,
    String userPhone,
    String userRouteNumber,
    String userRegionId,
    String userRegion,
    String userDesignation,
    String userPhoto) {
  showDialog(
    context: context,
    builder: (context) {
      var height = MediaQuery.of(context).size.height;
      var width = MediaQuery.of(context).size.width;

      Future.delayed(const Duration(seconds: 3), () {
        Navigator.of(context).pop();
        Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => SalesPendingServiceDetailsInvoiceScreen(
                  userId: userId,
                  userName: userName,
                  userPhone: userPhone,
                  userRouteNumber: userRouteNumber,
                  userRegionId: userRegionId,
                  userRegion: userRegion,
                  userDesignation: userDesignation,
                  userPhoto: userPhoto),
            ));
      });

      return AlertDialog(
        backgroundColor: greyF3F3,
        insetPadding: const EdgeInsets.symmetric(horizontal: 15),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        content: Container(
          // height: height/3,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                " assets/images/Comfirm_Successfull-ezgif.com-gif-to-webp-converter.webp",
                scale: 7,
              ),
              Text(
                'Serviced',
                style: GoogleFonts.poppins(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: black1111),
              ),
              Text_Widget(
                text: "Your assigned task has been completed successfully."
                    " Keep up the excellent work!",
                fontSize: 12,
                fontweight: FontWeight.w400,
                color: grey5454,
                textAlign: TextAlign.center,
              )
            ],
          ),
        ),
      );
    },
  );
}

void salesPendingSuccessAlertDialog(
  BuildContext context,
  String userName,
  String userId,
  String userPhone,
  String userRouteNumber,
  String userRegionId,
  String userRegion,
  String userDesignation,
  String userPhoto,
) {
  showDialog(
    context: context,
    builder: (context) {
      var height = MediaQuery.of(context).size.height;
      var width = MediaQuery.of(context).size.width;

      Future.delayed(const Duration(seconds: 3), () {
        Navigator.of(context).pop();
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => SalesPendingServiceDetailsInvoiceScreen(
                userId: userId,
                userName: userName,
                userPhone: userPhone,
                userRouteNumber: userRouteNumber,
                userRegionId: userRegionId,
                userRegion: userRegion,
                userDesignation: userDesignation,
                userPhoto: userPhoto),
          ),
        );
      });

      return AlertDialog(
        backgroundColor: greyF3F3,
        insetPadding: const EdgeInsets.symmetric(horizontal: 15),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        content: Container(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                " assets/images/Comfirm_Successfull-ezgif.com-gif-to-webp-converter.webp",
                scale: 7,
              ),
              Text(
                'Serviced',
                style: GoogleFonts.poppins(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: black1111),
              ),
              Text_Widget(
                text: "Your assigned task has been completed successfully."
                    " Keep up the excellent work!",
                fontSize: 12,
                fontweight: FontWeight.w400,
                color: grey5454,
                textAlign: TextAlign.center,
              )
            ],
          ),
        ),
      );
    },
  );
}

void alertScanQr(
    BuildContext context,
    String userName,
    String userId,
    String userPhone,
    String userRouteNumber,
    String userRegionId,
    String userRegion,
    String userDesignation,
    String userPhoto,
    ServiceRequestSalesMan request,
    String from) {
  showDialog(
      context: context,
      builder: (context) {
        var height = MediaQuery.of(context).size.height;
        var width = MediaQuery.of(context).size.width;
        return AlertDialog(
          backgroundColor: greyF3F3,
          insetPadding: const EdgeInsets.symmetric(horizontal: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          content: Container(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text_Widget(
                  text: "Product Serial Number",
                  fontSize: 12,
                  fontweight: FontWeight.w400,
                  color: grey5454,
                ),
                Text_Widget(
                  text: request.serviceRequestId,
                  fontSize: 16,
                  fontweight: FontWeight.w500,
                  color: black1111,
                ),
                sizedBoxHT16,
                Container(
                  height: 37,
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Consumer2<MainProvider, Servicerequestcontrollers>(
                          builder: (context, mainPro, serReq, _) {
                        return InkWell(
                          onTap: () {
                            print(from + "dsssssssssssss");
                            Navigator.of(context).pop();
                            from == 'Standby'
                                ? callNextReplacement(
                                    ServiceScreenForPhoneOrders(
                                      addedByPhone: userPhone,
                                      addedById: userId,
                                      addedByName: userName,
                                      request: request,
                                      region: userRegion,
                                      regionId: userRegionId,
                                    ),
                                    context)
                                : callNextReplacement(
                                    ServiceTechnicianHomeScreen(
                                      selectedServiceCategory: 'Postponed',
                                      userId: userId,
                                      userName: userName,
                                      userPhone: userPhone,
                                      userRouteNumber: userRouteNumber,
                                      userRegionId: userRegionId,
                                      userRegion: userRegion,
                                      userDesignation: userDesignation,
                                      userPhoto: userPhoto,
                                    ),
                                    context);
                          },
                          child: Container(
                            width: width / 2.55,
                            padding: const EdgeInsets.symmetric(
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(50),
                                color: whiteF4F4,
                                border: Border.all(color: blue2C3F, width: 1)),
                            child: Center(
                              child: Text_Widget(
                                text: 'Cancel',
                                fontSize: font14,
                                color: blue2C3F,
                                fontweight: wt600,
                              ),
                            ),
                          ),
                        );
                      }),
                      sizedBoxWT8,
                      Consumer<Servicerequestcontrollers>(
                          builder: (context, val, child) {
                        return InkWell(
                          onTap: () {
                            print(from + "dsssssssssssss");
                            val.getFiveGallonCounts(request.customerId);
                            Navigator.of(context).pop();
                            from == 'Standby'
                                ? callNextReplacement(
                                    ServiceAgreementForPhoneOrder(
                                      addedByPhone: userPhone,
                                      addedById: userId,
                                      addedByName: userName,
                                      requestId: request.serviceRequestId,
                                      from: 'Standby',
                                      request: request,
                                      region: userRegion,
                                      regionId: userDesignation,
                                      serialNumber: '',
                                      products: ServiceProductModel.empty(),
                                    ),
                                    context)
                                : callNextReplacement(
                                    ServiceDetailsScreen2(
                                        userId: userId,
                                        userName: userName,
                                        userPhone: userPhone,
                                        userRouteNumber: userRouteNumber,
                                        userRegionId: userRegionId,
                                        userRegion: userRegion,
                                        userDesignation: userDesignation,
                                        userPhoto: userPhoto,
                                        request: request,
                                        from: from),
                                    context);
                          },
                          child: Container(
                            width: width / 2.55,
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(50),
                                color: blue2C3F),
                            child: Center(
                              child: Text_Widget(
                                text: 'Confirm',
                                fontSize: font14,
                                color: whiteFFFF,
                                fontweight: wt600,
                              ),
                            ),
                          ),
                        );
                      }),
                    ],
                  ),
                )
              ],
            ),
          ),
        );
      });
}

void alertOtherBrand(
  BuildContext context,
  String userName,
  String userId,
  String userPhone,
  String userRouteNumber,
  String userRegionId,
  String userRegion,
  String userDesignation,
  String userPhoto,
) {
  showDialog(
      context: context,
      builder: (context) {
        var height = MediaQuery.of(context).size.height;
        var width = MediaQuery.of(context).size.width;
        return AlertDialog(
          backgroundColor: greyF3F3,
          insetPadding: const EdgeInsets.symmetric(horizontal: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          content: Container(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "Other Brand Accessory",
                  style: GoogleFonts.roboto(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: black0000,
                  ),
                ),
                sizedBoxHT17,
                RichText(
                    text: TextSpan(children: [
                  TextSpan(
                      text: "Brand Name ",
                      style: GoogleFonts.roboto(
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                        color: grey5454,
                      )),
                  TextSpan(
                      text: "- Samsung",
                      style: GoogleFonts.roboto(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: black1111,
                      ))
                ])),
                sizedBoxHT5,
                RichText(
                    text: TextSpan(children: [
                  TextSpan(
                      text: "Serial Number ",
                      style: GoogleFonts.roboto(
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                        color: grey5454,
                      )),
                  TextSpan(
                      text: "- HA12548795412",
                      style: GoogleFonts.roboto(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: black1111,
                      ))
                ])),
                sizedBoxHT25,
                Container(
                  height: 37,
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InkWell(
                        onTap: () {
                          Navigator.of(context).pop();
                          finish(context);
                        },
                        child: Container(
                          width: width / 2.55,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(50),
                              color: whiteF4F4,
                              border: Border.all(color: blue2C3F, width: 1)),
                          child: Center(
                            child: Text_Widget(
                              text: 'Cancel',
                              fontSize: font14,
                              color: blue2C3F,
                              fontweight: wt600,
                            ),
                          ),
                        ),
                      ),
                      sizedBoxWT8,
                      InkWell(
                        onTap: () {
                          Navigator.of(context).pop();
                          callNextReplacement(
                              ServiceTechnicianHomeScreen(
                                  selectedServiceCategory: "Pending",
                                  userId: userId,
                                  userName: userName,
                                  userPhone: userPhone,
                                  userRouteNumber: userRouteNumber,
                                  userRegionId: userRegionId,
                                  userRegion: userRegion,
                                  userDesignation: userDesignation,
                                  userPhoto: userPhoto),
                              context);
                        },
                        child: Container(
                          width: width / 2.55,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(50),
                              color: blue2C3F),
                          child: Center(
                            child: Text_Widget(
                              text: 'Confirm',
                              fontSize: font14,
                              color: whiteFFFF,
                              fontweight: wt600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        );
      });
}

void alertDialogForPostponed(
  BuildContext context,
  String userName,
  String userId,
  String userPhone,
  String userRouteNumber,
  String userRegionId,
  String userRegion,
  String userDesignation,
  String userPhoto,
  ServiceRequestSalesMan request,
  String remark, // Note: This parameter may be redundant
) {
  final serviceReqPro =
      Provider.of<Servicerequestcontrollers>(context, listen: false);
  List<String> generateReasons() {
    return [
      'Reason 1',
      'Reason 2',
      'Reason 3',
      'Reason 4',
      'Reason 5',
    ];
  }

  // Controller for the Autocomplete reason field
  final TextEditingController reasonController = TextEditingController();

  showDialog(
    context: context,
    builder: (context) {
      var height = MediaQuery.of(context).size.height;
      var width = MediaQuery.of(context).size.width;
      return AlertDialog(
        backgroundColor: whiteFFFF,
        insetPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        content: Consumer<ServiceTechProvider>(
          builder: (context5, serTechPro, _) {
            return Container(
              width: width,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                color: whiteFFFF,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Text_Widget(
                    text: "Add Estimate Date & Time",
                    fontSize: 14,
                    fontweight: FontWeight.w600,
                    color: black1111,
                  ),
                  const SizedBox(height: 20),
                  const Padding(
                    padding: EdgeInsets.only(left: 2),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text_Widget(
                        text: "Date",
                        fontSize: 14,
                        fontweight: FontWeight.w400,
                        color: grey9B9B,
                      ),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        height: 45,
                        width: width / 1.6,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: greyEBEB,
                        ),
                        child: TextFormField(
                          controller: serTechPro.selectedDateController,
                          readOnly: true, // Prevent manual editing
                          decoration: InputDecoration(
                            hintText: "Set Date",
                            hintStyle: GoogleFonts.poppins(
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                              color: grey9B9B,
                            ),
                            border: const OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(12)),
                              borderSide: BorderSide(color: Colors.transparent),
                            ),
                            enabledBorder: const OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(12)),
                              borderSide: BorderSide(color: Colors.transparent),
                            ),
                            focusedBorder: const OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(12)),
                              borderSide: BorderSide(color: Colors.transparent),
                            ),
                            disabledBorder: const OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(12)),
                              borderSide: BorderSide(color: Colors.transparent),
                            ),
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: () =>
                            serTechPro.selectDate(context, 'Postponed'),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 10.5, horizontal: 12),
                          decoration: BoxDecoration(
                            color: greyEBEB,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Center(
                            child: Icon(
                              Icons.calendar_month_outlined,
                              color: black1111,
                              size: 25,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const Padding(
                    padding: EdgeInsets.only(left: 2),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text_Widget(
                        text: "Time",
                        fontSize: 14,
                        fontweight: FontWeight.w400,
                        color: grey9B9B,
                      ),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        height: 45,
                        width: width / 1.6,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: greyEBEB,
                        ),
                        child: TextFormField(
                          controller: serTechPro.selectedTimeController,
                          readOnly: true, // Prevent manual editing
                          decoration: InputDecoration(
                            hintText: "Set Time",
                            hintStyle: GoogleFonts.poppins(
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                              color: grey9B9B,
                            ),
                            border: const OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(12)),
                              borderSide: BorderSide(color: Colors.transparent),
                            ),
                            enabledBorder: const OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(12)),
                              borderSide: BorderSide(color: Colors.transparent),
                            ),
                            focusedBorder: const OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(12)),
                              borderSide: BorderSide(color: Colors.transparent),
                            ),
                            disabledBorder: const OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(12)),
                              borderSide: BorderSide(color: Colors.transparent),
                            ),
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: () => serTechPro.selectTime(context),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 9.5, horizontal: 11),
                          decoration: BoxDecoration(
                            color: greyEBEB,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Center(
                            child: Image.asset(
                              "assets/icons/updateTimeIcon (2).png",
                              scale: 2.8,
                              color: black1111,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const Padding(
                    padding: EdgeInsets.only(left: 2),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text_Widget(
                        text: "Reason",
                        fontSize: 14,
                        fontweight: FontWeight.w400,
                        color: grey9B9B,
                      ),
                    ),
                  ),
                  // Container(
                  //   decoration: const BoxDecoration(
                  //     borderRadius: BorderRadius.all(Radius.circular(12)),
                  //     color: greyEBEB,
                  //   ),
                  //   child: Autocomplete<String>(
                  //     optionsBuilder: (TextEditingValue textEditingValue) {
                  //       return generateReasons()
                  //           .where((String place) => place
                  //           .toLowerCase()
                  //           .contains(textEditingValue.text.toLowerCase()))
                  //           .toList();
                  //     },
                  //     displayStringForOption: (String option) => option,
                  //     fieldViewBuilder: (BuildContext context,
                  //         TextEditingController fieldTextEditingController,
                  //         FocusNode fieldFocusNode,
                  //         VoidCallback onFieldSubmitted) {
                  //       // Initialize once with your external controller's value
                  //       fieldTextEditingController.text = reasonController.text;
                  //
                  //       // Keep both controllers in sync safely
                  //       fieldTextEditingController.addListener(() {
                  //         if (reasonController.text != fieldTextEditingController.text) {
                  //           reasonController.text = fieldTextEditingController.text;
                  //         }
                  //       });
                  //
                  //       return TextField(
                  //         textAlign: TextAlign.left,
                  //         focusNode: fieldFocusNode,
                  //         controller: fieldTextEditingController,
                  //         decoration: InputDecoration(
                  //           contentPadding:
                  //           const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  //           border: const OutlineInputBorder(
                  //             borderRadius: BorderRadius.all(Radius.circular(8)),
                  //             borderSide: BorderSide.none,
                  //           ),
                  //           focusedBorder: const OutlineInputBorder(
                  //             borderRadius: BorderRadius.all(Radius.circular(8)),
                  //             borderSide: BorderSide.none,
                  //           ),
                  //           enabledBorder: const OutlineInputBorder(
                  //             borderRadius: BorderRadius.all(Radius.circular(8)),
                  //             borderSide: BorderSide.none,
                  //           ),
                  //           hintText: "Type here",
                  //           hintStyle: GoogleFonts.poppins(
                  //             color: grey9B9B,
                  //             fontSize: 13,
                  //             fontWeight: wt500,
                  //             height: 0,
                  //           ),
                  //           suffixIcon: GestureDetector(
                  //             onTap: () {
                  //               fieldFocusNode.requestFocus();
                  //             },
                  //             child: const Icon(Icons.keyboard_arrow_down,
                  //                 size: 17, color: black0000),
                  //           ),
                  //         ),
                  //         style: TextStyle(fontWeight: wt400, fontSize: 14),
                  //       );
                  //     },
                  //     onSelected: (String selection) {
                  //       reasonController.text = selection; // Safe update
                  //     },
                  //     optionsViewBuilder: (BuildContext context,
                  //         AutocompleteOnSelected<String> onSelected,
                  //         Iterable<String> options) {
                  //       return Align(
                  //         alignment: Alignment.topLeft,
                  //         child: Material(
                  //           child: Container(
                  //             width: width*.77,
                  //             height: 200,
                  //             color: Colors.white,
                  //             child: ListView.builder(
                  //               padding: const EdgeInsets.all(10.0),
                  //               itemCount: options.length,
                  //               itemBuilder: (BuildContext context, int index) {
                  //                 final String option = options.elementAt(index);
                  //                 return GestureDetector(
                  //                   onTap: () {
                  //                     onSelected(option);
                  //                   },
                  //                   child: Container(
                  //                     color: Colors.white,
                  //                     height: 50,
                  //                     width: width - 30,
                  //                     child: Column(
                  //                       crossAxisAlignment: CrossAxisAlignment.start,
                  //                       children: [
                  //                         Text(option,
                  //                             style: TextStyle(
                  //                                 fontWeight: wt500, color: grey5454)),
                  //                         const SizedBox(height: 10),
                  //                       ],
                  //                     ),
                  //                   ),
                  //                 );
                  //               },
                  //             ),
                  //           ),
                  //         ),
                  //       );
                  //     },
                  //   ),
                  //
                  // ),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 45,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: greyEBEB,
                          ),
                          child: TextFormField(
                            controller: reasonController,
                            readOnly: false, // Prevent manual editing
                            decoration: InputDecoration(
                              hintText: "Type here",
                              hintStyle: GoogleFonts.poppins(
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                                color: grey9B9B,
                              ),
                              border: const OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(12)),
                                borderSide:
                                    BorderSide(color: Colors.transparent),
                              ),
                              enabledBorder: const OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(12)),
                                borderSide:
                                    BorderSide(color: Colors.transparent),
                              ),
                              focusedBorder: const OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(12)),
                                borderSide:
                                    BorderSide(color: Colors.transparent),
                              ),
                              disabledBorder: const OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(12)),
                                borderSide:
                                    BorderSide(color: Colors.transparent),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  sizedBoxHT15,
                  SizedBox(
                    height: 37,
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        InkWell(
                          onTap: () {
                            Navigator.pop(context); // Close the dialog
                          },
                          child: Container(
                            width: width / 2.6,
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(50),
                              color: whiteF4F4,
                              border: Border.all(color: blue2C3F, width: 1),
                            ),
                            child: Center(
                              child: Text_Widget(
                                text: 'Cancel',
                                fontSize: font14,
                                color: blue2C3F,
                                fontweight: wt600,
                              ),
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: () async {
                            final dateStr =
                                serTechPro.selectedDateController.text.trim();
                            final timeStr =
                                serTechPro.selectedTimeController.text.trim();
                            final reason = reasonController.text.trim();

                            // Validate required inputs in one go
                            if ([dateStr, timeStr, reason]
                                .any((e) => e.isEmpty)) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content: Text(
                                        'Please select date, time, and reason')),
                              );
                              return;
                            }

                            // Parse DateTime safely
                            late DateTime eta;
                            try {
                              eta = DateFormat('dd/MM/yyyy hh:mm a')
                                  .parse('$dateStr $timeStr');
                            } catch (_) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content: Text('Invalid date/time format')),
                              );
                              return;
                            }

                            // Debug log
                            debugPrint(
                                "Postponed requestId: ${request.serviceRequestId}");

                            // API call
                            await serviceReqPro.postponedRequest(
                              request.serviceRequestId,
                              eta,
                              reason,
                              request.serialNumber,
                            );

                            // Close current screen(s)
                            Navigator.pop(context);
                            Navigator.pop(context);
                          },
                          child: Container(
                            width: width / 2.6,
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(50),
                              color: blue2C3F,
                            ),
                            child: Center(
                              child: Text_Widget(
                                text: 'Update',
                                fontSize: font14,
                                color: whiteFFFF,
                                fontweight: wt600,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      );
    },
  );

  // Dispose of the reasonController to prevent memory leaks
  // reasonController.dispose();
}
