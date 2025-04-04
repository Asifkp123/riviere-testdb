
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/CustomerCareWebMainProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/assignto_chckbox.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'dart:typed_data';

import '../AssignCheckBoxForCustomer.dart';

class raise_a_ticket extends StatelessWidget {
 String id;
   String customerMessage;
   String issue;
   String briefComplaint;
   String assignedTo;
  Uint8List? photo;

 raise_a_ticket({
    super.key,
    required this.id,
    required this.customerMessage,
    required this.issue,
    required this.briefComplaint,
    required this.assignedTo,
   this.photo
  });

 @override
  Widget build(BuildContext context) {
   TextEditingController messageController = TextEditingController(text:customerMessage );
   TextEditingController complaintController = TextEditingController(text:briefComplaint );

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
          width: width/2,
          // height: height/0.5,
          child: Consumer<CustomerCareWebMainProvider>(
            builder: (context,provider,child) {
              /// ✅ Perform the initial selection after build

              WidgetsBinding.instance.addPostFrameCallback((_) {
                // Use the public property instead of the private one
                if (!provider.hasInitialized) {
                  // Select the issue (radio button)
                  final selectedIndex = provider.complaintCategoryList.indexWhere(
                        (element) => element.complaintName == issue,
                  );
                  if (selectedIndex != -1 && provider.selectedValue != selectedIndex) {
                    provider.updateSelectedValue(selectedIndex);
                  }

                  // Select assigned roles (checkboxes)
                  provider.setInitialAssignedRoles(assignedTo);

                  // Mark as initialized
                  provider.hasInitialized = true;
                }
              });

               return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text_Widget(
                    text: "Raise a Ticket",
                    fontSize: font12,
                    fontweight: wt600,
                    color: black1111,
                  ),
                  sizedBoxHT10,
                  Container(
                    height: height / 8,
                    width: width ,
                    // width: width / 2.55,
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(left: 10, top: 7),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
        
                        children: [
                          Text_Widget(
                            text: "Customer Message",
                            fontSize: font11,
                            fontweight: wt400,
                            color: black1111,
                          ),
                          TextField(
                            controller: messageController,
                            decoration: InputDecoration(
                              hintText: "Customer Message",
                              border: InputBorder.none,
                            ),
                            maxLines: 2,
                          ),
                        ],
                      ),
                    ),
                  ),
        
                  sizedBoxHT5,
                  Row(
                    children: provider.complaintCategoryList.asMap().entries.map((entry) {
                      final index = entry.key;
                      final issue = entry.value;
        
                      return Container(
                        padding: EdgeInsets.symmetric(horizontal: 5),
                        height: height / 25,
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        margin: EdgeInsets.only(bottom: 5), // Optional spacing between items
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text_Widget(
                              text: issue.complaintName,
                              fontSize: font12,
                              fontweight: wt400,
                              color: black1111,
                            ),
                            Transform.scale(
                              scale: .8,
                              child: Radio<int>(
                                value: index,
                                groupValue: provider.selectedValue,
                                activeColor: blue3F9D,
                                onChanged: (value) {
                                  provider.updateSelectedValue(value!);
                                }
                                ),
                            )],
                        ),
                      );
                    }).toList(),
                  ),
        
                  sizedBoxHT10,
        
                  Consumer<CustomerCareWebMainProvider>(
                    builder: (context, value12, child) {
                      return value12.selectedTicetImage != null
                          ? GestureDetector(
                        onTap: () {
                          value12.pickTicketImage(context, "ticket");
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          height: height / 4,
                          width: width,
                          // width: formElementWidth,
                          decoration: BoxDecoration(
                            color: whiteF4F4,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Image.memory(
                            value12.selectedTicetImage!,
                            fit: BoxFit.contain,
                          ),
                        ),
                      )
                          : InkWell(
                        onTap: () {
                          value12.pickTicketImage(context, "ticket");
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                          height: height / 23,
                          width: formElementWidth,
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Text_Widget(
                              text: "Upload Photo",
                              fontSize: font11,
                              fontweight: wt400,
                              color: black1111,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  sizedBoxHT10,
                  Container(
                    height: height /8,
                    // width: width / 2.55,
                    width: width ,
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(left: 10, top: 7),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text_Widget(
                            text: "Brief the Complaint",
                            fontSize: font11,
                            fontweight: wt400,
                            color: grey5454,
                          ),
                          TextField(
                            controller: complaintController,
                            decoration: InputDecoration(
                              hintText: "Brief the Complaint",
                              border: InputBorder.none,
        
                            ),
                            maxLines: 2,
                          ),
                        ],
                      ),
                    ),
                  ),
        
        
                  sizedBoxHT10,
                  Row(
                    children: [
                      Text_Widget(
                        text: "Assign to",
                        fontSize: font10,
                        fontweight: wt400,
                        color: grey9B9B,
                      ),
                    ],
                  ),
                  //checkbox
                  Assigncheckboxforcustomer(),
                  sizedBoxHT15,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InkWell(
                        onTap: () {
                          back(context);
                        },
                        child: Container(
                          height: height / 23,
                          width: width / 5.2,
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
                          )),
                        ),
                      ),
                      InkWell(
                        onTap: () async {
                          await provider.updateTicket(
                            context: context,
                            id: id,
                            customerMessage: messageController.text.trim(),
                            issue: provider.selectedValue != null
                                ? provider.complaintCategoryList[provider.selectedValue!].complaintName
                                : '',
                            briefComplaint: complaintController.text.trim(),
                            assignedTo: provider.getSelectedAssignedRoles(), // create this function based on your checkboxes
                            imageBytes: provider.selectedTicetImage, callType: 'TICKET',
                          );
                        },
                        child: Container(
                          height: height / 23,
                          width: width / 5.2,
                          decoration: BoxDecoration(
                            color: blue3F9D,
                            borderRadius: BorderRadius.circular(25),
                          ),
                          child: Center(
                              child: Text_Widget(
                            text: "Submit",
                            fontSize: font11,
                            fontweight: wt600,
                            color: whiteFFFF,
                          )),
                        ),
                      ),
                    ],
                  ),
                ],
              );
            }
          ),
        ),
      ),
    );
  }
}
