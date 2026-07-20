import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/widgets/alertBox/confirmDeleteBox.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class AddCustomerTypeScreen extends StatelessWidget {
  AddCustomerTypeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Padding(
        padding: const EdgeInsets.only(left: 10.0),
        child: Consumer<AdminProvider>(builder: (context, custValue, child) {
          return Container(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(vertical: 20, horizontal: 8),
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        spreadRadius: 1,
                        blurRadius: 2,
                        offset:
                            const Offset(0, 4), // changes position of shadow
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text_Widget(
                        text: "Customer Type",
                        fontSize: 22,
                        fontweight: wt500,
                        color: black1111,
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      return Wrap(
                        spacing: 16, // Space between containers horizontally
                        runSpacing: 16, // Space between rows
                        children: custValue.customerTypeList.map((customer) {
                          bool isSelected =
                              custValue.selectedCustId == customer.custId;
                          return GestureDetector(
                            onTap: () {
                              custValue
                                  .toggleCustTypeSelection(customer.custId);
                            },
                            child: Container(
                              width: (customer.custName.length * 10)
                                  .clamp(250, constraints.maxWidth * 0.8)
                                  .toDouble(),
                              // Dynamically adjust width, ensuring a max limit
                              height: 60,
                              decoration: BoxDecoration(
                                color: blueF3FF,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              padding: EdgeInsets.symmetric(
                                  vertical: 12, horizontal: 10),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Flexible(
                                    child: Text(
                                      customer.custName,
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500,
                                        fontFamily:
                                            GoogleFonts.poppins().fontFamily,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                      softWrap: true,
                                    ),
                                  ),
                                  // if (isSelected)
                                  //   Row(
                                  //     children: [
                                  //       sizedBoxWT5,
                                  //       Opacity(
                                  //         opacity: isSelected ? 1 : 0,
                                  //         child: Container(
                                  //           height: 35,
                                  //           width: 35,
                                  //           decoration: BoxDecoration(
                                  //             shape: BoxShape.circle,
                                  //             border:
                                  //                 Border.all(color: black1111),
                                  //           ),
                                  //           child: IconButton(
                                  //             style: IconButton.styleFrom(
                                  //               backgroundColor: whiteFFFF,
                                  //             ),
                                  //             onPressed: () {
                                  //               custValue.editCustomerType(
                                  //                   customer);
                                  //             },
                                  //             icon: Image.asset(
                                  //                 "assets/web/icons/editbutton.png",
                                  //                 scale: 4),
                                  //           ),
                                  //         ),
                                  //       ),
                                  //       sizedBoxWT5,
                                  //       Opacity(
                                  //         opacity: isSelected ? 1 : 0,
                                  //         child: Container(
                                  //           height: 35,
                                  //           width: 35,
                                  //           decoration: BoxDecoration(
                                  //             shape: BoxShape.circle,
                                  //             border:
                                  //                 Border.all(color: black1111),
                                  //           ),
                                  //           child: IconButton(
                                  //             style: IconButton.styleFrom(
                                  //               backgroundColor: whiteFFFF,
                                  //             ),
                                  //             onPressed: () {
                                  //               showDeleteConfirmationDialog(
                                  //                   context,
                                  //                   customer.custId,
                                  //                   "deleteCustomer",'');
                                  //             },
                                  //             icon: Image.asset(
                                  //                 "assets/web/icons/deletebutton.png",
                                  //                 scale: 4),
                                  //           ),
                                  //         ),
                                  //       ),
                                  //     ],
                                  //   ),
                                ],
                              ),
                            ),
                          );
                        }).toList(),
                      );
                    },
                  ),
                ),
                // Row(
                //   children: [
                //     Container(
                //       padding: EdgeInsets.symmetric(horizontal: 16),
                //       width: 300,
                //       child: TextField(
                //         controller: custValue.customerNameController,
                //         decoration: InputDecoration(
                //           filled: true,
                //           fillColor: greyF4F5,
                //           border:
                //               OutlineInputBorder(borderSide: BorderSide.none),
                //           hintText: 'Enter New Customer Type',
                //         ),
                //       ),
                //     ),
                //     SizedBox(
                //       height: 50,
                //       child: Consumer<AdminProvider>(
                //         builder: (context345,adminPro,child) {
                //           if (adminPro.isLoadingCustomer) {
                //             return const Center(child: SizedBox(height:24,width:24,child: CircularProgressIndicator(
                //               color: blue3F9D,
                //             )));
                //           }
                //           return FloatingActionButton(
                //             backgroundColor: whiteFFFF,
                //             onPressed: adminPro.isLoadingCustomer?null: () {
                //               if (custValue.customerNameController.text.trim().isEmpty) {
                //                 ScaffoldMessenger.of(context).showSnackBar(
                //                   const SnackBar(
                //                     content: Text_Widget(text: "Customer type cannot be empty!",fontSize: 14,color: whiteFFFF,fontweight: FontWeight.w400,),
                //                     backgroundColor: Colors.red,
                //                   ),
                //                 );
                //                 return;
                //               }
                //               if (adminPro.editingCustomerId?.isNotEmpty ??
                //                   false) {
                //                 adminPro.addCustomerType(context, "EDIT",
                //                     adminPro.editingCustomerId ?? "");
                //               } else {
                //                 adminPro.addCustomerType(context, "NEW", "");
                //               }
                //
                //               adminPro.clearCustomerType();
                //               adminPro.editingCustomerId = "";
                //             },
                //             shape: CircleBorder(side: BorderSide(color: blue3F9D)),
                //             child: (adminPro.editingCustomerId != null &&
                //                 adminPro.editingCustomerId!.isNotEmpty)
                //                 ? Text_Widget(
                //                     text: "Save",
                //                     fontSize: 14,
                //                     fontweight: FontWeight.w500,
                //                     color: violet3F9D,
                //                   )
                //                 : Icon(
                //                     color: blue3F9D,
                //                     Icons.add,
                //                     size: 30,
                //                   ),
                //           );
                //         }
                //       ),
                //     )
                //   ],
                // ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
