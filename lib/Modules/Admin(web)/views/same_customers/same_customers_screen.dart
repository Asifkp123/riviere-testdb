import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Constants/report_section_widgets.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/views/customersScreen/addCustomerScreen.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../Customer Care (Web)/Controllers/CustomerCareWebMainProvider.dart';
import '../../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../../SalesManager/modelsScreen/percentage_Model.dart';
import '../../../Salesman/controllers/customerDetailScreenController.dart';
import '../../controllers/admin_web_controller.dart';
import '../../models/adminModels.dart';
import '../../widgets/custom_dropdown_widget.dart';
import '../customersScreen/customerScreen.dart';
import '../customersScreen/view_exisiting_customer_details.dart';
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
              buildCustomerFiltersRow(context),
              const SizedBox(height: 16),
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
  Widget buildCustomerFiltersRow(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Consumer2<AdminProvider,AdminWebProvider>(
      builder: (context, dbProvider,adminController, child) {
        // Prepend "All" as a RegionModel instance
        List<RegionModel> regions = [
          RegionModel('all', 'All', dbProvider.selectedCity == 'All'),
          ...dbProvider.regionModelList.map((r) => RegionModel(r.regionId,
              r.regionName, dbProvider.selectedCity == r.regionName)),
        ];

        return Container(
          alignment: Alignment.centerLeft,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
          decoration: BoxDecoration(
            color: whiteFFFF,
            boxShadow: [
              BoxShadow(
                color: cl000000.withValues(alpha: 0.10),
                spreadRadius: 0,
                blurRadius: 15,
                offset: const Offset(1, 4),
              ),
            ],
          ),
          child: Wrap(
            spacing: 14,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              ...regions.map((region) {
                final isSelected = dbProvider.selectedCity == region.regionName;
                return ChoiceChip(
                  showCheckmark: false,
                  padding: const EdgeInsets.all(11),
                  label: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        region.regionName,
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: isSelected
                              ? clFFFFFF
                              : (region.regionName == "All"
                              ? black1111
                              : grey5454),
                        ),
                      ),
                      if (isSelected) const SizedBox(width: 5),
                      // if (isSelected)
                      //   Container(
                      //     decoration: BoxDecoration(
                      //       color: clFFFFFF.withValues(alpha: 0.15),
                      //       borderRadius: BorderRadius.circular(18),
                      //     ),
                      //     padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 1),
                      //     child: Text(
                      //       dbProvider.customersCount.toString() ?? '0',
                      //       style: GoogleFonts.poppins(
                      //         fontSize: 14,
                      //         fontWeight: FontWeight.w400,
                      //         color: clFFFFFF,
                      //       ),
                      //     ),
                      //   ),
                    ],
                  ),
                  selected: isSelected,
                  onSelected: (_) async {
                    dbProvider.setSelectedCity(region.regionName);

                  },
                  selectedColor: const Color(0xff2C3F9D),
                  backgroundColor: clFFFFFF,
                  elevation: 4,
                  shadowColor: const Color(0xff0C0C0D).withValues(alpha: 0.15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                    side: BorderSide(
                      width: 1,
                      color: isSelected ? const Color(0xff2C3F9D) : grey9B9B,
                    ),
                  ),
                );
              }).toList(),
              CustomDropdownButton(
                height: 45,
                width: 185,
                key: ValueKey(dbProvider.selectedCity),
                onChanged: (v) =>
                    dbProvider.setSelectedRouteForCustomerReport(v ?? 'Route'),
                hintText: "Route",
                options: dbProvider.getRoutesByRegion(
                  context,
                  dbProvider.selectedCity,
                ),
                onSelected: (String? selection) async {
                  if (selection != null) {
                    dbProvider.setSelectedRouteForCustomerReport(selection);
                    await dbProvider.fetchInitialSameCustomers(

                    );
                  }
                },
              ),
              // Enquiry By Dropdown
              SizedBox(
                width: 210,
                height: 50,
                child: CustomDropdownWidget(
                  title: '',
                  showTitle: false,
                  borderColor: grey9B9B,
                  borderRadius: 30,
                  width: 250,
                  label: 'Enquiry By',
                  textColor: grey5454,
                  fontSize: 16,
                  fontWeight: wt400,
                  selectedValue:
                  adminController.selectedEnquiryBy,
                  onChanged: (val) async {
                    adminController
                        .setSelectedEnquiryBy(val);
                    await adminController
                        .fetchExecutivesByRegion(
                        adminController.selectedCityRegion, val!);
                  },
                  items: const [
                    'Sales Executive',
                    'Customer Care',
                    'Salesman',
                  ],
                  showShadow: true,
                ),
              ),
              const SizedBox(width: 10),
              SizedBox(
                width: 210,
                height: 50,
                child: CustomDropdownWidget(
                  title: '',
                  showTitle: false,
                  borderColor: grey9B9B,
                  borderRadius: 30, width: 250,
                  label: 'Search Staff Name',
                  textColor: grey5454, fontSize: 16,
                  fontWeight: wt400,
                  selectedValue: adminController.selectedExecutive,
                  onChanged: (val) => adminController.setSelectedExecutive(val),
                  items: adminController .executiveList.isEmpty ? ['No staff found'] : adminController.executiveList, showShadow: true, ),

              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  GestureDetector(
                    onTap: () {
                      adminController.selectFromDate(context);
                    },
                    child: Container(
                      width: width / 6.90,
                      padding: EdgeInsets.only(
                          top: width / 128,
                          bottom: width / 128,
                          left: width / 80,
                          right: width / 80),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(
                            color: grey9B9B, width: 1),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x1A000000),
                            offset: Offset(0, 4),
                            blurRadius: 10,
                            spreadRadius: -2,
                          ),
                          BoxShadow(
                            color: Color(0x33000000),
                            offset: Offset(0, 4),
                            blurRadius: 10,
                            spreadRadius: -2,
                          ),
                        ],
                        color: Colors.white,
                      ),
                      child: Center(
                        child: Row(
                          mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                          // mainAxisSize: MainAxisSize.min,
                          children: [
                            Text_Widget(
                              text: adminController
                                  .fromEnquiryDate !=
                                  null
                                  ? DateFormat('dd/MM/yyyy')
                                  .format(adminController
                                  .fromEnquiryDate!)
                                  : 'From Date',
                              fontSize: width / 91.83,
                              fontweight: wt400,
                              color: grey5454,
                            ),
                            sizedBoxWT10,
                            Icon(
                              Icons.calendar_month,
                              size: width / 53.33,
                              color: black1111,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  sizedBoxWT10,
                  GestureDetector(
                    onTap: () {
                      adminController.selectToDate(context);
                    },
                    child: Container(
                      width: width / 6.90,
                      padding: EdgeInsets.only(
                          top: width / 128,
                          bottom: width / 128,
                          left: width / 80,
                          right: width / 80),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(
                            color: grey9B9B, width: 1),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x1A000000),
                            offset: Offset(0, 4),
                            blurRadius: 10,
                            spreadRadius: -2,
                          ),
                          BoxShadow(
                            color: Color(0x33000000),
                            offset: Offset(0, 4),
                            blurRadius: 10,
                            spreadRadius: -2,
                          ),
                        ],
                        color: Colors.white,
                      ),
                      child: Center(
                        child: Row(
                          mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                          // mainAxisSize: MainAxisSize.min,
                          children: [
                            Text_Widget(
                              text: adminController
                                  .toEnquiryDate !=
                                  null
                                  ? DateFormat('dd/MM/yyyy')
                                  .format(adminController
                                  .toEnquiryDate!)
                                  : 'To Date',
                              fontSize: width / 91.83,
                              fontweight: wt400,
                              color: grey5454,
                            ),
                            sizedBoxWT10,
                            Icon(
                              Icons.calendar_month,
                              size: width / 53.33,
                              color: black1111,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              RefreshButton(onTap: dbProvider.refreshCustomerReport),
            ],
          ),
        );
      },
    );
  }

  Widget buildCustomerHeader(BuildContext context, AdminProvider adminPro) {
    return Consumer<AdminWebProvider>(
      builder: (ctx,adminController,child) {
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
              CustomSearchField(
                  controller: adminPro.searchCustomerController,
                  hintText: 'Search here'),
              const SizedBox(width: 15),
              SearchButton(onTap: () {
                adminPro.fetchInitialSameCustomers(
                  enquiryByQuery: adminController.selectedEnquiryBy,
                  executiveQuery:adminController.selectedExecutive,
                  toDate:adminController
                      .toEnquiryDate,statusQuery: adminPro.selectedSameCustomerStatus,
                  queryText: adminPro.searchSameCustomerController.text,
                  regionQuery:
                  adminPro.selectedCity,
                  fromDate:adminController
                      .fromEnquiryDate,
                  routeQuery: adminPro.selectedRouteNoForReport != "Route"
                      ? adminPro.selectedRouteNoForReport
                      : null,

                );
              }),
              const SizedBox(width: 15),
              Consumer2<CustomerCareWebMainProvider,AdminProvider>(
                builder: (context46,adminPro,v,child) {
                  return PrimaryButton_Widget(
                    height: 50,
                    width: 250,
                    text: 'Add Existing Customer',
                    fontweight: FontWeight.w500,
                    fontSize: 16.5,
                    onPressed: () {
                      print("d");
                      v.showAddCustomerScreen();

                      // adminPro.setSelectedIndex(1);
                      // callNext(
                      //   const AddNewCustomerScreenAdmin(
                      //     // adminName: adminName,
                      //     // adminPhone: adminPhone,
                      //   ),
                      //   context,
                      // );
                    }
                  );
                }
              ),
            ],
          ),
        );
      }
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
                      Consumer3<SalesExecutiveProvider, MainProvider, AdminProvider>(
                        builder: (context15, salesExPro, mainPro, ad, child) {

                          return _actionButton(
                            "View Existing Customer",
                            const Color(0xffFF3B30),
                            onPressed: () async {
                              mainPro.toggleDismiss();
                              salesExPro.clearPickUpControllers();
                              salesExPro.toggleFOCEdit(false);

                              final phones = ad.getCustomerPhonesFromModel(customer!);

                              final customerDetails =
                              await ad.getCustomerDetailsByRoomAndPhone(

                                room: customer.roomNumber,
                                location: customer.location,
                                route: customer.routeNumber,
                                building: customer.buildingName,
                                floor: customer.floor,
                                phones: phones,
                              );

                              if (customerDetails != null) {
                                final customDetailPro =
                                Provider.of<CustomerDetailsProvider>(context, listen: false);

                                // await customDetailPro.weeklyAverageConsumption(
                                //   customerDetails.customerId,
                                // );

                                callNext(
                                  ViewExisitingCustomerDetails(
                                    data: customerDetails,
                                    addedById: customerDetails.addedById ?? '',
                                    addedByName: customerDetails.addedByName ?? '',
                                    addedByPhone: customerDetails.addedByPhone ?? '',
                                    fromWhere: '', // 🔥 FIXED
                                  ),
                                  context,
                                );
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('No existing customer found'),
                                  ),
                                );
                              }
                            },
                          );
                        },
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
