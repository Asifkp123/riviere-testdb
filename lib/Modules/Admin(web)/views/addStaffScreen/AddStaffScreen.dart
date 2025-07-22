import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:multi_select_flutter/chip_display/multi_select_chip_display.dart';
import 'package:multi_select_flutter/dialog/multi_select_dialog_field.dart';
import 'package:multi_select_flutter/util/multi_select_item.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Admin(web)/views/addStaffScreen/widgets/TextField.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../controllers/admin_controllers.dart';

class AddStaffPage extends StatelessWidget {
  final _formKey = GlobalKey<FormState>();

  AddStaffPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: AppBar(
        backgroundColor: whiteF4F4,
        title: Text_Widget(
          text: "Add Staff",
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
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(14),
                                      ),
                                      child: Consumer<AdminProvider>(
                                          builder: (context1, value, child) {
                                        return Consumer<AdminProvider>(
                                          builder: (context, categoryProvider,
                                              child) {
                                            return DropdownButtonHideUnderline(
                                              child: DropdownButton<String>(
                                                value: categoryProvider
                                                        .selectedJobRole
                                                        .isNotEmpty
                                                    ? categoryProvider
                                                        .selectedJobRole
                                                    : null,
                                                hint: const Text("Select JobRole",
                                                    style: TextStyle(
                                                        color: Colors.black)),
                                                items: value.jobRollModelList
                                                    .map((region) {
                                                  return DropdownMenuItem<
                                                      String>(
                                                    value: region.jobRollTitle,
                                                    child: Text(
                                                        region.jobRollTitle,
                                                        style: const TextStyle(
                                                            fontSize: 16,
                                                            color:
                                                                Colors.black)),
                                                  );
                                                }).toList(),
                                                onChanged: categoryProvider
                                                        .jobRoleEditable
                                                    ? (value) {
                                                        categoryProvider
                                                            .updateJobRole(
                                                                value!);
                                                      }
                                                    : null,
                                                icon: const Icon(
                                                    Icons
                                                        .keyboard_arrow_down_outlined,
                                                    color: Colors.black),
                                              ),
                                            );
                                          },
                                        );
                                      }),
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
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(14),
                                      ),
                                      child: Consumer<AdminProvider>(
                                        builder:
                                            (context, categoryProvider, child) {
                                          return DropdownButtonHideUnderline(
                                            child: DropdownButton<String>(
                                              value: categoryProvider
                                                      .selectedRegion.isNotEmpty
                                                  ? categoryProvider
                                                      .selectedRegion
                                                  : null,
                                              hint: const Text("Select Region",
                                                  style: TextStyle(
                                                      color: Colors.black)),
                                              items: categoryProvider
                                                  .regionModelList
                                                  .map((region) {
                                                return DropdownMenuItem<String>(
                                                  value: region.regionName,
                                                  child: Text(region.regionName,
                                                      style: const TextStyle(
                                                          fontSize: 16,
                                                          color: Colors.black)),
                                                );
                                              }).toList(),
                                              onChanged: categoryProvider
                                                      .regionEditable
                                                  ? (value) {
                                                      categoryProvider
                                                          .updateRegion(
                                                              value!, context);
                                                    }
                                                  : null,
                                              icon: const Icon(
                                                  Icons
                                                      .keyboard_arrow_down_outlined,
                                                  color: Colors.black),
                                            ),
                                          );
                                        },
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
                                child: Consumer<AdminProvider>(
                                  builder: (context,categoryProvider,child) {
                                    if (categoryProvider.selectedJobRole.toLowerCase() == "store operator" ||
                                        categoryProvider.selectedJobRole.toLowerCase() == "store manager") {
                                      return const SizedBox(); // or return Container() if preferred
                                    }
                                    return Column(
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
                                              vertical: 3, horizontal: 3),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(14),
                                          ),
                                          child: Consumer<AdminProvider>(
                                            builder:
                                                (context, categoryProvider, child) {
                                              return Consumer<AdminProvider>(
                                                builder: (context1, value1, child) {
                                                  if (categoryProvider
                                                      .selectedRegion.isEmpty) {
                                                    return Container(
                                                      alignment:
                                                          Alignment.centerLeft,
                                                      child: Text(
                                                        "Please select a region",
                                                        style: TextStyle(
                                                          color: Colors.grey[600],
                                                          fontSize: 14,
                                                        ),
                                                      ),
                                                    );
                                                  }

                                                  List<String> filteredRoutes =
                                                      categoryProvider
                                                          .routeDetailsList
                                                          .where((route) =>
                                                              route.region ==
                                                              categoryProvider
                                                                  .selectedRegion)
                                                          .map((route) =>
                                                              route.routeNo)
                                                          .toList();



                                                  if (filteredRoutes.isEmpty) {
                                                    return Padding(
                                                      padding:
                                                          const EdgeInsets.all(8.0),
                                                      child: Container(
                                                        alignment:
                                                            Alignment.centerLeft,
                                                        child: Text(
                                                          "No routes available for ${categoryProvider.selectedRegion}",
                                                          style: TextStyle(
                                                            color: Colors.grey[600],
                                                            fontSize: 14,
                                                          ),
                                                        ),
                                                      ),
                                                    );
                                                  }
                                                  return  Padding(
                                                    padding: const EdgeInsets.symmetric(vertical: 3),
                                                    child: (categoryProvider.selectedJobRole.toLowerCase() == "driver" ||
                                                        categoryProvider.selectedJobRole.toLowerCase() == "salesman")
                                                        ? DropdownButtonFormField<String>(
                                                      value: value1.selectedRoutes.isNotEmpty
                                                          ? value1.selectedRoutes.first
                                                          : null,
                                                      decoration: const InputDecoration(
                                                        border: InputBorder.none,
                                                        contentPadding: EdgeInsets.symmetric(horizontal: 10),
                                                      ),
                                                      hint: const Text("Select Route", style: TextStyle(color: Colors.black)),
                                                      items: filteredRoutes.map((routeNo) {
                                                        return DropdownMenuItem<String>(
                                                          value: routeNo,
                                                          child: Text(routeNo),
                                                        );
                                                      }).toList(),
                                                      onChanged: (selected) {
                                                        if (selected != null) {
                                                          value1.updateRoutes([selected]);
                                                        }
                                                      },
                                                    )
                                                        : MultiSelectDialogField(
                                                      items: filteredRoutes
                                                          .map((routeNo) => MultiSelectItem<String>(routeNo, routeNo))
                                                          .toList(),
                                                      initialValue: value1.selectedRoutes,
                                                      title: const Text("Select Routes"),
                                                      buttonText: Text(
                                                        value1.selectedRoutes.isNotEmpty
                                                            ? value1.selectedRoutes.join(", ")
                                                            : "Select Routes",
                                                        style: const TextStyle(color: Colors.black),
                                                        overflow: TextOverflow.ellipsis,
                                                      ),
                                                      onConfirm: (values) {
                                                        value1.updateRoutes(values.cast<String>());
                                                      },
                                                      chipDisplay: MultiSelectChipDisplay.none(),
                                                      decoration: const BoxDecoration(),
                                                      buttonIcon: const Icon(Icons.keyboard_arrow_down_sharp, color: Colors.black),
                                                      dialogWidth: MediaQuery.of(context).size.width * 0.3,
                                                      dialogHeight: MediaQuery.of(context).size.height * 0.3,
                                                    ),
                                                  );

                                                },
                                              );
                                            },
                                          ),
                                        ),
                                      ],
                                    );
                                  }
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
                                        keyboardType:  TextInputType.number, // Integer mode uses number keyboard
                                        decoration: const InputDecoration(
                                          contentPadding: EdgeInsets.only(left: 0),
                                          hintText: "Enter phone number",
                                          border: OutlineInputBorder(borderSide: BorderSide.none),
                                        ),
                                        autovalidateMode: AutovalidateMode.onUserInteraction, // Validate while typing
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
                              // Expanded(
                              //   child: buildTextFieldAddStaffValidator(
                              //     'Phone Number',
                              //     'Enter phone number',
                              //     staffValue.staffPhoneNumberController,
                              //     isInteger: true,
                              //   ),
                              // ),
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
                                                isExpanded: true, // Added this to make dropdown expand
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
                                          staffValue.staffWhatsappController
                                                  .text =
                                              staffValue
                                                  .staffPhoneNumberController
                                                  .text;
                                        } else {
                                          staffValue.staffWhatsappController
                                              .clear();
                                        }
                                      },
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(4.0),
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
                                        keyboardType:  TextInputType.number, // Integer mode uses number keyboard
                                        decoration: const InputDecoration(
                                          contentPadding: EdgeInsets.only(left: 0),
                                          hintText: "Enter whatsapp number",
                                          border: OutlineInputBorder(borderSide: BorderSide.none),
                                        ),
                                        autovalidateMode: AutovalidateMode.onUserInteraction, // Validate while typing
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
                              // Expanded(
                              //   child: buildTextFieldAddStaffValidator(
                              //     'Whatsapp Number',
                              //     'Enter whatsapp number',
                              //     staffValue.staffWhatsappController,
                              //     isInteger: true,
                              //   ),
                              // ),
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
                                        staffValue.selectedJobRole == "Select JobRole" ||
                                        ((staffValue.selectedJobRole.toLowerCase() != "store operator" &&
                                            staffValue.selectedJobRole.toLowerCase() != "store manager") &&
                                            staffValue.selectedRoutes.isEmpty) ||
                                        staffValue.staffNameController.text.isEmpty ||
                                        staffValue.staffPhoneNumberController.text.isEmpty ||
                                        staffValue.staffWhatsappController.text.isEmpty ||
                                        staffValue.selectedRegion.isEmpty ||
                                        staffValue.selectedEmployeeType.isEmpty ||
                                        staffValue.selectedStaffImage == null) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(
                                          content: Text('Please fill all fields!'),
                                          backgroundColor: Colors.red,
                                        ),
                                      );
                                    }

                                    else {
                                      String? empIdCheck;
                                      String? phoneCheck;

                                      print("Checking EMP_ID and PHONE_NUMBER in database...");

                                      // Check EMP_ID
                                      empIdCheck = await staffValue.checkEmpIdExists(
                                        staffValue.staffEmployeeIdController.text,
                                      );

                                      // Check PHONE_NUMBER
                                      phoneCheck = await staffValue.checkPhoneExists(
                                        staffValue.staffPhoneNumberController.text,
                                      );

                                      if (empIdCheck != null) {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(
                                            content: Text(empIdCheck), // "EMP ID already exists"
                                            backgroundColor: Colors.red,
                                          ),
                                        );
                                        return; // Stop further execution
                                      }

                                      if (phoneCheck != null) {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(
                                            content: Text(phoneCheck), // "Phone number already exists"
                                            backgroundColor: Colors.red,
                                          ),
                                        );
                                        return; // Stop further execution
                                      }

                                      // If both checks passed
                                      await staffValue.addStaffDetails(context,);
                                      staffValue.clearStaffField();

                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(
                                          content: Text('Staff details added successfully!'),
                                          backgroundColor: Colors.green,
                                        ),
                                      );
                                    }


                                  },
                                  style: ElevatedButton.styleFrom(
                                      elevation: 0,
                                      backgroundColor: blue3F9D,
                                      fixedSize: const Size(177,  41),
                                      side: const BorderSide(color:  Colors.transparent)),
                                  child: staffValue.isStaffLoading?const CircularProgressIndicator(color: Colors.white,):Text("Add",
                                      style: GoogleFonts.poppins(
                                        textStyle: TextStyle(
                                            color:  whiteFFFF,
                                            fontWeight:  wt600,
                                            fontSize:  14),
                                      )),
                                ),
                              ),
                              // Expanded(
                              //   child: PrimaryButton_Widget(
                              //     text: 'Add',
                              //     onPressed: () async {
                              //       if (staffValue.staffEmployeeIdController.text.isEmpty ||
                              //           staffValue.staffEmiratesIdController
                              //               .text.isEmpty ||
                              //           staffValue.selectedJobRole ==
                              //               "Select JobRole" ||
                              //           staffValue.selectedRoutes.isEmpty ||
                              //           staffValue
                              //               .staffNameController.text.isEmpty ||
                              //           staffValue.staffPhoneNumberController
                              //               .text.isEmpty ||
                              //           staffValue.staffWhatsappController.text
                              //               .isEmpty ||
                              //           staffValue.selectedRegion.isEmpty ||
                              //           staffValue
                              //               .selectedEmployeeType.isEmpty ||
                              //           staffValue.selectedStaffImage == null) {
                              //         ScaffoldMessenger.of(context)
                              //             .showSnackBar(
                              //           SnackBar(
                              //             content:
                              //                 Text('Please fill all fields!'),
                              //             backgroundColor: Colors.red,
                              //           ),
                              //         );
                              //       } else {
                              //         await staffValue.addStaffDetails(context);
                              //         Navigator.pop(context);
                              //         staffValue.clearStaffField();
                              //         ScaffoldMessenger.of(context)
                              //             .showSnackBar(
                              //           SnackBar(
                              //             content: Text(
                              //                 'Staff details added successfully!'),
                              //             backgroundColor: Colors.green,
                              //           ),
                              //         );
                              //       }
                              //     },
                              //   ),
                              // ),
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
