import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
// import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/views/addStaffScreen/tabScreens.dart';
import 'package:riviere/Modules/Admin(web)/views/addStaffScreen/widgets/tabbars.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'AddStaffScreen.dart';

class StaffListPage extends StatelessWidget {
  StaffListPage({super.key});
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

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenControllerForAdmin>(context);
    final adminValue = Provider.of<AdminController>(context);


    int totalNotifications = adminValue.addStaffDetailsList.length;
    int staffsOfSalesExecutive = 90;
    int staffsOfDriver = 220;
    int staffsOfStoreOperator = 120;
    int staffsOfCCAgent = 110;
    int staffsOfCashier = 96;
    int staffsOfHeadCashier = 105;
    int staffsOfFinanceManager = 320;
    int staffsOfServiceTechnician = 123;
    int staffsOfSalesManager = 231;
    int staffsOfCCManager = 221;
    int staffsOfStoreManager = 111;
    int staffsOfBranchManager = 123;
    switch (provider.selectedEmployee) {
      case 'All':
        provider.employeeCount = totalNotifications;
        break;
      case 'Sales Executive':
        provider.employeeCount = staffsOfSalesExecutive;
        break;
      case 'Driver':
        provider.employeeCount = staffsOfDriver;
        break;
      case 'Store Operator':
        provider.employeeCount = staffsOfStoreOperator;
        break;
      case 'CC Agent':
        provider.employeeCount = staffsOfCCAgent;
        break;
      case 'Cashier':
        provider.employeeCount = staffsOfCashier;
        break;
      case 'Head Cashier':
        provider.employeeCount = staffsOfHeadCashier;
        break;
      case 'Finance Manager':
        provider.employeeCount = staffsOfFinanceManager;
        break;
      case 'Service Technician':
        provider.employeeCount = staffsOfServiceTechnician;
        break;
      case 'Sales Manager':
        provider.employeeCount = staffsOfSalesManager;
        break;
      case 'CC Manager':
        provider.employeeCount = staffsOfCCManager;
        break;
      case 'Store Manager':
        provider.employeeCount = staffsOfStoreManager;
        break;
      case 'Branch Manager':
        provider.employeeCount = staffsOfBranchManager;
        break;
      default:
        provider.employeeCount =
            0; // Default case for handling unexpected values
        break;
    }

