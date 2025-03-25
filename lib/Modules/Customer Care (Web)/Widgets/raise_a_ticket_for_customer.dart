  import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/assignto_chckbox.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../Controllers/CustomerCareWebMainProvider.dart';
import 'AssignCheckBoxForCustomer.dart';
  
  class RaiseATicketForCustomer extends StatelessWidget {
    final String cusId;
  
    const RaiseATicketForCustomer({super.key, required this.cusId});
  
    @override
    Widget build(BuildContext context) {
      var height = MediaQuery.of(context).size.height;
      var width = MediaQuery.of(context).size.width;
  
      return AlertDialog(
        backgroundColor: whiteF7F7,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text_Widget(
              text: "Raise a Ticket",
              fontSize: font12,
              fontweight: wt600,
              color: black1111,
            ),
            sizedBoxHT5,
            const TicketOptionsWidget(),
            sizedBoxHT10,
            Consumer<CustomerCareWebMainProvider>(
              builder: (context, value12, child) {
                return
                  value12.selectedTicetImage != null
                      ?
                  GestureDetector(
                  onTap: () {
                    value12.pickTicketImage(context);
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    height: height / 4, // Adjusted height to fit dialog
                    width: width / 2.55,
                    decoration: BoxDecoration(
                      color: whiteF4F4,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Image.memory(
                      value12.selectedTicetImage!,
                      fit: BoxFit.contain,
                    ))):InkWell(
                    onTap: () {
                      value12.pickTicketImage(context);

                    },
                      child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                                      height: height / 23,
                                      width: width / 2.55,
                                      decoration: BoxDecoration(
                                      color: whiteFFFF,
                                      borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                      Text_Widget(
                                      text: "Upload Photo",
                                      fontSize: font11,
                                      fontweight: wt400,
                                      color: black1111,
                                      ),])),
                    );

              },
            ),
            sizedBoxHT10,
            Consumer<CustomerCareWebMainProvider>(
              builder: (context,value10,child) {
                return SizedBox(
                  height: height / 14,
                  width: width / 2.55,
                  child: TextFormField(
                    controller: value10.briefForTicketsController,
                    decoration: InputDecoration(
                      hintText: "Brief the Complaint",
                      hintStyle: TextStyle(
                        fontSize: font11,
                        fontWeight: wt400,
                        color: grey5454,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: whiteFFFF,
                      contentPadding: const EdgeInsets.only(left: 10, top: 7),
                    ),
                  ),
                );
              }
            ),
            sizedBoxHT10,
            Consumer<CustomerCareWebMainProvider>(
              builder: (context,value14,child) {
                return SizedBox(
                  height: height / 14,
                  width: width / 2.55,
                  child: TextFormField(
                    controller: value14.customerMessageController,
                    decoration: InputDecoration(
                      hintText: "Customer Message",
                      hintStyle: TextStyle(
                        fontSize: font11,
                        fontWeight: wt400,
                        color: black1111,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: whiteFFFF,
                      contentPadding: const EdgeInsets.only(left: 10, top: 7),
                    ),
                  ),
                );
              }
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
            const Assigncheckboxforcustomer(),
            sizedBoxHT15,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  height: height / 23,
                  width: width / 5.2,
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(25),
                    border: Border.all(
                      color: black0000.withAlpha(20),
                    ),
                  ),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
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
                Container(
                  height: height / 23,
                  width: width / 5.2,
                  decoration: BoxDecoration(
                    color: blue3F9D,
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: GestureDetector(
                    onTap: () async {
                      final provider = context.read<CustomerCareWebMainProvider>();
                      final success = await provider.addTicketToFirestore(customerId: cusId,
                      complaintBrief: provider.briefForTicketsController.text,
                        customerMessage:provider. customerMessageController.text
                      );
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(success
                              ? 'Ticket raised successfully'
                              : 'Failed to raise ticket'),
                          backgroundColor: success ? Colors.green : Colors.red,
                          duration: const Duration(seconds: 2),
                        ),
                      );
                    },
                    child: Center(
                      child: Text_Widget(
                        text: "Submitssssssss",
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
        ),
      );
    }
  }
  
  
  
  class TicketOptionsWidget extends StatelessWidget {
    const TicketOptionsWidget({super.key});
  
    @override
    Widget build(BuildContext context) {
      var height = MediaQuery.of(context).size.height;
  
      return Consumer<CustomerCareWebMainProvider>(
        builder: (context, provider, child) {
          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children:



              provider.ticketOptions.asMap().entries.map((entry) {
                final index = entry.key;
                final option = entry.value;
                final isSelected = option['isSelected'] as bool;
  
                return Row(
                  children: [



                    GestureDetector(
                      onTap: () {
                        provider.setSelection(index);
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 5),
                        height: height / 25,
                        decoration: BoxDecoration(
                          color: isSelected ? blue3F9D.withOpacity(0.1) : whiteFFFF,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: isSelected ? blue3F9D : Colors.transparent,
                          ),
                        ),
                        child: Row(
                          children: [

                            Transform.scale(
                              scale: 0.99,
                              child: Checkbox(
                                value: isSelected,
                                activeColor: blue8ED0,
                                onChanged: (bool? newValue) {
                                  if (newValue != null) {
                                    provider.setSelection(index);

                                    // onChanged(newValue);
                                  }
                                },
                              ),
                            ),
                            Text_Widget(
                              text: option['text'] as String,
                              fontSize: font12,
                              fontweight: wt400,
                              color: black1111,
                            ),

                          ],
                        ),
                      ),
                    ),
                    sizedBoxWT5,
                  ],
                );
              }).toList(),
            ),
          );
        },
      );
    }
  }
