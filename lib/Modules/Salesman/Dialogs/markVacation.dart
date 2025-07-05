import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Driver/Widgets/calenderForMarckVacationToDate.dart';
import 'package:riviere/Modules/Driver/Widgets/calenderForMarkVacation%20FromDate.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../General Manager(Web)/Views/Store/storeOperator/showAddStoreOperatorDialog.dart';
import '../controllers/salesManProvider.dart';
import '../../Sales Executive/models/customerDetailsModel.dart';

void showMarkVacationForSMDialog(
    BuildContext context, CustomerDetailsModel customer) {
  final provider = Provider.of<SalesManProvider>(context, listen: false);
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;

  showDialog(
    context: context,
    builder: (BuildContext context) {
      return Consumer<SalesManProvider>(
        builder: (context, provider, child) => AlertDialog(
          insetPadding: const EdgeInsets.symmetric(horizontal: 15),
          backgroundColor: whiteF7F7,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
          title: Center(
              child: Text_Widget(
            text: 'Mark Vacation',
            fontSize: font14,
            fontweight: wt600,
          )),
          content: SizedBox(
            width: double.infinity,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ///from date
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text_Widget(
                    text: 'From Date',
                    fontSize: font12,
                    color: grey9B9B,
                  ),
                ),
                const SizedBox(
                  height: 2,
                ),
                Container(
                    padding: const EdgeInsets.only(left: 12, top: 2),
                    height: height / 18.7,
                    width: width / 1.1,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: whiteFFFF,
                    ),
                    child: const CalendarTextfield_MarckVacationFromeDate()),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text_Widget(
                    text: 'To Date',
                    fontSize: font12,
                    color: grey9B9B,
                  ),
                ),
                const SizedBox(
                  height: 2,
                ),

                ///to date
                Container(
                    padding: const EdgeInsets.only(left: 12, top: 2),
                    height: height / 18.7,
                    width: width / 1.1,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: whiteFFFF,
                    ),
                    child: const CalendarTextfield_MarckVacationToDate()),
                sizedBoxHT20,
                Container(
                  height: height / 18.7,
                  width: width / 1.1,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: whiteFFFF,
                  ),
                  child: TextFormField(
                    controller: provider.vacationRemarkController,
                    keyboardType: TextInputType.name,
                    decoration: InputDecoration(
                      hintText: 'Remarks',
                      hintStyle: GoogleFonts.poppins(
                          textStyle: TextStyle(
                              color: grey9B9B,
                              fontSize: font12,
                              fontWeight: wt400)),
                      labelStyle: GoogleFonts.poppins(
                        textStyle: TextStyle(
                          fontSize: font14,
                          color: black0000,
                        ),
                      ),
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                      border: OutlineInputBorder(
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
                ),
                sizedBoxHT20,
                Row(
                  children: [
                    Expanded(
                      child: SecondaryButton_Widget(
                        text: 'Cancel',
                        fontSize: font14,
                        onPressed: () {
                          provider.clearVacationData();
                          Navigator.pop(context);
                        },
                        width: width / 3,
                      ),
                    ),
                    sizedBoxWT5,
                    Expanded(
                      child: PrimaryButton_Widget(
                        text: 'Submit',
                        fontSize: font14,
                        onPressed: () async {
                          if (provider.vacationFromDate == null ||
                              provider.vacationToDate == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Please select vacation dates'),
                                backgroundColor: Colors.red,
                                duration: Duration(seconds: 2),
                              ),
                            );
                            return;
                          }

                          final success =
                              await provider.markCustomerVacation(customer);
                          Navigator.pop(context);

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(success
                                  ? 'Vacation marked successfully'
                                  : 'Failed to mark vacation'),
                              backgroundColor:
                                  success ? Colors.green : Colors.red,
                              duration: Duration(seconds: 2),
                            ),
                          );
                        },
                        width: width / 3,
                      ),
                    )
                  ],
                )
              ],
            ),
          ),
        ),
      );
    },
  );
}
