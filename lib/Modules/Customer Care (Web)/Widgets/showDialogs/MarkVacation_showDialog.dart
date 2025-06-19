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
        children: [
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
          Row(
            children: [
              Text_Widget(
                text: "Add Vacation Date",
                fontSize: font10,
                fontweight: wt400,
                color: grey9B9B,
              ),
            ],
          ),
          sizedBoxHT5,
          SizedBox(
            width: double.infinity,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text_Widget(
                    text: 'From Date',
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
                  child: VacationStartDateWidget(),
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text_Widget(
                    text: 'To Date',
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
                  child: VacationEndDateWidget(),
                ),
                sizedBoxHT20,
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
                Consumer<CustomerCareWebMainProvider>(
                  builder: (context, value2, child) {
                    return Container(
                      height: height / 18.7,
                      width: width / 1.1,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: whiteFFFF,
                      ),
                      child: TextFormField(
                        controller: value2.vacationRemarkController,
                        keyboardType: TextInputType.name,
                        decoration: InputDecoration(
                          hintText: 'Remarks',
                          hintStyle: GoogleFonts.poppins(
                            textStyle: TextStyle(
                              color: grey9B9B,
                              fontSize: font12,
                              fontWeight: wt400,
                            ),
                          ),
                          labelStyle: GoogleFonts.poppins(
                            textStyle: TextStyle(
                              fontSize: font14,
                              color: black0000,
                            ),
                          ),
                          floatingLabelBehavior: FloatingLabelBehavior.always,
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
                    );
                  },
                ),
                sizedBoxHT15,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: () {
                        finish(context);
                      },
                      child: Container(
                        height: height / 23,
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
                    Selector<CustomerCareWebMainProvider, bool>(
                      selector: (_, provider) =>
                      provider.vacationFromDate != null &&
                          provider.vacationToDate != null,
                      builder: (context1, isEnabled, child) {
                        return GestureDetector(
                          onTap: isEnabled
                              ? () async {
                            final provider =
                            context.read<CustomerCareWebMainProvider>();
                            final success = await provider
                                .markCustomerVacation(customer, docId: isEdit ? docId : null,context: context);
                            Navigator.pop(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(success
                                    ? 'Vacation ${isEdit ? 'updated' : 'marked'} successfully'
                                    : 'Failed to ${isEdit ? 'update' : 'mark'} vacation'),
                                backgroundColor:
                                success ? Colors.green : Colors.red,
                                duration: Duration(seconds: 2),
                              ),
                            );
                          }
                              : null,
                          child: Container(
                            height: height / 23,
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
                          )
                        );
                      },
                    ),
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