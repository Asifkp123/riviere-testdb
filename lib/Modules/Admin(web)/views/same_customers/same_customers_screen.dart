import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Constants/report_section_widgets.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/views/customersScreen/addCustomerScreen.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../Customer Care (Web)/Controllers/CustomerCareWebMainProvider.dart';
import '../../../SalesManager/modelsScreen/percentage_Model.dart';
import '../../models/adminModels.dart';
import '../customersScreen/customerScreen.dart';
import '../reportsScreen/serviceAgreementReportScreen.dart';
class SameCustomersScreen extends StatelessWidget {
  final String adminName;
  final String adminPhone;

  const SameCustomersScreen(
      {super.key, required this.adminName, required this.adminPhone});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: whiteFFFF,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 1,
            blurRadius: 2,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Consumer<AdminProvider>(
        builder: (context46, adminPro, child) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              buildCustomerHeader(context, adminPro),
              const SizedBox(height: 16),
              // buildCustomerFiltersRow(context),
              // const SizedBox(height: 16),
              buildStatusTabs(adminPro),
              const SizedBox(height: 16),
              buildTableHeader(),
              const SizedBox(height: 16),
              Expanded(
                child: buildCustomersList(context, adminPro),
              ),
              const SizedBox(height: 16),
              Align(
                // alignment: Alignment.bottomCenter,
                alignment: Alignment.bottomCenter,
                child: Consumer<AdminProvider>(builder: (context, va, child) {
                  return Padding(
                      padding: const EdgeInsets.all(16),
                      child: va.isLoadingCustomers
                          ? const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          color: blue0DED,
                          // constraints: BoxConstraints(minHeight: 24,minWidth: 24),
                        ),
                      )
                          : PaginationCustomerDetailsWidget());
                }),
              ),
            ],
          );
        },
      ),
    );
  }


  Widget buildCustomerHeader(BuildContext context, AdminProvider adminPro) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: whiteFFFF,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 2,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Text_Widget(
            text: "Same Customer",
            fontweight: FontWeight.w500,
            fontSize: 22,
          ),
          const Spacer(),
          // CustomSearchField(
          //     controller: adminPro.searchCustomerController,
          //     hintText: 'Search here'),
          // const SizedBox(width: 15),
          // SearchButton(onTap: () {
          //   adminPro.fetchInitialCustomersDetailsReport(
          //     queryText: adminPro.searchCustomerController.text,
          //     regionQuery:
          //     adminPro.selectedCity != "All" ? adminPro.selectedCity : null,
          //     routeNumber: adminPro.selectedRouteNoForReport != "Route"
          //         ? adminPro.selectedRouteNoForReport
          //         : null,
          //     customerTypeQuery:
          //     adminPro.selectedCustomerTypeForReport != "Customer Type"
          //         ? adminPro.selectedCustomerTypeForReport
          //         : null,
          //   );
          // }),
          // const SizedBox(width: 15),
          // Consumer2<CustomerCareWebMainProvider,AdminProvider>(
          //   builder: (context46,adminPro,v,child) {
          //     return PrimaryButton_Widget(
          //       height: 50,
          //       width: 250,
          //       text: 'Add Existing Customer',
          //       fontweight: FontWeight.w500,
          //       fontSize: 16.5,
          //       onPressed: () {
          //         print("d");
          //         v.showAddCustomerScreen();
          //
          //         // adminPro.setSelectedIndex(1);
          //         // callNext(
          //         //   const AddNewCustomerScreenAdmin(
          //         //     // adminName: adminName,
          //         //     // adminPhone: adminPhone,
          //         //   ),
          //         //   context,
          //         // );
          //       }
          //     );
          //   }
          // ),
        ],
      ),
    );
  }




  Widget buildCustomersList(BuildContext context, AdminProvider dbProvider) {
    if (dbProvider.isLoadingEnquiries) {
      return const Center(
        child: SizedBox(
          height: 30,
          width: 30,
          child: CircularProgressIndicator(
            color: blue3F9D,
          ),
        ),
      );
    }

    if (dbProvider.filterEnquiryList.isEmpty) {
      return SizedBox(
        width: double.infinity,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Text(
              'No Data Found!',
              style: GoogleFonts.poppins(
                color: black1111,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),
        ),
      );
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const ScrollPhysics(),
      separatorBuilder: (context, index) => const SizedBox(height: 16),
      itemCount: dbProvider.filterEnquiryList.length,
      itemBuilder: (context, index) {
        final customer = dbProvider.filterEnquiryList[index];
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: whiteEBEB),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Image.asset(
                            'assets/icons/personWithCircle.png',
                            width: 25,
                          ),
                          const SizedBox(width: 10),
                          Text(
                            customer.customerName,
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: black0000,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Image.asset(
                                'assets/icons/buildingblackicon.png',
                                width: 25,
                              ),
                              const SizedBox(width: 10),
                              Text(
                                customer.buildingName,
                                style: GoogleFonts.poppins(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: black1111,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Image.asset(
                                'assets/icons/mage_building-b.png',
                                width: 25,
                              ),
                              const SizedBox(width: 3),
                              Text(
                                customer.buildingNumber,
                                style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  color: black1111,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Text(
                            "${customer.customerPhone} | ${customer.location} | ${customer.customerPrice} AED",
                            style: GoogleFonts.poppins(fontSize: 16),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Column(
                  children: [

                    const SizedBox(height: 10),
                    Container(
                      decoration: BoxDecoration(
                        color: blueF3FF,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      padding: const EdgeInsets.symmetric(
                          vertical: 5, horizontal: 10),
                      child: Row(
                        children: [
                          Icon(
                            size: 14,
                            Icons.person_outline,
                            color: blue3F9D,
                          ),
                          Text(
                            customer.customerCategory,
                            style: GoogleFonts.poppins(
                              fontSize: 11,
                              color: blue3F9D,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 25),
                    Row(
                      children: [
                        Image.asset(
                          'assets/mapButton.png',
                          scale: 2.5,
                        ),
                        const SizedBox(width: 8),
                        Image.asset(
                          'assets/whatsAppButton.png',
                          scale: 2.5,
                        ),
                        const SizedBox(width: 8),
                        Image.asset(
                          'assets/callButton.png',
                          scale: 2.5,
                        ),
                      ],
                    ),
                    SizedBox(height: 16,),
          Consumer<AdminProvider>(
            builder: (ctx,v,child) {
              return v.selectedSameCustomerStatus == 'REQUESTED'?Row(
                children: [
                  _actionButton(
                    "Reject",
                    const Color(0xffFF3B30),
                    onPressed: () {
                      showConfirmationDialog(
                        context: context,
                        title: "Reject Request",
                        message: "Are you sure you want to reject this request?",
                        confirmText: "Reject",
                        confirmColor: const Color(0xffFF3B30),
                        onConfirm: () async {
                          await v.updateSameCustomerStatus( context: context,
                          sameCustomerDocId: customer.enquiryId,
                          enquiryId:  customer.enquiryId,
                          isApproved: false,
                          actionByName: adminName,
                          );
                        },
                      );
                    },
                  ),
                  const SizedBox(width: 16),
                  _actionButton(
                    "Approve",
                    const Color(0xff34C759),
                    onPressed: () {
                      showConfirmationDialog(
                        context: context,
                        title: "Approve Request",
                        message: "Are you sure you want to approve this request?",
                        confirmText: "Approve",
                        confirmColor: const Color(0xff34C759),
                        onConfirm: () async {
                          await v.updateSameCustomerStatus(
                          sameCustomerDocId: customer.enquiryId,
                          enquiryId:  customer.enquiryId,
                          isApproved: true,
                          actionByName: adminName, context: context,
                          );
                        },
                      );
                    },
                  ),
                ],
              ):SizedBox();
            }
          )

          ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
Future<void> showConfirmationDialog({
  required BuildContext context,
  required String title,
  required String message,
  required String confirmText,
  required Color confirmColor,
  required VoidCallback onConfirm,
}) async {
  return showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: confirmColor,
            ),
            onPressed: () {
              Navigator.pop(context);
              onConfirm();
            },
            child: Text(confirmText),
          ),
        ],
      );
    },
  );
}

Widget buildStatusTabs(AdminProvider p) {
  return Row(
    children: [
      _statusChip(
        "Pending",
        p.pendingCount,
        p.selectedSameCustomerStatus == 'REQUESTED',
            () => p.selectSameCustomerStatus('REQUESTED'),
      ),
      _statusChip(
        "Approved",
        p.approvedCount,
        p.selectedSameCustomerStatus == 'APPROVED',
            () => p.selectSameCustomerStatus('APPROVED'),
      ),
      _statusChip(
        "Rejected",
        p.rejectedCount,
        p.selectedSameCustomerStatus == 'REJECTED',
            () => p.selectSameCustomerStatus('REJECTED'),
      ),
    ],
  );
}


Widget _statusChip(
    String label,
    int count,
    bool selected,
    VoidCallback onTap,
    ) {
  return InkWell(
    borderRadius: BorderRadius.circular(20),
    onTap: onTap,
    child: Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: selected ? blue3F9D : grey9B9B,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        "$label ",
        style: GoogleFonts.poppins(
          fontSize: 13,
          color: selected ? clFFFFFF : black1111,
        ),
      ),
    ),
  );
}




Widget _actionButton(String text, Color color,{required void Function()? onPressed}) {
  return OutlinedButton(
    style: OutlinedButton.styleFrom(
      foregroundColor: color,
      side: BorderSide(color: color),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
    ),
    onPressed: onPressed,
    child: Text(text),
  );
}