    return Consumer<AdminController>(builder: (
      context1,
      staffValue,
      child,
    ) {
      return Container(
        height: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: whiteFFFF,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              spreadRadius: 1,
              blurRadius: 2,
              offset: Offset(0, 3), // changes position of shadow
            ),
          ],
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              Container(
                padding: EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      spreadRadius: 1,
                      blurRadius: 2,
                      offset: const Offset(0, 4), // changes position of shadow
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Text_Widget(
                      text: "Add Staffs",
                      fontSize: 22,
                      fontweight: wt500,
                    ),
                    Spacer(),
                    Container(
                      width: 180,
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.all(
                          Radius.circular(30.0),
                        ),
                        // color: whiteFFFF,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.5),
                            spreadRadius: 1,
                            blurRadius: 2,
                            offset: const Offset(
                                0, 1), // changes position of shadow
                          ),
                        ],
                      ),
                      child: const TextField(
                        decoration: InputDecoration(
                          fillColor: whiteFFFF,
                          filled: true,
                          hintText: 'Search Here',
                          prefixIcon: Padding(
                            padding: EdgeInsets.only(left: 10.0),
                            child: Icon(Icons.search),
                          ),
                          border: OutlineInputBorder(
                            borderSide: BorderSide(color: grey5454),
                            borderRadius: BorderRadius.all(
                              Radius.circular(30.0),
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: grey5454),
                            borderRadius: BorderRadius.all(
                              Radius.circular(30.0),
                            ),
                          ),
                          disabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: grey5454),
                            borderRadius: BorderRadius.all(
                              Radius.circular(30.0),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius:
                                BorderRadius.all(Radius.circular(30.0)),
                          ),
                        ),
                      ),
                    ),
                    sizedBoxWT15,
                    PrimaryButton_Widget(
                      width: 240,
                      text: 'Add Staff',
                      fontSize: 19,
                      fontweight: wt500,
                      onPressed: () {
                        staffValue.clearStaffField();
                        callNext(AddStaffPage(), context);
                        // showDialog(
                        //     context: context,
                        //     builder: (BuildContext context) {
                        //       return StatefulBuilder(
                        //         builder: (context,setState) {
                        //           return AlertDialog(
                        //             backgroundColor: whiteF4F4,
                        //             title: Align(
                        //                 alignment: Alignment.topCenter,
                        //                 child: Row(
                        //                   mainAxisAlignment:
                        //                       MainAxisAlignment.spaceBetween,
                        //                   children: [
                        //                     SizedBox(),
                        //                     Text_Widget(
                        //                       text: "Add Staff",
                        //                       fontSize: 22,
                        //                       fontweight: wt500,
                        //                     ),
                        //                     InkWell(
                        //                       onTap: () {
                        //                         back(context);
                        //                       },
                        //                       child: CircleAvatar(
                        //                           backgroundColor: Colors.white,
                        //                           child: Center(
                        //                               child: Icon(
                        //                                   Icons.close_rounded))),
                        //                     ),
                        //                   ],
                        //                 )),
                        //             content: SingleChildScrollView(
                        //               child: SizedBox(
                        //                 width: 900,
                        //                 child: Column(
                        //                   mainAxisSize: MainAxisSize.min,
                        //                   children: [
                        //                     Container(
                        //                       decoration: BoxDecoration(
                        //                         borderRadius: BorderRadius.circular(30),
                        //                         color: Colors.white,
                        //                       ),
                        //                       height: 120,
                        //                       width: 120,
                        //                       child: Center(
                        //                         child: staffValue.selectedImage == null
                        //                             ? Icon(
                        //                           size: 55,
                        //                           Icons.person,
                        //                           color: greyEAED,
                        //                         )
                        //                             : ClipRRect(
                        //                           borderRadius: BorderRadius.circular(30),
                        //                           child: Image.memory(
                        //                             staffValue.selectedImage!,
                        //                             width: 120,
                        //                             height: 120,
                        //                             fit: BoxFit.cover,
                        //                           ),
                        //                         ),
                        //
                        //                       ),
                        //                     ),
                        //                     SizedBox(
                        //                       height: 15,
                        //                     ),
                        //                     InkWell(
                        //                       onTap: () async {
                        //
                        //                         setState(() {
                        //                            staffValue.pickImage();
                        //                         });
                        //                       },
                        //                       child: Container(
                        //                         width: 130,
                        //                         padding: EdgeInsets.symmetric(
                        //                             vertical: 8, horizontal: 10),
                        //                         decoration: BoxDecoration(
                        //                             border: Border.all(
                        //                                 color: greyDADA, width: .5),
                        //                             borderRadius:
                        //                                 BorderRadius.circular(8),
                        //                             color: Colors.white),
                        //                         child: Center(
                        //                             child: Text_Widget(
                        //                           text: 'Upload Photo',
                        //                           fontSize: 14,
                        //                           fontweight: wt500,
                        //                           color: blue3F9D,
                        //                         )),
                        //                       ),
                        //                     ),
                        //                     SizedBox(
                        //                       height: 16,
                        //                     ),
                        //                     Row(
                        //                       children: [
                        //                         Expanded(
                        //                           child: Column(
                        //                             crossAxisAlignment:
                        //                                 CrossAxisAlignment.start,
                        //                             children: [
                        //                               Padding(
                        //                                 padding:
                        //
                        //                                     const EdgeInsets.only(
                        //                                         left: 8.0),
                        //                                 child: Text(
                        //                                   'Job Role',
                        //                                   style: TextStyle(
                        //                                       fontSize: 12,
                        //                                       color:
                        //                                           Colors.grey[600]),
                        //                                 ),
                        //                               ),
                        //                               SizedBox(height: 1),
                        //                               Container(
                        //                                 height: 59,
                        //                                 width: double.infinity,
                        //                                 margin:
                        //                                     EdgeInsets.symmetric(
                        //                                         horizontal: 4),
                        //                                 padding: EdgeInsets.symmetric(horizontal: 3,vertical: 8),
                        //                                 decoration: BoxDecoration(
                        //                                   color: Colors.white,
                        //                                   borderRadius:
                        //                                       BorderRadius.circular(
                        //                                           14),
                        //                                 ),
                        //                                 child: Consumer<
                        //                                     AdminController>(
                        //                                   builder: (context,
                        //                                       categoryProvider,
                        //                                       child) {
                        //                                     return DropdownButtonHideUnderline(
                        //                                       child: DropdownButton<
                        //                                           String>(
                        //                                         dropdownColor:
                        //                                             Colors.white,
                        //                                         value: categoryProvider.selectedEmployeeType, items: employeeTypes
                        //                                             .map(
                        //                                                 (category) {
                        //                                           return DropdownMenuItem<
                        //                                               String>(
                        //                                             value: category,
                        //                                             child: Text(
                        //                                               category,
                        //                                               style: TextStyle(
                        //                                                   fontSize:
                        //                                                       16,
                        //                                                   color: Colors
                        //                                                       .black),
                        //                                             ),
                        //                                           );
                        //                                         }).toList(),
                        //                                         onChanged: (value) {
                        //                                           categoryProvider
                        //                                               .updateEmployeeType(
                        //                                                   value!);
                        //                                         },
                        //                                         icon: Icon(
                        //                                             Icons
                        //                                                 .keyboard_arrow_down_outlined,
                        //                                             color: Colors
                        //                                                 .black),
                        //                                       ),
                        //                                     );
                        //                                   },
                        //                                 ),
                        //                               ),
                        //                             ],
                        //                           ),
                        //                         ),
                        //                         SizedBox(width: 16),
                        //                         Expanded(
                        //                           child: Column(
                        //                             crossAxisAlignment:
                        //                                 CrossAxisAlignment.start,
                        //                             children: [
                        //                               Padding(
                        //                                 padding:
                        //                                     const EdgeInsets.only(
                        //                                         left: 8.0),
                        //                                 child: Text(
                        //                                   'Region',
                        //                                   style: TextStyle(
                        //                                       fontSize: 12,
                        //                                       color:
                        //                                           Colors.grey[600]),
                        //                                 ),
                        //                               ),
                        //                               SizedBox(height: 1),
                        //                               Container(
                        //                                   height: 59,
                        //                                   width: double.infinity,
                        //                                   margin:
                        //                                       EdgeInsets.symmetric(
                        //                                           horizontal: 4),
                        //                                   padding:
                        //                                       EdgeInsets.symmetric(vertical: 3,horizontal: 8),
                        //                                   decoration: BoxDecoration(
                        //                                     color: Colors.white,
                        //                                     borderRadius:
                        //                                         BorderRadius
                        //                                             .circular(14),
                        //                                   ),
                        //                                   child: Consumer<
                        //                                       AdminController>(
                        //                                     builder: (context,
                        //                                         categoryProvider,
                        //                                         child) {
                        //                                       return DropdownButtonHideUnderline(
                        //                                         child:
                        //                                             DropdownButton<
                        //                                                 String>(
                        //                                           value: categoryProvider
                        //                                                   .selectedRegion
                        //                                                   .isNotEmpty
                        //                                               ? categoryProvider
                        //                                                   .selectedRegion
                        //                                               : null,
                        //                                           hint: Text(
                        //                                               "Select Region",style:
                        //                                             TextStyle(
                        //                                               color: Colors.black
                        //                                             )), items: categoryProvider.regionModelList
                        //                                               .map(
                        //                                                   (region) {
                        //                                             return DropdownMenuItem<
                        //                                                 String>(
                        //                                               value: region
                        //                                                   .regionName,
                        //                                               child: Text(
                        //                                                   region
                        //                                                       .regionName,
                        //                                                   style: TextStyle(
                        //                                                       fontSize:
                        //                                                           16,
                        //                                                       color:
                        //                                                           Colors.black)),
                        //                                             );
                        //                                           }).toList(),
                        //                                           onChanged:
                        //                                               (value) {
                        //                                             categoryProvider
                        //                                                 .updateRegion(
                        //                                                     value!);
                        //                                           },
                        //                                           icon: Icon(
                        //                                               Icons
                        //                                                   .keyboard_arrow_down_outlined,
                        //                                               color: Colors
                        //                                                   .black),
                        //                                         ),
                        //                                       );
                        //                                     },
                        //                                   )),
                        //                             ],
                        //                           ),
                        //                         ),
                        //                       ],
                        //                     ),
                        //                     SizedBox(
                        //                       height: 14,
                        //                     ),
                        //                     Row(
                        //                       children: [
                        //                         Expanded(
                        //                           child: buildTextField(
                        //                               'Employee ID',
                        //                               'Enter employee id',
                        //                               staffValue.staffEmployeeIdController),
                        //                         ),
                        //                         SizedBox(
                        //                           width: 16,
                        //                         ),
                        //                         Expanded(
                        //                           child: buildTextField(
                        //                               'Route',
                        //                               'Enter Route',
                        //                               staffValue
                        //                                   .staffRoteController),
                        //                         ),
                        //                       ],
                        //                     ),
                        //                     SizedBox(
                        //                       height: 14,
                        //                     ),
                        //                     Row(
                        //                       children: [
                        //                         Expanded(
                        //                           child: buildTextField(
                        //                               'Staff Name',
                        //                               'Enter staff name',
                        //                               staffValue
                        //                                   .staffNameController),
                        //                         ),
                        //                         SizedBox(
                        //                           width: 16,
                        //                         ),
                        //                         Expanded(
                        //                           child: buildTextField(
                        //                               'Emirates ID',
                        //                               'Enter emirates id',
                        //                               staffValue
                        //                                   .staffEmiratesIdController),
                        //                         ),
                        //                       ],
                        //                     ),
                        //                     SizedBox(
                        //                       height: 14,
                        //                     ),
                        //                     Row(
                        //                       children: [
                        //                         Expanded(
                        //                           child: buildTextField(
                        //                               'Phone Number',
                        //                               'Enter phone number',
                        //                               staffValue
                        //                                   .staffPhoneNumberController),
                        //                         ),
                        //                         SizedBox(
                        //                           width: 16,
                        //                         ),
                        //                         Expanded(
                        //
                        //                           child: SizedBox(),
                        //                         ),
                        //                       ],
                        //                     ),
                        //                     SizedBox(
                        //                       height: 14,
                        //                     ),
                        //                     Consumer<MainProvider>(
                        //                       builder: (context, value, child) {
                        //                         return Row(
                        //                           children: [
                        //                             Transform.scale(
                        //                               scale: 0.9,
                        //                               child: Checkbox(
                        //                                 value:
                        //                                     value.isSameAsMobileTwo,
                        //                                 onChanged: (bool? value1) {
                        //                                   value
                        //                                       .toggleSameAsMobileTwo(
                        //                                           value1!);
                        //                                 },
                        //                                 shape:
                        //                                     RoundedRectangleBorder(
                        //                                   borderRadius:
                        //                                       BorderRadius.circular(
                        //                                           4.0), // Optional, for rounded edges
                        //                                 ),
                        //                                 activeColor:
                        //                                     blue3F9D, // Color when selected
                        //                                 checkColor: Colors
                        //                                     .white, // Color of the checkmark
                        //                                 side: BorderSide(
                        //                                     color:
                        //                                         grey9F9F), // Border color when unselected
                        //                               ),
                        //                             ),
                        //                             Text(
                        //                                 'WhatsApp number same as above',
                        //                                 style: GoogleFonts.poppins(
                        //                                     textStyle: TextStyle(
                        //                                   color: black0000,
                        //                                   fontWeight: wt500,
                        //                                   fontSize: font12,
                        //                                 ))),
                        //                           ],
                        //                         );
                        //                       },
                        //                     ),
                        //                     SizedBox(
                        //                       height: 14,
                        //                     ),
                        //                     Row(
                        //                       children: [
                        //                         Expanded(
                        //                           child: buildTextField(
                        //                               'Whatsapp Number',
                        //                               'Enter whatsapp number',
                        //                               staffValue
                        //                                   .staffWhatsappController),
                        //                         ),
                        //                         SizedBox(
                        //                           width: 16,
                        //                         ),
                        //                         Expanded(
                        //                           child: SizedBox(),
                        //                         ),
                        //                       ],
                        //                     ),
                        //                   ],
                        //                 ),
                        //               ),
                        //             ),
                        //             actions: <Widget>[
                        //               Row(
                        //                 children: [
                        //                   Expanded(
                        //                     child: SecondaryButton_Widget(
                        //                       text: 'Cancel',
                        //                       onPressed: () {
                        //                         back(context);
                        //                       },
                        //                     ),
                        //                   ),
                        //                   SizedBox(
                        //                     width: 16,
                        //                   ),
                        //                   Expanded(
                        //                     child: PrimaryButton_Widget(
                        //                       text: 'Submit',
                        //                       onPressed: () {
                        //                         if (staffValue.staffEmployeeIdController.text.isEmpty ||
                        //                             staffValue
                        //                                 .staffEmiratesIdController
                        //                                 .text
                        //                                 .isEmpty ||
                        //                             staffValue.staffNameController
                        //                                 .text.isEmpty ||
                        //                             staffValue
                        //                                 .staffPhoneNumberController
                        //                                 .text
                        //                                 .isEmpty ||
                        //                             staffValue
                        //                                 .staffWhatsappController
                        //                                 .text
                        //                                 .isEmpty ||
                        //                             staffValue.staffRoteController
                        //                                 .text.isEmpty) {
                        //                           ScaffoldMessenger.of(context)
                        //                               .showSnackBar(
                        //                             SnackBar(
                        //                               content: Text(
                        //                                   'Please fill all fields!'),
                        //                               backgroundColor: Colors.red,
                        //                             ),
                        //                           );
                        //                         } else {
                        //                           staffValue.addStaffDetails();
                        //                           staffValue.clearStaffField();
                        //                           ScaffoldMessenger.of(context)
                        //                               .showSnackBar(
                        //                             SnackBar(
                        //                               content: Text(
                        //                                   'Staff details added successfully!'),
                        //                               backgroundColor: Colors.grey,
                        //                             ),
                        //                           );
                        //                           // Navigate back
                        //                           // back(context);
                        //                         }
                        //                       },
                        //                     ),
                        //                   ),
                        //                 ],
                        //               )
                        //             ],
                        //           );
                        //         }
                        //       );
                        //     }
                        //     );
                      },
                      height: 50,
                    )
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                ),
                child: EmployeesTab(),
              ),
              SizedBox(height: 16),
              getContentForEmployee(context)
            ],
          ),
        ),
      );
    });
  }

  Widget getContentForEmployee(
    BuildContext context,
  ) {
    final provider = Provider.of<DashboardScreenControllerForAdmin>(context);
    switch (provider.selectedEmployee) {
      case 'All':
        return TabScreen();

      case 'Sales Executive':
        return TabScreen();

      case 'Salesman':
        return TabScreen();

      case 'Driver':
        return TabScreen();

      case 'Store Operator':
        return TabScreen();

      case 'CC Agent':
        return TabScreen();

      case 'Cashier':
        return TabScreen();

      case 'Head Cashier':
        return TabScreen();

      case 'Finance Manager':
        return TabScreen();

      case 'Service Technician':
        return TabScreen();

      case 'Sales Manager':
        return TabScreen();

      case 'CC Manager':
        return TabScreen();

      case 'Store Manager':
        return TabScreen();

      case 'Branch Manager':
        return TabScreen();

      default:
        return const SizedBox();
    }
  }
}

