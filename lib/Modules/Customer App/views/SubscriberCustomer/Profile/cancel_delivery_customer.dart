import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20App/Customer%20Controller/CustomerApp%20Controller.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class CancelDeliveryCustomerScreen extends StatelessWidget {
  final dynamic customerData;
  bool hasCancelled;
  String? reason;
  CancelDeliveryCustomerScreen({super.key, required this.customerData, required this.hasCancelled, required this.reason});

  final List<String> commonReasons = [
    "Out of town",
    "Still have stock",
    "No cash available",
    "Delivery not required today",
    "Other"
  ];

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteFFFF,
      appBar: AppBar(
        title: const Text_Widget(
            text: "Cancel Delivery", fontSize: 18, fontweight: FontWeight.w500),
        centerTitle: true,
        backgroundColor: const Color(0xFFF9F9F9),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Consumer<CustomerProvider>(
        builder: (context, val, child) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: hasCancelled == false?Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: blueDBF3FF.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: blueDBF3FF),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.info_outline, color: blue2C3F),
                      sizedBoxWT15,
                      Expanded(
                        child: Text(
                          "Please select a reason for cancelling today's delivery. This helps us improve our service.",
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            color: blue2C3F,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                sizedBoxHT25,
                const Text_Widget(
                  text: "Select Reason",
                  fontSize: 16,
                  fontweight: FontWeight.w600,
                ),
                sizedBoxHT15,
                ...commonReasons.map((reason) => _buildReasonTile(reason, val)).toList(),
                if (val.isOtherSelected) ...[
                  sizedBoxHT15,
                  TextField(
                    controller: val.otherReasonController,
                    maxLines: 3,
                    decoration: InputDecoration(
                      hintText: "Enter your reason here...",
                      hintStyle: GoogleFonts.poppins(fontSize: 14, color: Colors.grey),
                      filled: true,
                      fillColor: const Color(0xFFF9F9F9),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.grey.shade300),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: blue2C3F),
                      ),
                    ),
                    style: GoogleFonts.poppins(fontSize: 14),
                  ),
                ],
                sizedBoxHT40,
                Consumer<CustomerProvider>(
                  builder: (context,custPro,_) {
                    return InkWell(
                      onTap: () {
                        if(custPro.isDeliveryAdded)return;
                        String reason = custPro.isOtherSelected ? custPro.otherReasonController.text : (custPro.selectedCancelReason ?? "");
                        if (reason.isEmpty) {
                          showSnackbar(context, "Please select or enter a reason");
                          return;
                        }
                        custPro.cancelTodaysDelivery(reason, context);
                      },
                      child: Container(
                        width: width,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        decoration: BoxDecoration(
                          color: redFF3010,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: redFF3010.withOpacity(0.3),
                              blurRadius: 10,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Center(
                          child: custPro.isDeliveryAdded
                              ? const SizedBox(
                            height: 25,
                            width: 25,
                            child: CircularProgressIndicator(color: Colors.white,),
                          ):
                          Text(
                            "Confirm Cancellation",
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    );
                  }
                ),
              ],
            ):
            Center(
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: blueDBF3FF.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: blueDBF3FF),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.info_outline, color: blue2C3F),
                    sizedBoxWT15,
                    Expanded(
                      child: Text(
                        "Your delivery for today has already been cancelled due to the reason: '$reason'.",
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          color: blue2C3F,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

          );
        }
      ),
    );
  }

  Widget _buildReasonTile(String reason, CustomerProvider val) {
    bool isSelected = val.selectedCancelReason == reason;
    return InkWell(
      onTap: () {
        val.setSelectedCancelReason(reason);
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? blue2C3F.withOpacity(0.05) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? blue2C3F : Colors.grey.shade200,
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? blue2C3F : Colors.grey.shade400,
                  width: 2,
                ),
              ),
              child: isSelected
                  ? Center(
                      child: Container(
                        width: 10,
                        height: 10,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: blue2C3F,
                        ),
                      ),
                    )
                  : null,
            ),
            sizedBoxWT15,
            Text(
              reason,
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: isSelected ? blue2C3F : Colors.black,
                fontWeight: isSelected ? FontWeight.w500 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
