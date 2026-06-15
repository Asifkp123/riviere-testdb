import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../../Constants/my_functions.dart';
import '../../../Driver/Widgets/calenderForMarckVacationToDate.dart';
import '../../Controllers/CustomerCareWebMainProvider.dart';
import '../vacation_end_date_widget.dart';
import '../vacation_start_date_widget.dart';

class MarkVacation_showDialog extends StatelessWidget {
  final String customer;
  final bool isEdit;
  final String? docId;
  final String? vacationFromDate;
  final String? vacationToDate;
  final String? customerNextDeliveryDate;
  final String? customerMessage;

  MarkVacation_showDialog({
    super.key,
    required this.customer,
    this.isEdit = false,
    this.docId,
    this.vacationFromDate,
    this.vacationToDate,
    this.customerNextDeliveryDate,
    this.customerMessage,
  });

  final _formKey = GlobalKey<FormState>(); // Form key for validation

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return  WillPopScope(
      onWillPop: () async{
        return false;
      },
      child: AlertDialog(
        insetPadding: EdgeInsets.symmetric(horizontal: 300),
        backgroundColor: whiteF7F7,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        content: Form(
          key: _formKey, // Wrap content in Form for validation
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 5),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text_Widget(
                    text: isEdit ? "Edit Vacation" : "Mark Vacation",
                    fontSize: font12,
                    fontweight: wt600,
                    color: black1111,
                  ),
                ],
              ),
              sizedBoxHT10,

