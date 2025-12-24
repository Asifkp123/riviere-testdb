import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20App/Customer%20Controller/CustomerApp%20Controller.dart';
import 'package:riviere/Modules/Customer%20App/views/SubscriberCustomer/Profile/previousVacationScreen.dart';

import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Customer Controller/subscriberController.dart';
import '../../../widget/containerWidget.dart';
import '../../Login Screen/getOtpScreen.dart';

class MarkVacationScreen extends StatelessWidget {
 String docId;
 bool isEdit;
 MarkVacationScreen({super.key,required this.docId,required this.isEdit});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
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
                  icon: const Icon(
                    Icons.arrow_back_ios,
                    size: 18,
                  ),
                ),
                centerTitle: true,
                title: Text(
                  'Mark Vacation',
                  style: GoogleFonts.poppins(
                    color: Colors.black,
                    fontWeight: wt500,
                    fontSize: width / 22.83,
                  ),
                ),
                backgroundColor:Colors.grey.withOpacity(0.10),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ListView(
                    children: [
                      Container(
                          height: height / 2.5,
                          width: width,
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: whiteFFFF),
                            boxShadow: [
                              const BoxShadow(
                                color: whiteF1F1,
                                blurRadius: 6,
                                spreadRadius: -0.25,
                                offset: Offset(0, 1),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              Center(
                                  child: Image.asset(
                                "assets/gif/mark_vacation.gif",
                                height: height / 4,
                              )),
                              Consumer<CustomerProvider>(
                                  builder: (context,custPro,_) {
                                  return InkWell(
                                    onTap: () {
                                      custPro.fetchCustomerVacations();
                                      callNext(PreviousVacationScreen(customerId: '',), context);
                                    },
                                    child: Container(
                                      height: height / 16,
                                      width: width / 2.2,
                                      decoration: BoxDecoration(
                                        color: whiteFFFF,
                                        borderRadius: BorderRadius.circular(20),
                                        border: Border.all(color: whiteF1F1),
                                      ),
                                      child: const Center(
                                        child: Text_Widget(
                                          text: "Previous Complaints",
                                          fontSize: 12,
                                          fontweight: FontWeight.w600,
                                          color: blue3F9D,
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                    ),
                                  );
                                }
                              ),
                              sizedBoxHT10,
                              const Text_Widget(
                                text:
                                    "Click on Previous History to view previously \nMarked Vacations.",
                                fontSize: 12,
                                fontweight: FontWeight.w400,
                                color: black1111,
                                textAlign: TextAlign.center,
                              ),
                            ],
                          )),
                      sizedBoxHT10,
                      Consumer<CustomerProvider>(
                          builder: (context,custPro,_) {
                        return Container(
                          height: height / 12,
                          width: width,
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: whiteFFFF),
                            boxShadow: [
                              const BoxShadow(
                                color: whiteF1F1,
                                blurRadius: 6,
                                spreadRadius: -0.85,
                                offset: Offset(0, 1),
                              ),
                            ],
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Text_Widget(
                                      text: "From Date",
                                      fontSize: 12,
                                      color: grey9B9B,
                                      fontweight: FontWeight.w300,
                                    ),
                                    Text_Widget(
                                      text:
                                          "${custPro.formattedSelectedFromDate}",
                                      fontSize: 14,
                                      color: black1111,
                                      fontweight: FontWeight.w500,
                                    ),
                                  ],
                                ),
                                Builder(
                                  builder: (context) {
                                    return GestureDetector(
                                        onTap: () {
                                          custPro.selectFromDate(context);
                                        },
                                        child: const Icon(
                                          Icons.calendar_month_outlined,
                                          color: blue3F9D,
                                        ));
                                  }
                                )
                              ],
                            ),
                          ),
                        );
                      }),
                      sizedBoxHT10,
                      Consumer<CustomerProvider>(
                          builder: (context,custPro,_) {
                        return Container(
                          height: height / 12,
                          width: width,
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: whiteFFFF),
                            boxShadow: [
                              const BoxShadow(
                                color: whiteF1F1,
                                blurRadius: 6,
                                spreadRadius: -0.85,
                                offset: Offset(0, 1),
                              ),
                            ],
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Text_Widget(
                                      text: "To Date",
                                      fontSize: 12,
                                      color: grey9B9B,
                                      fontweight: FontWeight.w300,
                                    ),
                                    Text_Widget(
                                      text:
                                          "${custPro.formattedSelectedToDate}",
                                      fontSize: 14,
                                      color: black1111,
                                      fontweight: FontWeight.w500,
                                    ),
                                  ],
                                ),
                                Consumer<CustomerProvider>(
                                  builder: (context,custPro,_) {
                                    return GestureDetector(
                                        onTap: () {
                                          custPro.selectToDate(context);
                                        },
                                        child: const Icon(
                                          Icons.calendar_month_outlined,
                                          color: blue3F9D,
                                        ));
                                  }
                                )
                              ],
                            ),
                          ),
                        );
                      }),
                      sizedBoxHT10,
                      Consumer<CustomerProvider>(
                          builder: (context,custPro,_) {
                            return Container(
                              height: height / 12,
                              width: width,
                              decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(color: whiteFFFF),
                                boxShadow: [
                                  const BoxShadow(
                                    color: whiteF1F1,
                                    blurRadius: 6,
                                    spreadRadius: -0.85,
                                    offset: Offset(0, 1),
                                  ),
                                ],
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        const Text_Widget(
                                          text: "Next Delivery Date",
                                          fontSize: 12,
                                          color: grey9B9B,
                                          fontweight: FontWeight.w300,
                                        ),
                                        Text_Widget(
                                          text:
                                          "${custPro.formattedSelectedVacationEnd}",
                                          fontSize: 14,
                                          color: black1111,
                                          fontweight: FontWeight.w500,
                                        ),
                                      ],
                                    ),
                                    Builder(
                                        builder: (context) {
                                          return GestureDetector(
                                              onTap: () {
                                                custPro.setNextDeliveryDate(context);
                                              },
                                              child: const Icon(
                                                Icons.calendar_month_outlined,
                                                color: blue3F9D,
                                              ));
                                        }
                                    )
                                  ],
                                ),
                              ),
                            );
                          }),
                      sizedBoxHT10,
                      Consumer<CustomerProvider>(
                          builder: (context,custPro,_) {
                          return CustomTextFormField_Widget(
                            title: 'Remark',
                            controller: custPro.vacationRemarkController,
                            keyboardType: TextInputType.text,
                          );
                        }
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // Cancel Button
              Expanded(
                child: RoundedWhiteButton(
                  width: MediaQuery.of(context).size.width / 2.4,
                  text: "Cancel",
                  onPressed: () {
                    back(context);
                  },
                ),
              ),
              const SizedBox(width: 10), // Add space between buttons
              // Submit Button
              // Consumer<CustomerProvider>(
              //   builder: (context,custPro,_) {
              //     return Expanded(
              //       child: RoundedBlueButton(
              //         width: MediaQuery.of(context).size.width / 2.1,
              //         text: "Submit",
              //         onPressed: () async {
              //           {
              //               try {
              //                 // Trigger the markCustomerVacation function
              //                 final success = await custPro.markCustomerVacation(
              //                   // docId: isEdit ? docId : null,
              //                   customerMessage: custPro.vacationRemarkController.text,
              //                   context: context,
              //                 );
              //                 Navigator.pop(context);
              //                 ScaffoldMessenger.of(context).showSnackBar(
              //                   SnackBar(
              //                     content: Text(success
              //                         ? 'Vacation ${'marked'} successfully'
              //                         : 'Failed to ${'mark'} vacation'),
              //                     backgroundColor: success ? Colors.green : Colors.red,
              //                     duration: Duration(seconds: 2),
              //                   ),
              //                 );
              //                 success?callNext(PreviousVacationScreen(customerId: '',), context):null;
              //               } finally {
              //                 // _isSubmitting = false; // Reset debounce flag
              //               }
              //           }
              //         },
              //       ),
              //     );
              //   }
              // ),
              Consumer<CustomerProvider>(
                builder: (context,custPro,_) {
                  return Expanded(
                    child: GestureDetector(
                      onTap: () async {
                        try {
                          // Trigger the markCustomerVacation function
                          print("fhbjgbfhhg");
                          final success = await custPro.markCustomerVacation(
                            docId: isEdit ? docId : null,
                            remark: custPro.vacationRemarkController.text,
                            context: context,
                          );
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(success
                                  ? 'Vacation ${'marked'} successfully'
                                  : 'Failed to ${'mark'} vacation'),
                              backgroundColor: success ? Colors.green : Colors.red,
                              duration: Duration(seconds: 2),
                            ),
                          );
                          if(success)callNext(PreviousVacationScreen(customerId: '',), context);
                        } finally {
                          // _isSubmitting = false; // Reset debounce flag
                        }
                      }, // Handles button press
                      child: Container(
                        height: height/15,
                        width: width,
                        decoration: BoxDecoration(
                          color: blue2C3F,
                          borderRadius: BorderRadius.circular(50), // Rounded corners
                        ),
                        child: Center(
                          child:
                          custPro.markLoading
                              ? const Center(child: CircularProgressIndicator())
                              : Text_Widget(text:
                            "Submit",
                            color: whiteFFFF,
                            // fontSize: 16,
                            fontSize: MediaQuery.of(context).size.width /27,
                            fontweight: FontWeight.w600,textAlign: TextAlign.center,),

                        ),
                      ),
                    ),
                  );
                }
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CustomTextFormField_Widget extends StatelessWidget {
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final String? title;
  final String? hintText;
  final List<TextInputFormatter>? inputFormatters;
  final ValueChanged<String>? onChanged;

  const CustomTextFormField_Widget({
    super.key,
    this.controller,
    this.keyboardType,
    this.title,
    this.inputFormatters,
    this.onChanged,
    this.hintText,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 10, bottom: 5),
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          const BoxShadow(
            color: whiteF5F5,
            blurRadius: 6,
            spreadRadius: -0.25,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType ?? TextInputType.name,
        maxLines: null, // Allows the field to grow dynamically.
        minLines: 1, // Sets the initial number of lines.
        decoration: InputDecoration(
          label: Text_Widget(
            text: title!,
            fontSize: font18,
            color: const Color(0xff545454),
          ),
          hintText: hintText,
          hintStyle: TextStyle(
            fontSize: font12,
            fontWeight: wt400,
            color: grey9B9B,
          ),
          labelStyle: GoogleFonts.poppins(
            textStyle: TextStyle(
              fontSize: font16,
              color: black0000,
            ),
          ),
          floatingLabelBehavior: FloatingLabelBehavior.always,
          border: const OutlineInputBorder(
            borderSide: BorderSide.none,
          ),
        ),
        inputFormatters: inputFormatters,
        onChanged: onChanged,
      ),
    );
  }
}