class NotificationCard extends StatelessWidget {
  const NotificationCard(
      {super.key,
      required this.description,
      required this.notificationTitle,
      required this.datetime});
  final String description;
  final String notificationTitle;
  final String datetime;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.1), // Shadow color
          spreadRadius: 2, // Spread radius
          blurRadius: 5, // Blur radius
          offset: Offset(0, 1), // Changes the position of the shadow
        ),
      ], color: Colors.white, borderRadius: BorderRadius.circular(8)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text_Widget(
            text: notificationTitle,
            fontSize: 14,
            fontweight: wt700,
          ),
          Text_Widget(
            text: description,
            fontSize: 14,
            fontweight: wt500,
          ),
          Text_Widget(
            text: datetime,
            fontSize: 12,
            fontweight: wt400,
          )
        ],
      ),
    );
  }
}

Widget buildTextField(
    String label, String hint, TextEditingController controller) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: const EdgeInsets.only(left: 8.0),
        child: Text(
          label,
          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
        ),
      ),
      SizedBox(
        height: 1,
      ),
      Container(
        margin: EdgeInsets.symmetric(horizontal: 4),
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
        ),
        child: TextField(
          controller: controller, // Added controller
          decoration: InputDecoration(
            contentPadding: EdgeInsets.only(left: 0),
            hintText: hint,
            border: OutlineInputBorder(borderSide: BorderSide.none),
          ),
          onChanged: (text) {
            print('Input: $text');
          },
        ),
      ),
    ],
  );
}
