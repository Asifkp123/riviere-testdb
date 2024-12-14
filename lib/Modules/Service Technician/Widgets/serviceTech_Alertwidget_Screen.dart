import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Service%20Technician/controllers/serviceTech_Provider.dart';
import 'package:riviere/Modules/Service%20Technician/views/homeScreen/serviceTechnician_HomeScreen.dart';

import '../../../Constants/fontSize.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import '../views/homeScreen/facilityPickedUpServiceDetails_Screen.dart';
import '../views/homeScreen/salesPending_ServiceDetailsInvoice_Screen.dart';

void dateTimeUpdateAlertDialog(BuildContext context) {
  Future<void> _selectDate(BuildContext context) async {
    final homeProvider = Provider.of<ServiceTechProvider>(context, listen: false);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: homeProvider.selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );

    if (picked != null && picked != homeProvider.selectedDate) {
      homeProvider.updateDate(picked);
    }
  }

  Future<void> _selectTime(BuildContext context) async {
    final homeProvider = Provider.of<ServiceTechProvider>(context, listen: false);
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
        insetPadding: const EdgeInsets.symmetric(horizontal: 12,vertical: 10),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        content:   Consumer<ServiceTechProvider>(
          builder: (context,SerTechPro,_) {
            return Container(
              width: width,
              // padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(22),
                  color: whiteFFFF
              ),
              child: Column(mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text_Widget(
                    text: "Add Estimate Date & Time", fontSize: 14,
                    fontweight: FontWeight.w600,color: black1111,),
                  SizedBox(height: 20,),
                  Padding(
                    padding: const EdgeInsets.only(left: 2),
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
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        height: 45,
                        width: width / 1.6,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: greyEBEB,
                        ),
                        child: TextFormField(
                          controller:SerTechPro.selectedDateController,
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
                          padding:
                          EdgeInsets.symmetric(vertical: 10.5, horizontal: 12),
                          decoration: BoxDecoration(
                            color: greyEBEB,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child:  Center(
                              child: Icon(
                                Icons.calendar_month_outlined,
                                color: black1111,
                                size: 25,
                              )),
                        ),
                      )

                    ],
                  ),
                  SizedBox(height: 10,),
                  Padding(
                    padding: const EdgeInsets.only(left: 2),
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
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                              borderSide: BorderSide(color: Colors.transparent), // Remove border here
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(color: Colors.transparent), // Remove border here
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(color: Colors.transparent), // Remove border here
                            ),
                            disabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(color: Colors.transparent), // Remove border here
                            ),
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: ()=>_selectTime(context),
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
                  Container(
                    height: 37,
                    child: Row(mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          width: width/2.6,
                          padding: const EdgeInsets.symmetric(vertical: 10,),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(50),
                              color: whiteF4F4,
                              border: Border.all(color: blue2C3F,width: 1)
                          ),
                          child:  Center(
                            child: Text_Widget(
                              text: 'Cancel',
                              fontSize: font14,
                              color: blue2C3F,
                              fontweight: wt600,),
                          ),

                        ),

                       Container(
                            width: width/2.6,
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(50),
                                color: blue2C3F
                            ),
                            child: Center(
                              child: Text_Widget(
                                text: 'Update',
                                fontSize: font14,
                                color: whiteFFFF,
                                fontweight: wt600,),
                            ),
                          ),
                      ],
                    ),
                  )
                ],
              ),
            );
          }
        ),
      );
    },
  );
}
void servicedSuccessAlertDialog(BuildContext context) {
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
            builder: (context) =>  ServiceTechnicianHomeScreen(selectedServiceCategory: "Serviced",),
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
                "assets/images/Comfirm_Successfull.gif",
                scale: 7,
              ),
               Text(
                'Serviced',
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: black1111
                ),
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
void salesPendingSuccessAlertDialog(BuildContext context) {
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
            builder: (context) => SalesPendingServiceDetailsInvoiceScreen(),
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
          child: Column(mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                "assets/images/Comfirm_Successfull.gif",
                scale: 7,
              ),
               Text(
                'Serviced',
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: black1111
                ),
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

void alertScanQr(BuildContext context){
  showDialog(
      context: context,
      builder: (context){
        var height = MediaQuery.of(context).size.height;
        var width = MediaQuery.of(context).size.width;
        return AlertDialog(
          backgroundColor: greyF3F3,
          insetPadding: const EdgeInsets.symmetric(horizontal: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          content: Container(
              child: Column(crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
               Text_Widget(
                   text: "Product Serial Number",
                   fontSize: 12,
                 fontweight: FontWeight.w400,
                 color: grey5454,
               ),
                  Text_Widget(
                   text: "RD987456321359",
                   fontSize: 16,
                 fontweight: FontWeight.w500,
                 color: black1111,
               ),
                  sizedBoxHT16,
                  Container(
                    height: 37,
                    child: Row(mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        InkWell(
                          onTap:(){
                            finish(context);
                          },
                          child: Container(
                            width: width/2.55,
                            padding: const EdgeInsets.symmetric(vertical: 10,),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(50),
                                color: whiteF4F4,
                                border: Border.all(color: blue2C3F,width: 1)
                            ),
                            child:  Center(
                              child: Text_Widget(
                                text: 'Cancel',
                                fontSize: font14,
                                color: blue2C3F,
                                fontweight: wt600,),
                            ),

                          ),
                        ),
                        sizedBoxWT8,

                        InkWell(
                          onTap: (){
                            callNextReplacement(ServiceDetailsScreen2(), context);
                          },
                          child: Container(
                            width: width/2.55,
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(50),
                                color: blue2C3F
                            ),
                            child: Center(
                              child: Text_Widget(
                                text: 'Conform',
                                fontSize: font14,
                                color: whiteFFFF,
                                fontweight: wt600,),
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