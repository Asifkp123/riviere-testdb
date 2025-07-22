import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:multi_select_flutter/chip_display/multi_select_chip_display.dart';
import 'package:multi_select_flutter/dialog/multi_select_dialog_field.dart';
import 'package:multi_select_flutter/util/multi_select_item.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Admin(web)/views/routes/route_home_screen_for_admin.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../controllers/admin_controllers.dart';
import '../../models/RoutesModel.dart';
import '../addStaffScreen/widgets/TextField.dart';

class AddSalesManForRoutePage extends StatelessWidget {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final String jobRole;

  AdminViewRoutesModel route;
  final String addedByID;
  final String addedByPhone;
  final String addedByName;

  AddSalesManForRoutePage({
    super.key,
    required this.jobRole,

    required this.addedByID,
    required this.addedByPhone,
    required this.addedByName,
    required this.route,
  });

  @override
  Widget build(BuildContext context) {
    // Set the non-editable values in the provider when the widget is built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final adminProvider = Provider.of<AdminProvider>(context, listen: false);
      adminProvider.updateJobRole(jobRole);
      adminProvider.updateRegion(route.regionName, context);
      adminProvider.updateRoutes([route.routeNo]);
      // adminProvider.setJobRoleEditable(false);
      // adminProvider.setRegionEditable(false);
    });

    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: AppBar(
        backgroundColor: whiteF4F4,
        title: Text_Widget(
          text: "Add SalesMan",
          fontSize: 22,
          fontweight: wt500,
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Center(
            child: Container(
              constraints: const BoxConstraints(maxWidth: 900),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Consumer<AdminProvider>(
                      builder: (context, staffValue, child) => Column(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              color: Colors.white,
                            ),
                            height: 120,
                            width: 120,
                            child: Center(
                              child: staffValue.selectedStaffImage == null
                                  ? const Icon(
                                size: 55,
                                Icons.person,
                                color: greyEAED,
                              )
                                  : ClipRRect(
                                borderRadius: BorderRadius.circular(30),
                                child: Image.memory(
                                  staffValue.selectedStaffImage!,
                                  width: 120,
                                  height: 120,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 15),
                          InkWell(
                            onTap: () async {
                              await staffValue.pickStaffImage(context);
                            },
                            child: Container(
                              width: 130,
                              padding: const EdgeInsets.symmetric(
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
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(left: 8.0),
                                      child: RichText(
                                        text: TextSpan(
                                          children: [
                                            TextSpan(
                                              text: 'Job Role ',
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: Colors.grey[600],
                                              ),
                                            ),
                                            const TextSpan(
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
                                      height: 59,
                                      width: 500,
                                      margin:
                                      const EdgeInsets.symmetric(horizontal: 4),
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 3, vertical: 8),
                                      decoration: BoxDecoration(
                                        color: Colors.grey[200],
                                        borderRadius: BorderRadius.circular(14),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                                        child: Text(
                                          jobRole,
                                          style: const TextStyle(
                                              fontSize: 16, color: Colors.black),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(left: 8.0),
                                      child: RichText(
                                        text: TextSpan(
                                          children: [
                                            TextSpan(
                                              text: 'Region ',
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: Colors.grey[600],
                                              ),
                                            ),
                                            const TextSpan(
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
                                      height: 59,
                                      width: 500,
                                      margin:
                                      const EdgeInsets.symmetric(horizontal: 4),
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 3, horizontal: 8),
                                      decoration: BoxDecoration(
                                        color: Colors.grey[200],
                                        borderRadius: BorderRadius.circular(14),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                                        child: Text(
                                          route.regionName,
                                          style: const TextStyle(
                                              fontSize: 16, color: Colors.black),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          Row(
                            children: [
                              Expanded(
                                child: buildTextFieldAddStaffValidator(
                                  'Employee ID',
                                  'Enter employee id',
                                  staffValue.staffEmployeeIdController,
                                  isInteger: true,
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(left: 8.0),
                                      child: RichText(
                                        text: TextSpan(
                                          children: [
                                            TextSpan(
                                              text: 'Route ',
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: Colors.grey[600],
                                              ),
                                            ),
                                            const TextSpan(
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
                                      height: 59,
                                      width: 500,
                                      margin:
                                      const EdgeInsets.symmetric(horizontal: 4),
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 3, horizontal: 8),
                                      decoration: BoxDecoration(
                                        color: Colors.grey[200],
                                        borderRadius: BorderRadius.circular(14),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                                        child: Text(
                                          route.routeNo,
                                          style: const TextStyle(
                                              fontSize: 16, color: Colors.black),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          Row(
                            children: [
                              Expanded(
                                child: buildTextFieldAddStaffValidator(
                                  'Staff Name',
                                  'Enter staff name',
                                  staffValue.staffNameController,
                                  isInteger: false,
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: buildTextFieldAddStaffValidator(
                                  'Emirates ID',
                                  'Enter emirates id',
                                  staffValue.staffEmiratesIdController,
                                  isInteger: true,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(left: 8.0),
                                      child: RichText(
                                        text: TextSpan(
                                          children: [
                                            TextSpan(
                                              text: "Phone Number",
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: Colors.grey[600],
                                              ),
                                            ),
                                            const TextSpan(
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
                                    const SizedBox(height: 4),
                                    Container(
                                      margin: const EdgeInsets.symmetric(horizontal: 4),
                                      padding: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(14),
                                      ),
                                      child: TextFormField(
                                        inputFormatters: [
                                          FilteringTextInputFormatter.digitsOnly,
                                          LengthLimitingTextInputFormatter(15)
                                        ],
                                        controller: staffValue.staffPhoneNumberController,
                                        keyboardType: TextInputType.number,
                                        decoration: const InputDecoration(
                                          contentPadding: EdgeInsets.only(left: 0),
                                          hintText: "Enter phone number",
                                          border: OutlineInputBorder(borderSide: BorderSide.none),
                                        ),
                                        autovalidateMode: AutovalidateMode.onUserInteraction,
                                        validator: (value) {
                                          if (value == null || value.isEmpty) {
                                            return 'Please enter mobile number';
                                          }
                                          if (value.length < 7) {
                                            return 'Mobile number must be at least 7 digits';
                                          }
                                          if (value.length > 15) {
                                            return 'Mobile number cannot exceed 15 digits';
                                          }
                                          if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
                                            return 'Please enter a valid number';
                                          }
                                          return null;
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Consumer<AdminProvider>(
                                  builder: (context, staffValue, child) {
                                    if (staffValue.showSectionDropdown) {
                                      return Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          const SizedBox(height: 14),
                                          Padding(
                                            padding: const EdgeInsets.only(left: 8.0),
                                            child: RichText(
                                              text: TextSpan(
                                                children: [
                                                  TextSpan(
                                                    text: 'Route Section',
                                                    style: TextStyle(
                                                      fontSize: 12,
                                                      color: Colors.grey[600],
                                                    ),
                                                  ),
                                                  const TextSpan(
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
                                            height: 59,
                                            width: double.infinity,
                                            margin: const EdgeInsets.symmetric(horizontal: 4),
                                            padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 8),
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.circular(14),
                                            ),
                                            child: DropdownButtonHideUnderline(
                                              child: DropdownButton<String>(
                                                value: staffValue.selectedSection.isNotEmpty
                                                    ? staffValue.selectedSection
                                                    : null,
                                                hint: const Text("Select Section",
                                                    style: TextStyle(color: Colors.black)),
                                                items: staffValue.sectionOptions.map((section) {
                                                  return DropdownMenuItem<String>(
                                                    value: section,
                                                    child: Text(section,
                                                        style: const TextStyle(
                                                            fontSize: 16, color: Colors.black)),
                                                  );
                                                }).toList(),
                                                onChanged: (value) {
                                                  staffValue.updateSection(value!);
                                                },
                                                icon: const Icon(Icons.keyboard_arrow_down_outlined,
                                                    color: Colors.black),
                                                isExpanded: true,
                                              ),
                                            ),
                                          ),
                                        ],
                                      );
                                    } else {
                                      return const SizedBox();
                                    }
                                  },
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          Consumer<AdminProvider>(
                            builder: (context, value, child) {
                              return Row(
                                children: [
                                  Transform.scale(
                                    scale: 0.9,
                                    child: Checkbox(
                                      value: value.isSameAsMobileTwo,
                                      onChanged: (bool? value1) {
                                        value.toggleSameAsMobileTwo(value1!);
                                        if (value1) {
                                          staffValue.staffWhatsappController.text =
                                              staffValue.staffPhoneNumberController.text;
                                        } else {
                                          staffValue.staffWhatsappController.clear();
                                        }
                                      },
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(4.0),
                                      ),
                                      activeColor: blue3F9D,
                                      checkColor: Colors.white,
                                      side: const BorderSide(color: grey9F9F),
                                    ),
                                  ),
                                  Text('WhatsApp number same as above',
                                      style: GoogleFonts.poppins(
                                        textStyle: TextStyle(
                                          color: black0000,
                                          fontWeight: wt500,
                                          fontSize: font12,
                                        ),
                                      )),
                                ],
                              );
                            },
                          ),
                          const SizedBox(height: 14),
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(left: 8.0),
                                      child: RichText(
                                        text: TextSpan(
                                          children: [
                                            TextSpan(
                                              text: "Whatsapp Number",
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: Colors.grey[600],
                                              ),
                                            ),
                                            const TextSpan(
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
                                    const SizedBox(height: 4),
                                    Container(
                                      margin: const EdgeInsets.symmetric(horizontal: 4),
                                      padding: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(14),
                                      ),
                                      child: TextFormField(
                                        inputFormatters: [
                                          FilteringTextInputFormatter.digitsOnly,
                                          LengthLimitingTextInputFormatter(15)
                                        ],
                                        controller: staffValue.staffWhatsappController,
                                        keyboardType: TextInputType.number,
                                        decoration: const InputDecoration(
                                          contentPadding: EdgeInsets.only(left: 0),
                                          hintText: "Enter whatsapp number",
                                          border: OutlineInputBorder(borderSide: BorderSide.none),
                                        ),
                                        autovalidateMode: AutovalidateMode.onUserInteraction,
                                        validator: (value) {
                                          if (value == null || value.isEmpty) {
                                            return 'Please enter mobile number';
                                          }
                                          if (value.length < 7) {
                                            return 'Mobile number must be at least 7 digits';
                                          }
                                          if (value.length > 15) {
                                            return 'Mobile number cannot exceed 15 digits';
                                          }
                                          if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
                                            return 'Please enter a valid number';
                                          }
                                          return null;
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 16),
                              const Expanded(child: SizedBox()),
                            ],
                          ),
                          const SizedBox(height: 24),
                          Row(
                            children: [
                              Expanded(
                                child: SecondaryButton_Widget(
                                  text: 'Cancel',
                                  onPressed: () {
                                    Navigator.pop(context);
                                  },
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: ElevatedButton(
                                  autofocus: true,
                                  onPressed: () async {
                                    if (staffValue.staffEmployeeIdController.text.isEmpty ||
                                        staffValue.staffEmiratesIdController.text.isEmpty ||
                                        staffValue.staffNameController.text.isEmpty ||
                                        staffValue.staffPhoneNumberController.text.isEmpty ||
                                        staffValue.staffWhatsappController.text.isEmpty ||
                                        staffValue.selectedStaffImage == null) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(
                                          content: Text('Please fill all fields!'),
                                          backgroundColor: Colors.red,
                                        ),
                                      );
                                    } else {
                                      String? empIdCheck;
                                      String? phoneCheck;

                                      print("Checking EMP_ID and PHONE_NUMBER in database...");

                                      empIdCheck = await staffValue.checkEmpIdExists(
                                        staffValue.staffEmployeeIdController.text,
                                      );

                                      phoneCheck = await staffValue.checkPhoneExists(
                                        staffValue.staffPhoneNumberController.text,
                                      );

                                      if (empIdCheck != null) {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(
                                            content: Text(empIdCheck),
                                            backgroundColor: Colors.red,
                                          ),
                                        );
                                        return;
                                      }

                                      if (phoneCheck != null) {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(
                                            content: Text(phoneCheck),
                                            backgroundColor: Colors.red,
                                          ),
                                        );
                                        return;
                                      }

                                      await staffValue.addStaffDetailsFromRoute(context,route.regionID,addedByName,addedByPhone,addedByID,);

                                      callNext(RouteHomeScreenForAdmin(), context);
                                      // ScaffoldMessenger.of(context).showSnackBar(
                                      //   const SnackBar(
                                      //     content: Text('Staff details added successfully!'),
                                      //     backgroundColor: Colors.green,
                                      //   ),
                                      // );
                                    }
                                  },
                                  style: ElevatedButton.styleFrom(
                                      elevation: 0,
                                      backgroundColor: blue3F9D,
                                      fixedSize: const Size(177, 41),
                                      side: const BorderSide(color: Colors.transparent)),
                                  child: staffValue.isStaffLoading
                                      ? const CircularProgressIndicator(color: Colors.white)
                                      : Text(
                                    "Add",
                                    style: GoogleFonts.poppins(
                                      textStyle: TextStyle(
                                          color: whiteFFFF,
                                          fontWeight: wt600,
                                          fontSize: 14),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}