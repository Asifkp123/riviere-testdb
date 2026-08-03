import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';

import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/Modules/Admin(web)/models/adminModels.dart';
import '../../../Admin(web)/views/addStaffScreen/widgets/TextField.dart';
import '../../Controllers/HeadCashierMainProvider.dart';
import '../../Controllers/headCashierDashboardScreenController.dart';

class CashierEditScreen extends StatelessWidget {
  StaffDetailsClass? staff;
  final TextEditingController staffNameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();


  CashierEditScreen({super.key, required this.staff}) {
    staffNameController.text = staff?.staffName ?? '';
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<HeadCashierDashboardScreenProvider>(context);
    final String originalName = staff!.staffName;
    final String staffImage = staff!.staffImage;
    return Consumer<HeadCashierMainProvider>(
      builder: (context1, value, child) {
        return Scaffold(
          backgroundColor: const Color(0xFFF4F4F4),
          appBar: AppBar(
            backgroundColor: Colors.white,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
              onPressed: () => provider.backToPreviousScreen()
            ),
            // title: const Center(
            //   child: Text(
            //     'Cashier Edit',
            //     style: TextStyle(color: Colors.black),
            //   ),
            // ),
            elevation: 0,
          ),
          body: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Center(
                child: SizedBox(
                  width: 700,
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                            color: Colors.white,
                          ),
                          height: 120,
                          width: 120,
                          child: Center(
                            child: value.selectedStaffImage != null
                                ? ClipRRect(
                              borderRadius: BorderRadius.circular(30),
                              child: Image.memory(
                                value.selectedStaffImage!,
                                width: 120,
                                height: 120,
                                fit: BoxFit.cover,
                              ),
                            )
                                : staff!.staffImage.isNotEmpty
                                ? ClipRRect(
                              borderRadius: BorderRadius.circular(30),
                              child: Image.network(
                                "https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${staff!.staffImage}",
                                width: 120,
                                height: 120,
                                fit: BoxFit.cover,
                                errorBuilder:
                                    (context, error, stackTrace) =>
                                    Icon(
                                      Icons.person,
                                      size: 55,
                                      color: greyEAED,
                                    ),
                              ),
                            )
                                : Icon(
                              Icons.person,
                              size: 55,
                              color: greyEAED,
                            ),
                          ),
                        ),
                        sizedBoxHT5,
                        InkWell(
                          onTap: () async {
                            await value.pickStaffImage(context);
                          },
                          child: Container(
                            width: 130,
                            padding: EdgeInsets.symmetric(
                                vertical: 8, horizontal: 10),
                            decoration: BoxDecoration(
                              border: Border.all(color: greyDADA, width: .5),
                              borderRadius: BorderRadius.circular(8),
                              color: Colors.white,
                            ),
                            child: Center(
                              child: Text_Widget(
                                text: 'Upload Photo',
                                fontSize: 14,
                                fontweight: wt500,
                                color: blue3F9D,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        buildTextFieldAddStaff(
                          'Name',
                          'Enter Name',
                            staffNameController
                        ),
                        // const SizedBox(height: 16),
                        // buildTextFieldAddStaffNumber(
                        //   'Phone Number',
                        //   'Enter phone',
                        //     phoneController
                        // ),
                        const SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ElevatedButton(
                              onPressed: () {
                                final provider = Provider.of<HeadCashierMainProvider>(context, listen: false);
                                showDialog(
                                  context: context,
                                  builder: (context) => AlertDialog(
                                    title: const Text('Apply From Date'),
                                    content: StatefulBuilder(
                                      builder: (context, setState) {
                                        final provider = Provider.of<HeadCashierMainProvider>(context, listen: false);
                                        return Column(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            TextField(
                                              controller: TextEditingController(
                                                text: provider.fromDate != null
                                                    ? "${provider.fromDate!.toLocal()}".split(' ')[0]
                                                    : '',
                                              ),
                                              decoration: InputDecoration(
                                                labelText: 'From Date',
                                                border: OutlineInputBorder(),
                                                hintText: 'Select From Date',
                                                suffixIcon: Icon(Icons.calendar_today),
                                              ),
                                              readOnly: true,
                                              onTap: () async {
                                                await provider.pickFromDate(context);
                                                setState(() {});
                                              },
                                            ),
                                            const SizedBox(height: 16),
                                            TextField(
                                              controller: TextEditingController(
                                                text: provider.toDate != null
                                                    ? "${provider.toDate!.toLocal()}".split(' ')[0]
                                                    : '',
                                              ),
                                              decoration: InputDecoration(
                                                labelText: 'To Date',
                                                border: OutlineInputBorder(),
                                                hintText: 'Select To Date',
                                                suffixIcon: Icon(Icons.calendar_today),
                                              ),
                                              readOnly: true,
                                              onTap: () async {
                                                await provider.pickToDate(context);
                                                setState(() {});
                                              },
                                            ),
                                          ],
                                        );
                                      },
                                    ),
                                    actions: [
                                      SecondaryButton_Widget(
                                        text: 'Cancel',
                                        onPressed: () {
                                          Navigator.pop(context);
                                        },
                                      ),
                                      PrimaryButton_Widget(
                                        text: 'Submit',
                                        onPressed: () async {
                                          final provider = Provider.of<HeadCashierMainProvider>(context, listen: false);
                                          if (provider.fromDate != null && provider.toDate != null) {
                                            await provider.updateStaffVacation(
                                              context: context,
                                              staff: staff!,
                                            );
                                            ScaffoldMessenger.of(context).showSnackBar(
                                              SnackBar(
                                                content: Text('Saved Successfully'),
                                                backgroundColor: Colors.green,
                                              ),
                                            );

                                            Navigator.pop(context);
                                          } else {
                                            ScaffoldMessenger.of(context).showSnackBar(
                                              SnackBar(
                                                content: Text('Please select both From Date and To Date'),
                                                backgroundColor: Colors.red,
                                              ),
                                            );
                                          }
                                        },
                                      ),
                                    ],
                                  ),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blue,
                                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                              ),
                              child: const Text(
                                'Mark Vacation',
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                            const SizedBox(width: 16), // Space between buttons
                            // PrimaryButton_Widget(
                            //   height: 20,
                            //   text: 'Save',
                            //   onPressed: ()async {
                            //     await value.updateStaffDetails(
                            //       context: context,
                            //       staff: staff!,
                            //       staffName: staffNameController.text.trim(),
                            //       newImage: value.selectedStaffImage,
                            //     );
                            //     provider.backToPreviousScreen();
                            //     ScaffoldMessenger.of(context).showSnackBar(
                            //       SnackBar(
                            //         content:
                            //     Text('Saved Successfully'),
                            //         backgroundColor: Colors.green,
                            //       ),
                            //     );
                            //   },
                            // ),
                            PrimaryButton_Widget(
                              height: 20,
                              text: 'Save',
                              onPressed: () async {
                                String currentName = staffNameController.text.trim();

                                bool nameChanged = currentName != originalName;
                                bool imageChanged = value.selectedStaffImage != null;

                                if (!nameChanged && !imageChanged) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('Please change name or image before saving'),
                                      backgroundColor: Colors.red,
                                    ),
                                  );
                                  return;
                                }


                                await value.updateStaffDetails(
                                  context: context,
                                     staff: staff!,
                                       staffName: staffNameController.text.trim(),
                                    newImage: value.selectedStaffImage,
                                );

                                provider.backToPreviousScreen();
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('Saved Successfully'),
                                    backgroundColor: Colors.green,
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}





// Widget for custom text field
Widget buildTextFieldAddStaffNumber(
    String label,
    String hint,
    TextEditingController controller, {
      bool readOnly = false,
    }) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: const EdgeInsets.only(left: 8.0),
        child: RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: label,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
              TextSpan(
                text: '*',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.red,
                ),
              ),
            ],
          ),
        ),
      ),
      const SizedBox(height: 1),
      Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
        ),
        child: TextFormField(
          controller: controller,
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 0),
            hintText: hint,
            border: const OutlineInputBorder(borderSide: BorderSide.none),
          ),
          readOnly: readOnly,
          keyboardType: TextInputType.phone,
          maxLength: 10,
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
          ],
          validator: (value) {
            if (value == null || value.length != 10) {
              return 'Phone number must be exactly 10 digits';
            }
            return null;
          },
          onChanged: (text) {
            print('Input: $text');
          },
        ),
      ),
    ],
  );
}
