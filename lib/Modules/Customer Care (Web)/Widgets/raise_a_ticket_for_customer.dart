import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/Widgets/textWidget/dropDownButton_Widget.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/AssignCheckBoxForCustomer.dart';
import '../../Admin(web)/models/adminModels.dart';
import '../Controllers/CustomerCareWebMainProvider.dart';

class RaiseATicketForCustomer extends StatelessWidget {
  final String cusId;

  const RaiseATicketForCustomer({super.key, required this.cusId});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    // Define a consistent width for form elements
    const formElementWidth = 800.0; // Adjust as needed for your design

    return AlertDialog(
      backgroundColor: whiteF7F7,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      content: Container(
        width: width/2, // Set a consistent width for the dialog content
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10), // Consistent padding
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start, // Align children to the start
            children: [
              Center(
                child: Text_Widget(
                  text: "Raise a Ticket",
                  fontSize: font12,
                  fontweight: wt600,
                  color: black1111,
                ),
              ),
              sizedBoxHT10, // Standardized spacing
              Text_Widget(
                text: "Complaint",
                fontSize: font11,
                color: grey5454,
                fontweight: wt400,
              ),
              sizedBoxHT5,
              Consumer<CustomerCareWebMainProvider>(
                builder: (context, value199, child) {
                  return Container(
                    width: formElementWidth,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: whiteFFFF,
                    ),
                    child: DropDownButton_Widget(
                      label: 'Select Complaint',
                      items: value199.complaintCategoryList
                          .map((ComplaintModel item) => item.complaintName)
                          .toList(),
                      onChanged: (String? selectedItem) {
                        if (selectedItem != null) {
                          value199.complaintSelection(selectedItem);
                        }
                      },
                    ),
                  );
                },
              ),
              sizedBoxHT10,
              Text_Widget(
                text: "Upload Photo",
                fontSize: font11,
                color: grey5454,
                fontweight: wt400,
              ),
              sizedBoxHT5,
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
                      width: formElementWidth,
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
              Text_Widget(
                text: "Brief the Complaint",
                fontSize: font11,
                color: grey5454,
                fontweight: wt400,
              ),
              sizedBoxHT5,
              Consumer<CustomerCareWebMainProvider>(
                builder: (context, value10, child) {
                  return SizedBox(
                    height: height / 14,
                    width: formElementWidth,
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
                        contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                      ),
                    ),
                  );
                },
              ),
              sizedBoxHT10,
              Text_Widget(
                text: "Customer Message",
                fontSize: font11,
                color: grey5454,
                fontweight: wt400,
              ),
              sizedBoxHT5,
              Consumer<CustomerCareWebMainProvider>(
                builder: (context, value14, child) {
                  return SizedBox(
                    height: height / 14,
                    width: formElementWidth,
                    child: TextFormField(
                      controller: value14.customerMessageController,
                      decoration: InputDecoration(
                        hintText: "Customer Message",
                        hintStyle: TextStyle(
                          fontSize: font11,
                          fontWeight: wt400,
                          color: grey5454, // Changed to grey for consistency
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        filled: true,
                        fillColor: whiteFFFF,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                      ),
                    ),
                  );
                },
              ),
              sizedBoxHT10,
              Text_Widget(
                text: "Assign to",
                fontSize: font11,
                color: grey5454,
                fontweight: wt400,
              ),
              sizedBoxHT5,
              const Assigncheckboxforcustomer(),
              sizedBoxHT15,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Container(
                      height: height / 23,
                      width: formElementWidth / 3 , // Half of form width minus spacing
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
                  GestureDetector(
                    onTap: () async {
                      final provider = context.read<CustomerCareWebMainProvider>();
                      final result = await provider.addTicketToFirestore(
                        customerId: cusId,
                        complaintBrief: provider.briefForTicketsController.text,
                        customerMessage: provider.customerMessageController.text,
                      );

                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(result.message),
                          backgroundColor: result.success ? Colors.green : Colors.red,
                          duration: const Duration(seconds: 2),
                        ),
                      );
                    },
                    child: Container(
                      height: height / 23,
                      width: formElementWidth / 3 , // Half of form width minus spacing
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
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}