import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/views/addStaffScreen/widgets/TextField.dart';

import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../controllers/admin_controllers.dart';
import '../../controllers/databaseFuctionsController.dart';
import '../homeScreen/home_screen.dart';
import 'EditStaff.dart';

class StaffDetailsPage extends StatelessWidget {
  List<String> employeeTypes = [
    'Select Job Role',
    'Sales Executive',
    'Salesman',
    'Driver',
    'Store Operator',
    'CC Agent',
    'Cashier',
    'Head Cashier',
    'Finance Manager',
    'Service Technician',
    'Sales Manager',
    'CC Manager',
    'Store Manager',
    'Branch Manager',
  ];

  final String staffId;
  final String staffImage;
  final String staffRegion;
  final String staffJobRole;
  final String staffRoute;
  StaffDetailsPage({
    super.key,
    required this.staffId,
    required this.staffImage,
    required this.staffRegion,
    required this.staffJobRole,
    required this.staffRoute,
  });

  @override
  Widget build(BuildContext context) {
    final staffProvider = Provider.of<AdminController>(context, listen: false);
    staffProvider.fetchDeactivationStatus(staffId);
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: AppBar(
        backgroundColor: whiteF4F4,
        title: Text_Widget(
          text: "Staff Details",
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
              constraints: BoxConstraints(maxWidth: 900),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Consumer<AdminController>(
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
                            child: staffValue.selectedImage == null
                                ? Icon(
                                    size: 55,
                                    Icons.person,
                                    color: greyEAED,
                                  )
                                : ClipRRect(
                                    borderRadius: BorderRadius.circular(30),
                                    child: Image.memory(
                                      staffValue.selectedImage!,
                                      width: 120,
                                      height: 120,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                          ),
                        ),
                        SizedBox(height: 15),
                        InkWell(
                          onTap: () async {
                            await staffValue.pickImage(context);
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
                        SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(left: 8.0),
                                    child: Text(
                                      'Job Role',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey[600],
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 1),
                                  Container(
                                    height: 59,
                                    width: 500,
                                    margin: EdgeInsets.symmetric(horizontal: 4),
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 3, vertical: 8),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                    child: Consumer<AdminController>(
                                      builder:
                                          (context, categoryProvider, child) {
                                        return DropdownButtonHideUnderline(
                                          child: DropdownButton<String>(
                                            dropdownColor: Colors.white,
                                            value: categoryProvider
                                                    .selectedEmployeeType
                                                    .isNotEmpty
                                                ? categoryProvider
                                                    .selectedEmployeeType
                                                : staffJobRole,
                                            items:
                                                employeeTypes.map((category) {
                                              return DropdownMenuItem<String>(
                                                value: category,
                                                child: Text(
                                                  category,
                                                  style: TextStyle(
                                                    fontSize: 16,
                                                    color: Colors.black,
                                                  ),
                                                ),
                                              );
                                            }).toList(),
                                            onChanged: (value) {
                                              categoryProvider
                                                  .updateEmployeeType(value!);
                                            },
                                            icon: Icon(
                                              Icons
                                                  .keyboard_arrow_down_outlined,
                                              color: Colors.black,
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(left: 8.0),
                                    child: Text(
                                      'Region',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey[600],
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 1),
                                  Container(
                                    height: 59,
                                    width: 500,
                                    margin: EdgeInsets.symmetric(horizontal: 4),
                                    padding: EdgeInsets.symmetric(
                                        vertical: 3, horizontal: 8),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                    child: Consumer<AdminController>(
                                      builder:
                                          (context, categoryProvider, child) {
                                        return DropdownButtonHideUnderline(
                                          child: DropdownButton<String>(
                                            value: categoryProvider
                                                    .selectedRegion.isNotEmpty
                                                ? categoryProvider
                                                    .selectedRegion
                                                : null,
                                            hint: Text("Select Region",
                                                style: TextStyle(
                                                    color: Colors.black)),
                                            items: categoryProvider
                                                .regionModelList
                                                .map((region) {
                                              return DropdownMenuItem<String>(
                                                value: region.regionName,
                                                child: Text(region.regionName,
                                                    style: TextStyle(
                                                        fontSize: 16,
                                                        color: Colors.black)),
                                              );
                                            }).toList(),
                                            onChanged: null,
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
                        SizedBox(height: 14),
                        Row(
                          children: [
                            Expanded(
                              child: buildTextFieldAddStaff(
                                readOnly: true,
                                'Employee ID',
                                'Enter employee id',
                                staffValue.staffEmployeeIdController,
                              ),
                            ),
                            SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(left: 8.0),
                                    child: Text(
                                      'Route',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey[600],
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 1),
                                  Container(
                                    height: 59,
                                    width: 500,
                                    margin: EdgeInsets.symmetric(horizontal: 4),
                                    padding: EdgeInsets.symmetric(
                                        vertical: 3, horizontal: 8),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                    child: Consumer<AdminController>(
                                        builder: (context1, value1, child) {
                                      return Consumer<DatabaseFunctionProvider>(
                                        builder:
                                            (context, categoryProvider, child) {
                                          return DropdownButtonHideUnderline(
                                            child: DropdownButton<String>(
                                              value: value1.selectedRouteNo
                                                      .isNotEmpty
                                                  ? value1.selectedRouteNo
                                                  : null,
                                              hint: Text("Select Route",
                                                  style: TextStyle(
                                                      color: Colors.black)),
                                              items: categoryProvider
                                                  .routeDetailsList
                                                  .map((region) {
                                                return DropdownMenuItem<String>(
                                                  value: region.routeNo,
                                                  child: Text(region.routeNo,
                                                      style: TextStyle(
                                                          fontSize: 16,
                                                          color: Colors.black)),
                                                );
                                              }).toList(),
                                              onChanged: value1.isEditable
                                                  ? (value) {
                                                      value1
                                                          .updateRoute(value!);
                                                    }
                                                  : null,
                                              icon: Icon(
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
                          ],
                        ),
                        SizedBox(height: 14),
                        Row(
                          children: [
                            Expanded(
                              child: buildTextFieldAddStaff(
                                readOnly: true,
                                'Staff Name',
                                'Enter staff name',
                                staffValue.staffNameController,
                              ),
                            ),
                            SizedBox(width: 16),
                            Expanded(
                              child: buildTextFieldAddStaff(
                                readOnly: true,
                                'Emirates ID',
                                'Enter emirates id',
                                staffValue.staffEmiratesIdController,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 14),
                        Row(
                          children: [
                            Expanded(
                              child: buildTextFieldAddStaff(
                                readOnly: true,
                                'Phone Number',
                                'Enter phone number',
                                staffValue.staffPhoneNumberController,
                              ),
                            ),
                            SizedBox(width: 16),
                            Expanded(child: SizedBox()),
                            Column(
                              children: [
                                InkWell(
                                  onTap: () {
                                    callNext(
                                        StaffEditPage(
                                          staffImage: staffImage,
                                          staffRoute: staffRoute,
                                          staffRegion: staffRegion,
                                          staffJobRole: staffJobRole,
                                          staffId: staffId,
                                        ),
                                        context);
                                  },
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 15, vertical: 7),
                                    decoration: BoxDecoration(
                                      color: Colors.white, // Fill color white
                                      borderRadius: BorderRadius.circular(20),
                                      border: Border.all(color: Color(0xFF2C3F9D)),
                                    ),
                                    child: Row(
                                      children: [
                                        Image.asset(
                                          "assets/editIcons.png",
                                          scale: 4,
                                        ),
                                        SizedBox(width: 5),
                                        InkWell(
                                          child: Text(
                                            "Edit",
                                            style: GoogleFonts.poppins(
                                                fontSize: 16,
                                                color: Color(0xFF2C3F9D),
                                                fontWeight: wt500),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                sizedBoxHT10,
                                InkWell(
                                  onTap: () {
                                    showDialog(
                                      context: context,
                                      builder: (BuildContext context) {
                                        return AlertDialog(
                                          title: Text("Confirm Delete"),
                                          content: Text("Are you sure you want to delete this building?"),
                                          actions: [
                                            TextButton(
                                              onPressed: () {
                                                Navigator.of(context).pop();
                                              },
                                              child: Text("Cancel"),
                                            ),
                                            TextButton(
                                              onPressed: () {
                                               staffValue.deleteStaff(staffId);
                                               staffValue.getStaffDetails();
                                                callNextReplacement(HomeScreenForAdmin(), context);
                                              },
                                              child: Text("OK"),
                                            ),
                                          ],
                                        );
                                      },
                                    );
                                  },
                                  child: Container(
                                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(20),
                                      border: Border.all(color: Color(0xFF2C3F9D)),
                                    ),
                                    child: Row(
                                      children: [
                                        Icon(
                                          Icons.delete,
                                          color: Colors.red,
                                          size: 20,
                                        ),
                                        SizedBox(width: 5),
                                        Text(
                                          "Delete",
                                          style: GoogleFonts.poppins(
                                              fontSize: 14,
                                              color: Color(0xFF2C3F9D),
                                              fontWeight: wt500
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),

                        SizedBox(height: 14),
                        // Consumer<MainProvider>(
                        //   builder: (context, value, child) {
                        //     return Row(
                        //       children: [
                        //         Transform.scale(
                        //           scale: 0.9,
                        //           child: Checkbox(
                        //             value: value.isSameAsMobileTwo,
                        //             onChanged: (bool? value1) {
                        //               value.toggleSameAsMobileTwo(value1!);
                        //             },
                        //             shape: RoundedRectangleBorder(
                        //               borderRadius: BorderRadius.circular(4.0),
                        //             ),
                        //             activeColor: blue3F9D,
                        //             checkColor: Colors.white,
                        //             side: BorderSide(color: grey9F9F),
                        //           ),
                        //         ),
                        //         Text('WhatsApp number same as above',
                        //             style: GoogleFonts.poppins(
                        //               textStyle: TextStyle(
                        //                 color: black0000,
                        //                 fontWeight: wt500,
                        //                 fontSize: font12,
                        //               ),
                        //             )),
                        //       ],
                        //     );
                        //   },
                        // ),
                        SizedBox(height: 14),
                        Row(
                          children: [
                            Expanded(
                              child: buildTextFieldAddStaff(
                                readOnly: true,
                                'Whatsapp Number',
                                'Enter whatsapp number',
                                staffValue.staffWhatsappController,
                              ),
                            ),
                            SizedBox(width: 16),
                            Expanded(child: SizedBox()),
                          ],
                        ),
                        SizedBox(height: 24),
                        // Row(
                        //   children: [
                        //     Expanded(
                        //       child: SecondaryButton_Widget(
                        //         text: 'Cancel',
                        //         onPressed: () {
                        //           Navigator.pop(context);
                        //         },
                        //       ),
                        //     ),
                        //     SizedBox(width: 16),
                        //     Expanded(
                        //       child: PrimaryButton_Widget(
                        //         text: 'Edit',
                        //         onPressed: () {
                        //         callNext(StaffEditPage(), context);
                        //         },
                        //       ),
                        //     ),
                        //   ],
                        // ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
