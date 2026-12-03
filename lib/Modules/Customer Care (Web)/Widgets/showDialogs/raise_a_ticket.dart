import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'dart:typed_data';

import '../../Controllers/CustomerCareWebMainProvider.dart';
import '../../utils/ComplaintForm.dart';
import '../AssignCheckBoxForCustomer.dart';

class raise_a_ticket extends StatelessWidget {
  final String id;
  final String customerMessage;
  final String mainIssue;
  final String subIssue;
  final String subDetailsIssue;
  final String briefComplaint;
  final String assignedTo;
  final Uint8List? photo;
  final String? subOption;
  final List<String>? subOptionDetails;
  final int? bottleQuantity;
  final bool isReassign;
  // final String from;


  raise_a_ticket({
    super.key,
    required this.id,
    required this.customerMessage,
    required this.mainIssue,
    required this.subIssue,
    required this.subDetailsIssue,
    required this.briefComplaint,
    required this.assignedTo,
    this.photo,
    this.subOption,
    this.subOptionDetails,
    this.bottleQuantity,
    this.isReassign = false,
    // required  this.from,
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    const formElementWidth = 800.0;

    return AlertDialog(
      backgroundColor: whiteF7F7,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      content: SingleChildScrollView(
        child: SizedBox(
          width: width / 2,
          child: Consumer<CustomerCareWebMainProvider>(
            builder: (context, provider, child) {

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Center(
                    child: Text_Widget(
                      text: "Edit Ticket",
                      fontSize: font12,
                      fontweight: wt600,
                      color: black1111,
                    ),
                  ),
                  sizedBoxHT10,
                  Text_Widget(
                    text: "Complaint",
                    fontSize: font11,
                    fontweight: wt400,
                    color: grey5454,
                  ),
                  sizedBoxHT5,
                  ComplaintForm(),
                  sizedBoxHT10,
                  Text_Widget(
                    text: "Upload Photo",
                    fontSize: font11,
                    fontweight: wt400,
                    color: grey5454,
                  ),
                  sizedBoxHT5,
                  provider.selectedTicetImage != null
                      ? GestureDetector(
                    onTap: () {
                      provider.pickTicketImage(context, "ticket","",0);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      height: height / 4,
                      width: formElementWidth,
                      decoration: BoxDecoration(
                        color: whiteF4F4,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Image.memory(
                        provider.selectedTicetImage!,
                        fit: BoxFit.contain,
                      ),
                    ),
                  )
                      : InkWell(
                    onTap: () {
                      provider.pickTicketImage(context, "ticket","",0);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                      height: height / 21,
                      width: formElementWidth/1.5,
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
                          Icon(Icons.add_photo_alternate_outlined, color: violet3F9D),
                        ],
                      ),
                    ),
                  ),
                  sizedBoxHT10,
                  Text_Widget(
                    text: "Customer Message",
                    fontSize: font11,
                    fontweight: wt400,
                    color: grey5454,
                  ),
                  sizedBoxHT5,
                  Container(
                    height: height / 8,
                    width: formElementWidth,
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(left: 10, top: 7),
                      child: TextField(
                        controller: provider.messageController,
                        decoration: const InputDecoration(
                          hintText: "Customer Message",
                          border: InputBorder.none,
                        ),
                        maxLines: 2,
                      ),
                    ),
                  ),
                  sizedBoxHT10,
                  Text_Widget(
                    text: "Brief the Complaint",
                    fontSize: font11,
                    fontweight: wt400,
                    color: grey5454,
                  ),
                  sizedBoxHT5,
                  Container(
                    height: height / 8,
                    width: formElementWidth,
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(left: 10, top: 7),
                      child: TextField(
                        controller: provider.briefForTicketsController,
                        decoration: const InputDecoration(
                          hintText: "Brief the Complaint",
                          border: InputBorder.none,
                        ),
                        maxLines: 2,
                      ),
                    ),
                  ),
                  sizedBoxHT10,
                  // Text_Widget(
                  //   text: "Assign to",
                  //   fontSize: font11,
                  //   fontweight: wt400,
                  //   color: grey5454,
                  // ),
                  // sizedBoxHT5,
                  // const Assigncheckboxforcustomer(),
                  sizedBoxHT15,
                   Assigncheckboxforcustomer( from: '',),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InkWell(
                        onTap: () {
                          print(provider.jobRollsList.length.toString() );

                          print("Cancel pressed, clearing form");
                          provider.clearForm();
                          back(context);
                        },
                        child: Container(
                          height: height / 23,
                          width: formElementWidth / 3,
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(25),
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
                      InkWell(

                        onTap: () async {
                          if (provider.editTicketLoading) return; // Prevent multiple taps

                          if (provider.validateForm()) {
                            // Get the current sub detail issue from provider
                            String currentSubDetailIssue = '';
                            if (provider.chosenComplaint != null && 
                                provider.selectedSubOptionDetails[provider.chosenComplaint]?.isNotEmpty == true) {
                              currentSubDetailIssue = provider.selectedSubOptionDetails[provider.chosenComplaint]!.first;
                            }
                            
                            final result = await provider.updateTicket(
                              context: context,
                              id: id,
                              customerMessage: provider.messageController.text.trim(),
                              issue: provider.chosenComplaint ?? '',
                              briefComplaint: provider.briefForTicketsController.text.trim(),
                              // assignedTo: provider.getSelectedAssignedRoles(),
                              imageBytes: provider.selectedTicetImage,
                              callType: 'TICKET',
                              mainIssue: provider.chosenComplaint ?? '',
                              subIssue: provider.selectedSubOption ?? '',
                              subDetailIssue: currentSubDetailIssue,
                              isReassign: isReassign,
                            );

                            if (result['success']) {
                              provider.clearForm();
                              back(context);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(result['message']),
                                  backgroundColor: Colors.green,
                                  duration: const Duration(seconds: 2),
                                ),
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(result['message']),
                                  backgroundColor: Colors.red,
                                  duration: const Duration(seconds: 2),
                                ),
                              );
                            }
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  provider.validationError.isNotEmpty
                                      ? provider.validationError
                                      : (provider.error ??
                                          "Please complete the form"),
                                ),
                                backgroundColor: Colors.red,
                                duration: const Duration(seconds: 2),
                              ),
                            );
                          }
                        },
                        child:

              provider.editTicketLoading? const Center(child: CircularProgressIndicator()):

                        Container(
                          height: height / 23,
                          width: formElementWidth / 3,
                          decoration: BoxDecoration(
                            color: isReassign ? const Color(0xFFE65100) : blue3F9D,
                            borderRadius: BorderRadius.circular(25),
                          ),
                          child: Center(
                            child: Text_Widget(
                              text: isReassign ? "Reassign" : "Update",
                              fontSize: font11,
                              fontweight: wt600,
                              color: whiteFFFF,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}