              Consumer<CustomerCareWebMainProvider>(
                builder: (context9, value2, child) {
                  return Container(
                    width: width / 1.1,
                    decoration: BoxDecoration(
                      border: Border.all(width: 1, color: Colors.black12),
                      borderRadius: BorderRadius.circular(14),
                      color: whiteFFFF,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 15, top: 5),
                          child: Row(
                            children: [
                              Text_Widget(
                                text: "Customer Message",
                                fontSize: font13,
                                fontweight: wt500,
                                color: Colors.black,
                              ),

                            ],
                          ),
                        ),
                        TextFormField(
                          controller: value2.messageController,
                          keyboardType: TextInputType.text,
                          // readOnly: true,
                          decoration: InputDecoration(
                            labelStyle: GoogleFonts.poppins(
                              textStyle: TextStyle(
                                fontSize: font14,
                                color: black0000,
                              ),
                            ),
                            //floatingLabelBehavior: FloatingLabelBehavior.always,
                            border: const OutlineInputBorder(
                              borderSide: BorderSide.none,
                            ),
                            errorBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: Colors.red),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            focusedErrorBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: Colors.red),
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          // validator: (value) {
                          //   if (value == null || value.isEmpty) {
                          //     return 'Please enter Remarks';
                          //   }
                          //   return null;
                          // },
                        ),
                      ],
                    ),
                  );
                },
              ),

              sizedBoxHT10,
              // Row(
              //   children: [
              //     Text_Widget(
              //       text: "Add Vacation Date",
              //       fontSize: font10,
              //       fontweight: wt400,
              //       color: grey9B9B,
              //     ),
              //     Text(
              //       ' *',
              //       style: TextStyle(
              //         color: Colors.red,
              //         fontSize: font10,
              //       ),
              //     ),
              //   ],
              // ),
              // sizedBoxHT5,
              SizedBox(
                width: double.infinity,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment:CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text_Widget(
                                  text: "Add Vacation Date",
                                  fontSize: font10,
                                  fontweight: wt400,
                                  color: grey9B9B,
                                ),
                                Text(
                                  ' *',
                                  style: TextStyle(
                                    color: Colors.red,
                                    fontSize: font10,
                                  ),
                                ),
                              ],
                            ),
                            sizedBoxHT5,
                            Container(
                              padding: const EdgeInsets.only(left: 12, top: 2),
                              height: height / 15,
                              width: width / 3.9,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                color: whiteFFFF,
                              ),
                              child: VacationStartDateWidget(),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment:CrossAxisAlignment.start,
                          children: [
                            Text_Widget(
                              text: "Add To Date",
                              fontSize: font10,
                              fontweight: wt400,
                              color: grey9B9B,
                            ),
                            sizedBoxHT5,
                            Container(
                              padding: const EdgeInsets.only(left: 12, top: 2),
                              height: height / 15,
                              width: width / 3.9,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                color: whiteFFFF,
                              ),
                              child: VacationEndDateWidget(),
                            ),
                          ],
                        ),
                      ],
                    ),

                    // sizedBoxHT10,
                    // Align(
                    //   alignment: Alignment.centerLeft,
                    //   child: Row(
                    //     children: [
                    //       Text_Widget(
                    //         text: 'Next Delivery Date',
                    //         fontSize: font12,
                    //         color: grey9B9B,
                    //       ),
                    //       Text(
                    //         ' *',
                    //         style: TextStyle(
                    //           color: Colors.red,
                    //           fontSize: font12,
                    //         ),
                    //       ),
                    //     ],
                    //   ),
                    // ),
                    // const SizedBox(height: 2),
                    // Container(
                    //   padding: const EdgeInsets.only(left: 12, top: 2),
                    //   height: height / 18.7,
                    //   width: width / 1.1,
                    //   decoration: BoxDecoration(
                    //     borderRadius: BorderRadius.circular(14),
                    //     color: whiteFFFF,
                    //   ),
                    //   child: VacationNextDeliveryDateWidget(),
                    // ),

                    sizedBoxHT15,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        InkWell(
                          onTap: () {
                            finish(context);
                          },
                          child: Container(
                            height: 48,
                            width: width / 3.9,
                            decoration: BoxDecoration(
                              color: whiteFFFF,
                              borderRadius: BorderRadius.circular(25),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black12,
                                  blurStyle: BlurStyle.outer,
                                  blurRadius: 5,
                                ),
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
                        SizedBox(width: 15),
                        Selector<CustomerCareWebMainProvider, bool>(
                          selector: (_, provider) =>
                          provider.vacationFromDate != null ,
                              // &&
                              // provider.vacationToDate != null,
                              // &&provider.vacationNextDeliveryDate != null,
                          builder: (context, isEnabled, child) {
                            final provider = context.watch<CustomerCareWebMainProvider>();
                            return GestureDetector(
                              onTap: isEnabled
                                  ? () async {
                                if (_formKey.currentState!.validate()) {
                                  try {
                                    // Trigger the markCustomerVacation function
                                    final success = await provider.markCustomerVacation(
                                      customer,
                                      docId: isEdit ? docId : null,
                                      customerMessage: provider.messageController.text,
                                      context: context,
                                    );
                                    Navigator.pop(context);
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(success
                                            ? 'Vacation ${isEdit ? 'updated' : 'marked'} successfully'
                                            : 'Failed to ${isEdit ? 'update' : 'mark'} vacation'),
                                        backgroundColor: success ? Colors.green : Colors.red,
                                        duration: Duration(seconds: 2),
                                      ),
                                    );
                                  } finally {
                                    // _isSubmitting = false; // Reset debounce flag
                                  }
                                }
                              }
                                  : null,
                              child: provider.markLoading
                                  ? const Center(child: CircularProgressIndicator())
                                  : Container(
                                height: 48,
                                width: width / 3.9,
                                decoration: BoxDecoration(
                                  color: isEnabled ? blue3F9D : Colors.grey,
                                  boxShadow: const [
                                    BoxShadow(
                                      color: Colors.black12,
                                      blurStyle: BlurStyle.outer,
                                      blurRadius: 5,
                                    ),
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
                        )
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


class EditMarkVacation_showDialog extends StatelessWidget {
  final String customer;
  final bool isEdit;
  final String? docId;
  final String? vacationFromDate;
  final String? vacationToDate;
  final String? customerNextDeliveryDate;
  final String? customerMessage;

  EditMarkVacation_showDialog({
    super.key,
    required this.customer,
    this.isEdit = false,
    this.docId,
    this.vacationFromDate,
    this.vacationToDate,
    this.customerNextDeliveryDate,
    this.customerMessage,
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;



    return AlertDialog(
      insetPadding: EdgeInsets.symmetric(horizontal: 300),
      backgroundColor: whiteF7F7,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 5,),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text_Widget(
                text: "Edit Vacation" ,
                fontSize: font12,
                fontweight: wt600,
                color: black1111,
              ),
            ],
          ),
          sizedBoxHT10,

          Consumer<CustomerCareWebMainProvider>(
            builder: (context9, value2, child) {
              return Container(
                // height: height / 18.7,
                width: width / 1.1,
                decoration: BoxDecoration(
                  border: Border.all(width: 1,color: Colors.black12),
                  borderRadius: BorderRadius.circular(14),
                  color: whiteFFFF,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 15,top: 5,),
                      child: Text_Widget(
                        text: "Remark",
                        fontSize: font13,
                        fontweight: wt500,
                        color: Colors.black,
                      ),
                    ),
                    TextFormField(
                      readOnly: true,

                      controller: value2.vacationRemarkController,
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(

                        labelStyle: GoogleFonts.poppins(
                          textStyle: TextStyle(
                            fontSize: font14,
                            color: black0000,
                          ),
                        ),
                        // floatingLabelBehavior: FloatingLabelBehavior.always,
                        border: const OutlineInputBorder(
                          borderSide: BorderSide.none,
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter Remarks';
                        }
                        return null;
                      },
                    ),
                  ],
                ),
              );
            },
          ),

          sizedBoxHT10,
          // Row(
          //   children: [
          //     Text_Widget(
          //       text: "Add Vacation Date",
          //       fontSize: font10,
          //       fontweight: wt400,
          //       color: grey9B9B,
          //     ),
          //   ],
          // ),
          // sizedBoxHT5,
          SizedBox(
            width: double.infinity,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment:CrossAxisAlignment.start,
                      children: [
                        Text_Widget(
                          text: "Add Vacation Date",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                        sizedBoxHT5,
                        Container(
                          padding: const EdgeInsets.only(left: 12, top: 2),
                          height: height / 15,
                          width: width / 3.9,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            color: whiteFFFF,
                          ),
                          child: VacationStartDateWidget(),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment:CrossAxisAlignment.start,
                      children: [
                        Text_Widget(
                          text: "Add To Date",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                        sizedBoxHT5,
                        Container(
                          padding: const EdgeInsets.only(left: 12, top: 2),
                          height: height / 15,
                          width: width / 3.9,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            color: whiteFFFF,
                          ),
                          child: VacationEndDateWidget(),
                        ),
                      ],
                    ),
                  ],
                ),


                sizedBoxHT10,
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text_Widget(
                    text: 'Next Delivery Date',
                    fontSize: font12,
                    color: grey9B9B,
                  ),
                ),
                const SizedBox(height: 2),
                Container(
                  padding: const EdgeInsets.only(left: 12, top: 2),
                  height: height / 18.7,
                  width: width / 1.1,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: whiteFFFF,
                  ),
                  child: VacationNextDeliveryDateWidget(),
                ),

                sizedBoxHT15,
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    InkWell(
                      onTap: () {
                        finish(context);
                      },
                      child: Container(
                        height: 48,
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

      Selector<CustomerCareWebMainProvider, bool>(
    selector: (_, provider) =>
    provider.vacationFromDate != null && provider.vacationToDate != null,
    builder: (context, isEnabled, child) {
      final provider = context.watch<CustomerCareWebMainProvider>();
      return GestureDetector(
        onTap: isEnabled
            ? () async {
          try {
            final success = await provider.editCustomerVacation(
              customer,
              docId: docId!,
              context: context,
            );
            Navigator.pop(context); // Close the dialog
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(success
                    ? 'Vacation updated successfully'
                    : 'Failed to update vacation'),
                backgroundColor: success ? Colors.green : Colors.red,
                duration: Duration(seconds: 2),
              ),
            );
          } finally {
          }
        }
            : null,
        child: provider.markLoading
            ? const Center(child: CircularProgressIndicator())
            : Container(
          height: 48,
          width: width / 3.9,
          decoration: BoxDecoration(
            color: isEnabled ? blue3F9D : Colors.grey, // Disable color when not enabled
            boxShadow: const [
              BoxShadow(
                color: Colors.black12,
                blurStyle: BlurStyle.outer,
                blurRadius: 5,
              ),
            ],
            borderRadius: BorderRadius.circular(25),
          ),
          child: Center(
            child: Text_Widget(
              text: "Save",
              fontSize: font11,
              fontweight: wt600,
              color: whiteFFFF,
            ),
          ),
        ),
      );
    },
    )
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
