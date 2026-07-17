import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Constants/report_section_widgets.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/views/customersScreen/addCustomerScreen.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../Branch Manager (web)/screens/sales/BM_customer_details_view.dart';
import '../../../Customer App/Customer Controller/CustomerApp Controller.dart';
import '../../../Customer Care (Web)/Controllers/CustomerCareWebMainProvider.dart';
import '../../../Customer Care Manager(web)/views/widgets/customDropDouwnButton.dart';
import '../../controllers/dashboardScreenControllerForAdmin.dart';
import '../../models/adminModels.dart';
import '../../widgets/custom_dropdown_widget.dart';
import '../reportsScreen/serviceAgreementReportScreen.dart';
import 'adminCustomerDetailsPage.dart';
import 'customer_edit_detail_screen.dart';

class CustomerScreen extends StatelessWidget {
  final String adminName;
  final String adminPhone;

  const CustomerScreen(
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

  Widget _buildDetailChip( String label, String value,{IconData? icon,}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        icon!=null?Icon(icon, size: 16, color: grey5454):SizedBox(),
        const SizedBox(width: 4),
        Text(
          '$label: ',
          style: GoogleFonts.poppins(fontSize: 14, color: grey5454),
        ),
        Text(
          value.isNotEmpty ? value : '—',
          style: GoogleFonts.poppins(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: black1111,
          ),
        ),
      ],
    );
  }

  Widget buildCustomersList(BuildContext context, AdminProvider dbProvider) {
    if (dbProvider.isLoadingCustomers) {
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

    if (dbProvider.filterCustomersReportList.isEmpty) {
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

    return ListView.builder(
      addAutomaticKeepAlives: false,
      addRepaintBoundaries: false,
      itemCount: dbProvider.filterCustomersReportList.length,
      itemBuilder: (context, index) {
        final customer = dbProvider.filterCustomersReportList[index];
        final customerType=customer.petBottleCustomer=="YES"?'| Pet Bottle Customer':customer.oneTimeCustomer=="YES"?'| One Time Customer':'';
        const dayMap = {
          'Monday': 'MON',
          'Tuesday': 'TUE',
          'Wednesday': 'WED',
          'Thursday': 'THU',
          'Friday': 'FRI',
          'Saturday': 'SAT',
          'Sunday': 'SUN',
        };

        final serviceDay = customer.serviceDay == []
            ? ''
            : '| ${customer.serviceDay is List
            ? (customer.serviceDay)
            .map((e) => dayMap[e] ?? e)
            .join(', ')
            : (dayMap[customer.serviceDay] ?? customer.serviceDay)}';
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Consumer2<DashboardScreenProviderForAdmin,CustomerProvider>(
                builder: (context,dashPro,customerPro,child) {
                  return InkWell(
                    onTap: () async {
                      showDialog(
                        context: context,
                        barrierDismissible: false,
                        builder: (context) => const Center(
                          child: CircularProgressIndicator(),
                        ),
                      );
                      final latestCustomer = await dbProvider.getLatestCustomerDetails(customer.customerId, customer);
                      if (context.mounted) {
                        Navigator.pop(context);
                        customerPro.calculateNextDay(days: latestCustomer.serviceDay.join(','));
                        dashPro.showCustomerDetailsScreen(latestCustomer);
                      }
                    },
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
                                  'assets/web/icons/personWithCircle.png',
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
                                      'assets/web/icons/mage_building-b.png',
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
                                  "${customer.customerPhone} | ${customer.location} | ${customer.customerPrice.toStringAsFixed(2)} AED $customerType $serviceDay",
                                  style: GoogleFonts.poppins(fontSize: 16),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Wrap(
                              spacing: 20,
                              runSpacing: 8,
                              children: [
                                _buildDetailChip(icon:
                                Icons.layers_outlined, 'Floor', customer.floor),
                                _buildDetailChip(icon: Icons.meeting_room_outlined, 'Room',
                                    customer.roomNumber),
                                _buildDetailChip(icon: Icons.location_on_outlined, 'Region',
                                    customer.region),
                                _buildDetailChip(icon:
                                Icons.route_outlined, 'Route', customer.route),
                                _buildDetailChip(icon: Icons.person_add_alt_outlined,
                                    'Enquired By', customer.addedBy),
                                customer.foc.isEmpty?SizedBox(): _buildDetailChip(
                                    'Foc', customer.foc),
                                customer.mFoc.isEmpty?SizedBox():_buildDetailChip(
                                    'Marketing Foc', customer.mFoc),
                                _buildDetailChip(icon:
                                    Icons.calendar_today_outlined,
                                    'Request Date',
                                    '${customer.enquiryDate.day.toString().padLeft(2, '0')}/'
                                        '${customer.enquiryDate.month.toString().padLeft(2, '0')}/'
                                        '${customer.enquiryDate.year}'),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Column(
                        children: [
                          Consumer<AdminProvider>(builder: (context, value10, child) {
                            return InkWell(
                                onTap: () async {
                                  showDialog(
                                    context: context,
                                    barrierDismissible: false,
                                    builder: (context) => const Center(
                                      child: CircularProgressIndicator(),
                                    ),
                                  );
                                  final latestCustomer = await value10.getLatestCustomerDetails(customer.customerId, customer);
                                  if (context.mounted) {
                                    await value10.initCustomerEdit(latestCustomer);
                                    if (context.mounted) {
                                      Navigator.pop(context);
                                      callNext(
                                          CustomerEditDetailScreen(
                                            customer: latestCustomer,
                                          ),
                                          context);
                                    }
                                  }
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: blue8ED0,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Image.asset('assets/web/icons/editbutton.png',
                                          width: 16, height: 16, color: clFFFFFF),
                                      // Icon(Icons.edit, size: 14, color: textColor),
                                      const SizedBox(width: 4),
                                      Text(
                                        'Edit',
                                        style: GoogleFonts.poppins(
                                          color: clFFFFFF,
                                          fontSize: 13,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ));
                          }),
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
                          // Row(
                          //   children: [
                          //     Image.asset(
                          //       'assets/mapButton.png',
                          //       scale: 2.5,
                          //     ),
                          //     const SizedBox(width: 8),
                          //     Image.asset(
                          //       'assets/whatsAppButton.png',
                          //       scale: 2.5,
                          //     ),
                          //     const SizedBox(width: 8),
                          //     Image.asset(
                          //       'assets/callButton.png',
                          //       scale: 2.5,
                          //     ),
                          //   ],
                          // ),
                        ],
                      ),
                    ],
                                ),
                              ),
                  );
                }
              ),
            ),
            if (index < dbProvider.filterCustomersReportList.length - 1)
              const SizedBox(height: 16),
          ],
        );
      },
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
            text: "Customers",
            fontweight: FontWeight.w500,
            fontSize: 22,
          ),
          const Spacer(),
          CustomSearchField(
              controller: adminPro.searchCustomerController,
              hintText: 'Search here'),
          const SizedBox(width: 15),
          SearchButton(onTap: () {
            // adminPro.fetchInitialCustomersDetailsReport(
            //   status: adminPro.selectedCustomerStatus!=''?adminPro.selectedCustomerStatus:null,
            //
            //   fromPetBottle: adminPro.isPetBottleFilterClicked?"Yes":null,
            //
            //   foc: adminPro.selectedFocForReport,
            //   mFoc: adminPro.selectedMFocForReport,
            //   queryText: adminPro.searchCustomerController.text,
            //   regionQuery:
            //       adminPro.selectedCity != "All" ? adminPro.selectedCity : null,
            //   routeNumber: adminPro.selectedRouteNoForReport != "Route"
            //       ? adminPro.selectedRouteNoForReport
            //       : null,
            //   customerTypeQuery:
            //       adminPro.selectedCustomerTypeForReport != "Customer Type"
            //           ? adminPro.selectedCustomerTypeForReport
            //           : null,
            //   customerLocation: adminPro.selectedCustomerLocation,
            //   customerBuildingName: adminPro.selectedBuilding,
            //   customerBuildingNumber: adminPro.selectedBuildingNumber,
            // );
            //  adminPro.fetchCustomersDetailsAtPage(
            //   0,
            //   fromPetBottle:adminPro.isPetBottleFilterClicked?"Yes":null,
            //   status: adminPro.selectedCustomerStatus!=''?adminPro.selectedCustomerStatus:null,
            //   queryText: adminPro.searchCustomerController.text,
            //   foc: adminPro.selectedFocForReport,
            //   mFoc: adminPro.selectedMFocForReport,
            //   routeNumber: adminPro.selectedRouteNoForReport,
            //   regionQuery: adminPro.selectedCity,
            //   customerTypeQuery: adminPro.selectedCustomerTypeForReport,
            //   customerLocation: adminPro.selectedCustomerLocation,
            //   customerBuildingName: adminPro.selectedBuilding,
            //   customerBuildingNumber: adminPro.selectedBuildingNumber,
            //    serviceDay: adminPro.selectedServiceDayForReport
            // );
          }),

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
}

Widget buildCustomerFiltersRow(BuildContext context) {
  return Consumer<AdminProvider>(
    builder: (context, dbProvider, child) {
      // Prepend "All" as a RegionModel instance
      List<RegionModel> regions = [
        // RegionModel('all', 'All', dbProvider.selectedCity == 'All'),
        ...dbProvider.regionModelList.map((r) => RegionModel(
            r.regionId, r.regionName, dbProvider.selectedCity == r.regionName)),
      ];

      return Container(
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        decoration: BoxDecoration(
          color: whiteFFFF,
          boxShadow: [
            BoxShadow(
              color: cl000000.withOpacity(0.10),
              spreadRadius: 0,
              blurRadius: 15,
              offset: const Offset(1, 4),
            ),
          ],
        ),
        child: Wrap(
          spacing: 14,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.start,
          children: [
            // ...regions.map((region) {
            //   final isSelected = dbProvider.selectedCity == region.regionName;
            //   return ChoiceChip(
            //     showCheckmark: false,
            //     padding: const EdgeInsets.all(11),
            //     label: Row(
            //       mainAxisSize: MainAxisSize.min,
            //       children: [
            //         Text(
            //           region.regionName,
            //           style: GoogleFonts.poppins(
            //             fontSize: 14,
            //             color: isSelected
            //                 ? clFFFFFF
            //                 : (region.regionName == "All"
            //                     ? black1111
            //                     : grey5454),
            //           ),
            //         ),
            //         if (isSelected) const SizedBox(width: 5),
            //         // if (isSelected)
            //         //   Container(
            //         //     decoration: BoxDecoration(
            //         //       color: clFFFFFF.withOpacity(0.15),
            //         //       borderRadius: BorderRadius.circular(18),
            //         //     ),
            //         //     padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 1),
            //         //     child: Text(
            //         //       dbProvider.customersCount.toString() ?? '0',
            //         //       style: GoogleFonts.poppins(
            //         //         fontSize: 14,
            //         //         fontWeight: FontWeight.w400,
            //         //         color: clFFFFFF,
            //         //       ),
            //         //     ),
            //         //   ),
            //       ],
            //     ),
            //     selected: isSelected,
            //     onSelected: (_) async {
            //       dbProvider.setSelectedCity(region.regionName);
            //       await dbProvider.fetchInitialCustomersDetailsReport(
            //
            //         status: dbProvider.selectedCustomerStatus!=''?dbProvider.selectedCustomerStatus:null,
            //
            //         fromPetBottle: dbProvider.isPetBottleFilterClicked?"Yes":null,
            //
            //         foc: dbProvider.selectedFocForReport!="FOC"?dbProvider.selectedFocForReport:null,
            //         mFoc: dbProvider.selectedMFocForReport!="MFOC"?dbProvider.selectedMFocForReport:null,
            //         regionQuery:
            //             region.regionName == "All" ? null : region.regionName,
            //         routeNumber: dbProvider.selectedRouteNoForReport != "Route"
            //             ? dbProvider.selectedRouteNoForReport
            //             : null,
            //         queryText: dbProvider.searchCustomerController.text,
            //         customerTypeQuery:
            //             dbProvider.selectedCustomerTypeForReport !=
            //                     "Customer Type"
            //                 ? dbProvider.selectedCustomerTypeForReport
            //                 : null,
            //       );
            //     },
            //     selectedColor: const Color(0xff2C3F9D),
            //     backgroundColor: clFFFFFF,
            //     elevation: 4,
            //     shadowColor: const Color(0xff0C0C0D).withOpacity(0.15),
            //     shape: RoundedRectangleBorder(
            //       borderRadius: BorderRadius.circular(30),
            //       side: BorderSide(
            //         width: 1,
            //         color: isSelected ? const Color(0xff2C3F9D) : grey9B9B,
            //       ),
            //     ),
            //   );
            // }).toList(),
            SizedBox(
              width: 250,
              height: 45,
              child: CustomDropdownWidget(
                title: '',
                height: 45,
                showTitle: false,
                borderColor: grey9B9B,
                borderRadius: 30,
                width: 250,
                label: 'Select Region',
                textColor: grey5454,
                fontSize: 12,
                fontWeight: wt400,
                selectedValue:
                dbProvider.selectedCity,
                onChanged: (val) async {
                        dbProvider.setSelectedCity(val!);
                        // await dbProvider.fetchInitialCustomersDetailsReport(
                        //
                        //   status: dbProvider.selectedCustomerStatus!=''?dbProvider.selectedCustomerStatus:null,
                        //
                        //   fromPetBottle: dbProvider.isPetBottleFilterClicked?"Yes":null,
                        //
                        //   foc: dbProvider.selectedFocForReport,
                        //   mFoc:dbProvider.selectedMFocForReport,
                        //   regionQuery:
                        //       val == "All" ? null : val,
                        //   routeNumber: dbProvider.selectedRouteNoForReport != "Route"
                        //       ? dbProvider.selectedRouteNoForReport
                        //       : null,
                        //   queryText: dbProvider.searchCustomerController.text,
                        //   customerTypeQuery:
                        //       dbProvider.selectedCustomerTypeForReport !=
                        //               "Customer Type"
                        //           ? dbProvider.selectedCustomerTypeForReport
                        //           : null,
                        // );

                        // await dbProvider.fetchCustomersDetailsAtPage(
                        //  0,
                        //   fromPetBottle:dbProvider.isPetBottleFilterClicked?"Yes":null,
                        //   status: dbProvider.selectedCustomerStatus!=''?dbProvider.selectedCustomerStatus:null,
                        //   queryText: dbProvider.searchCustomerController.text,
                        //   foc: dbProvider.selectedFocForReport,
                        //   mFoc: dbProvider.selectedMFocForReport,
                        //   routeNumber: dbProvider.selectedRouteNoForReport,
                        //   regionQuery: dbProvider.selectedCity,
                        //   customerTypeQuery: dbProvider.selectedCustomerTypeForReport,
                        //   customerLocation: dbProvider.selectedCustomerLocation,
                        //   customerBuildingName: dbProvider.selectedBuilding,
                        //   customerBuildingNumber: dbProvider.selectedBuildingNumber,
                        //     serviceDay: dbProvider.selectedServiceDayForReport
                        // );
                },
                items:regions
                    .map((e) => e.regionName ?? '')
                    .toList(),
                showShadow: true,
              ),
            ),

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
                  await Future.wait([
                    dbProvider.getBuildingDetailsRoutes(selection),
                    dbProvider.loadLocationsForRoute(selection),
                  ]);
                  // await dbProvider.fetchInitialCustomersDetailsReport(
                  //   status: dbProvider.selectedCustomerStatus!=''?dbProvider.selectedCustomerStatus:null,
                  //
                  //   fromPetBottle: dbProvider.isPetBottleFilterClicked?"Yes":null,
                  //
                  //   foc: dbProvider.selectedFocForReport,
                  //   mFoc: dbProvider.selectedMFocForReport,
                  //   queryText: dbProvider.searchCustomerController.text,
                  //   regionQuery: dbProvider.selectedCity != "All"
                  //       ? dbProvider.selectedCity
                  //       : null,
                  //   routeNumber: selection != "Route" ? selection : null,
                  //   customerTypeQuery:
                  //       dbProvider.selectedCustomerTypeForReport !=
                  //               "Customer Type"
                  //           ? dbProvider.selectedCustomerTypeForReport
                  //           : null,
                  // );
                  // await dbProvider.fetchCustomersDetailsAtPage(
                  //   0,
                  //   fromPetBottle:dbProvider.isPetBottleFilterClicked?"Yes":null,
                  //   status: dbProvider.selectedCustomerStatus!=''?dbProvider.selectedCustomerStatus:null,
                  //   queryText: dbProvider.searchCustomerController.text,
                  //   foc: dbProvider.selectedFocForReport,
                  //   mFoc: dbProvider.selectedMFocForReport,
                  //   routeNumber: dbProvider.selectedRouteNoForReport,
                  //   regionQuery: dbProvider.selectedCity,
                  //   customerTypeQuery: dbProvider.selectedCustomerTypeForReport,
                  //   customerLocation: dbProvider.selectedCustomerLocation,
                  //   customerBuildingName: dbProvider.selectedBuilding,
                  //   customerBuildingNumber: dbProvider.selectedBuildingNumber,
                  //     serviceDay: dbProvider.selectedServiceDayForReport
                  // );
                }
              },
            ),
            CustomDropdownButton(
              height: 45,
              width: 185,
              key: ValueKey('buildingName _${dbProvider.selectedCity}'),
              onChanged: (v) =>
                  dbProvider.setSelectedBuildingNameForCustomerReport(v ?? 'Building Name'),
              hintText: "Building Name",
              options: dbProvider.getBuildingByRegionAndRoute(
                context, dbProvider.selectedCity,dbProvider.selectedRouteNoForReport,
              ),
              onSelected: (String? selection) async {
                if (selection != null) {
                  dbProvider.setSelectedBuildingNameForCustomerReport(selection);
                  // await dbProvider.fetchInitialCustomersDetailsReport(
                  //   status: dbProvider.selectedCustomerStatus!=''?dbProvider.selectedCustomerStatus:null,
                  //
                  //   fromPetBottle: dbProvider.isPetBottleFilterClicked?"Yes":null,
                  //
                  //   foc: dbProvider.selectedFocForReport,
                  //   mFoc: dbProvider.selectedMFocForReport,
                  //   queryText: dbProvider.searchCustomerController.text,
                  //   regionQuery: dbProvider.selectedCity != "All"
                  //       ? dbProvider.selectedCity
                  //       : null,
                  //   routeNumber: selection != "Route" ? selection : null,
                  //   customerTypeQuery:
                  //       dbProvider.selectedCustomerTypeForReport !=
                  //               "Customer Type"
                  //           ? dbProvider.selectedCustomerTypeForReport
                  //           : null,
                  // );
                  // await dbProvider.fetchCustomersDetailsAtPage(
                  //   0,
                  //   fromPetBottle:dbProvider.isPetBottleFilterClicked?"Yes":null,
                  //   status: dbProvider.selectedCustomerStatus!=''?dbProvider.selectedCustomerStatus:null,
                  //   queryText: dbProvider.searchCustomerController.text,
                  //   foc: dbProvider.selectedFocForReport,
                  //   mFoc: dbProvider.selectedMFocForReport,
                  //   routeNumber: dbProvider.selectedRouteNoForReport,
                  //   regionQuery: dbProvider.selectedCity,
                  //   customerTypeQuery: dbProvider.selectedCustomerTypeForReport,
                  //   customerBuildingName: dbProvider.selectedBuilding,
                  //   customerBuildingNumber: dbProvider.selectedBuildingNumber,
                  //   customerLocation: dbProvider.selectedCustomerLocation,
                  //     serviceDay: dbProvider.selectedServiceDayForReport
                  //
                  // );
                }
              },
            ),
            CustomDropdownButton(
              height: 45,
              width: 185,
              key: ValueKey('buildingNumber_${dbProvider.selectedCity}'),
              onChanged: (v) =>
                  dbProvider.setSelectedBuildingNumberForCustomerReport(v ?? 'Building Number'),
              hintText: "Building Number",
              options: dbProvider.getBuildingNumberByRegionAndRoute(
               context, dbProvider.selectedCity,dbProvider.selectedRouteNoForReport,
              ),
              onSelected: (String? selection) async {
                if (selection != null) {
                  dbProvider.setSelectedBuildingNumberForCustomerReport(selection);
                  // await dbProvider.fetchInitialCustomersDetailsReport(
                  //   status: dbProvider.selectedCustomerStatus!=''?dbProvider.selectedCustomerStatus:null,
                  //
                  //   fromPetBottle: dbProvider.isPetBottleFilterClicked?"Yes":null,
                  //
                  //   foc: dbProvider.selectedFocForReport,
                  //   mFoc: dbProvider.selectedMFocForReport,
                  //   queryText: dbProvider.searchCustomerController.text,
                  //   regionQuery: dbProvider.selectedCity != "All"
                  //       ? dbProvider.selectedCity
                  //       : null,
                  //   routeNumber: selection != "Route" ? selection : null,
                  //   customerTypeQuery:
                  //       dbProvider.selectedCustomerTypeForReport !=
                  //               "Customer Type"
                  //           ? dbProvider.selectedCustomerTypeForReport
                  //           : null,
                  // );
                  // await dbProvider.fetchCustomersDetailsAtPage(
                  //   0,
                  //   fromPetBottle:dbProvider.isPetBottleFilterClicked?"Yes":null,
                  //   status: dbProvider.selectedCustomerStatus!=''?dbProvider.selectedCustomerStatus:null,
                  //   queryText: dbProvider.searchCustomerController.text,
                  //   foc: dbProvider.selectedFocForReport,
                  //   mFoc: dbProvider.selectedMFocForReport,
                  //   routeNumber: dbProvider.selectedRouteNoForReport,
                  //   regionQuery: dbProvider.selectedCity,
                  //   customerTypeQuery: dbProvider.selectedCustomerTypeForReport,
                  //   customerLocation: dbProvider.selectedCustomerLocation,
                  //   customerBuildingName: dbProvider.selectedBuilding,
                  //   customerBuildingNumber: dbProvider.selectedBuildingNumber,
                  //     serviceDay: dbProvider.selectedServiceDayForReport
                  // );
                }
              },
            ),
            CustomDropdownButton(
              height: 45,
              width: 185,
              key: ValueKey('location_${dbProvider.selectedCity}'),
              onChanged: (v) =>
                  dbProvider.setSelectedLocationForCustomerReport(v ?? 'Location'),
              hintText: "Location",
              options: dbProvider.getLocationByRoute(
                context,
                dbProvider.selectedRouteNoForReport,
                dbProvider.selectedCity
              ),
              onSelected: (String? selection) async {
                if (selection != null) {
                  dbProvider.setSelectedLocationForCustomerReport(selection);
                  // await dbProvider.fetchInitialCustomersDetailsReport(
                  //   status: dbProvider.selectedCustomerStatus!=''?dbProvider.selectedCustomerStatus:null,
                  //
                  //   fromPetBottle: dbProvider.isPetBottleFilterClicked?"Yes":null,
                  //
                  //   foc: dbProvider.selectedFocForReport,
                  //   mFoc: dbProvider.selectedMFocForReport,
                  //   queryText: dbProvider.searchCustomerController.text,
                  //   regionQuery: dbProvider.selectedCity != "All"
                  //       ? dbProvider.selectedCity
                  //       : null,
                  //   routeNumber: selection != "Route" ? selection : null,
                  //   customerTypeQuery:
                  //       dbProvider.selectedCustomerTypeForReport !=
                  //               "Customer Type"
                  //           ? dbProvider.selectedCustomerTypeForReport
                  //           : null,
                  // );
                  // await dbProvider.fetchCustomersDetailsAtPage(
                  //   0,
                  //   fromPetBottle:dbProvider.isPetBottleFilterClicked?"Yes":null,
                  //   status: dbProvider.selectedCustomerStatus!=''?dbProvider.selectedCustomerStatus:null,
                  //   queryText: dbProvider.searchCustomerController.text,
                  //   foc: dbProvider.selectedFocForReport,
                  //   mFoc: dbProvider.selectedMFocForReport,
                  //   routeNumber: dbProvider.selectedRouteNoForReport,
                  //   regionQuery: dbProvider.selectedCity,
                  //   customerTypeQuery: dbProvider.selectedCustomerTypeForReport,
                  //   customerBuildingName: dbProvider.selectedBuilding,
                  //   customerBuildingNumber: dbProvider.selectedBuildingNumber,
                  //   customerLocation: dbProvider.selectedCustomerLocation,
                  //     serviceDay: dbProvider.selectedServiceDayForReport
                  // );
                }
              },
            ),
            CustomDropdownButton(
              options: const [
                'Residence Customer',
                'Corporate customer',
                'Watchman',
                'Shop',
                'credit',
              ],
              initialValue: dbProvider.selectedCustomerTypeForReport,
              hintText: "Customer Type",
              width: 185,
              height: 45,
              onSelected: (String? selection) async {
                if (selection != null) {
                  dbProvider
                      .setSelecteedCustomerTypeForCustomerReport(selection);
                  // await dbProvider.fetchInitialCustomersDetailsReport(
                  //   status: dbProvider.selectedCustomerStatus!=''?dbProvider.selectedCustomerStatus:null,
                  //   fromPetBottle: dbProvider.isPetBottleFilterClicked?"Yes":null,
                  //
                  //   foc: dbProvider.selectedFocForReport,
                  //   mFoc: dbProvider.selectedMFocForReport,
                  //   queryText: dbProvider.searchCustomerController.text,
                  //   regionQuery: dbProvider.selectedCity != "All"
                  //       ? dbProvider.selectedCity
                  //       : null,
                  //   routeNumber: dbProvider.selectedRouteNoForReport != "Route"
                  //       ? dbProvider.selectedRouteNoForReport
                  //       : null,
                  //   customerTypeQuery:
                  //       selection != "Customer Type" ? selection : null,
                  // );
                  // await dbProvider.fetchCustomersDetailsAtPage(
                  //   0,
                  //   fromPetBottle:dbProvider.isPetBottleFilterClicked?"Yes":null,
                  //   status: dbProvider.selectedCustomerStatus!=''?dbProvider.selectedCustomerStatus:null,
                  //   queryText: dbProvider.searchCustomerController.text,
                  //   foc: dbProvider.selectedFocForReport,
                  //   mFoc: dbProvider.selectedMFocForReport,
                  //   routeNumber: dbProvider.selectedRouteNoForReport,
                  //   regionQuery: dbProvider.selectedCity,
                  //   customerTypeQuery: dbProvider.selectedCustomerTypeForReport,
                  //   customerLocation: dbProvider.selectedCustomerLocation,
                  //   customerBuildingName: dbProvider.selectedBuilding,
                  //   customerBuildingNumber: dbProvider.selectedBuildingNumber,
                  //     serviceDay: dbProvider.selectedServiceDayForReport
                  // );
                }
              },
            ),

            const SizedBox(width: 15),
            CustomDropdownButton(
              width: 130,
              options: const [
                'Active',
                'InActive',
                'onVacation',
              ],
              onSelected: (String? selection) async {
                if (selection != null) {
                  dbProvider.setSelectedCustomerStatus(
                      selection);
                  // await dbProvider.fetchInitialCustomersDetailsReport(
                  //   status: selection!=''?selection:null,
                  //   fromPetBottle: dbProvider.isPetBottleFilterClicked?"Yes":null,
                  //
                  //   foc: dbProvider.selectedFocForReport,
                  //   mFoc: dbProvider.selectedMFocForReport,
                  //   queryText: dbProvider.searchCustomerController.text,
                  //   regionQuery: dbProvider.selectedCity != "All"
                  //       ? dbProvider.selectedCity
                  //       : null,
                  //   routeNumber:
                  //   dbProvider.selectedRouteNoForReport != "Route"
                  //       ? dbProvider.selectedRouteNoForReport
                  //       : null,
                  //   customerTypeQuery:
                  //   dbProvider.selectedCustomerTypeForReport !=
                  //       "Customer Type"
                  //       ? dbProvider.selectedCustomerTypeForReport
                  //       : null,
                  //
                  // );
                  // await dbProvider.fetchCustomersDetailsAtPage(
                  //   0,
                  //   fromPetBottle:dbProvider.isPetBottleFilterClicked?"Yes":null,
                  //   status: dbProvider.selectedCustomerStatus!=''?dbProvider.selectedCustomerStatus:null,
                  //   queryText: dbProvider.searchCustomerController.text,
                  //   foc: dbProvider.selectedFocForReport,
                  //   mFoc: dbProvider.selectedMFocForReport,
                  //   routeNumber: dbProvider.selectedRouteNoForReport,
                  //   regionQuery: dbProvider.selectedCity,
                  //   customerTypeQuery: dbProvider.selectedCustomerTypeForReport,
                  //   customerLocation: dbProvider.selectedCustomerLocation,
                  //   customerBuildingName: dbProvider.selectedBuilding,
                  //   customerBuildingNumber: dbProvider.selectedBuildingNumber,
                  //     serviceDay: dbProvider.selectedServiceDayForReport
                  // );
                }
              },
              initialValue: dbProvider.selectedCustomerStatus,
              hintText:'Status',
            ),
            const SizedBox(width: 15),
            CustomDropdownButton(
              width: 150,
                options: const [
                  'Sunday',
                  'Monday',
                  'Tuesday',
                  'Wednesday',
                  'Thursday',
                  'Friday',
                  'Saturday',
                ],
              onSelected: (String? selection) async {
                if (selection != null) {
                  dbProvider.setSelectedServiceDayForCustomerReport(
                      selection);
                  // await dbProvider.fetchCustomersDetailsAtPage(
                  //   0,
                  //   fromPetBottle:dbProvider.isPetBottleFilterClicked?"Yes":null,
                  //   status: dbProvider.selectedCustomerStatus!=''?dbProvider.selectedCustomerStatus:null,
                  //   queryText: dbProvider.searchCustomerController.text,
                  //   foc: dbProvider.selectedFocForReport,
                  //   mFoc: dbProvider.selectedMFocForReport,
                  //   routeNumber: dbProvider.selectedRouteNoForReport,
                  //   regionQuery: dbProvider.selectedCity,
                  //   customerTypeQuery: dbProvider.selectedCustomerTypeForReport,
                  //   customerLocation: dbProvider.selectedCustomerLocation,
                  //   customerBuildingName: dbProvider.selectedBuilding,
                  //   customerBuildingNumber: dbProvider.selectedBuildingNumber,
                  //     serviceDay: dbProvider.selectedServiceDayForReport
                  // );
                }
              },
              initialValue: dbProvider.selectedServiceDayForReport,
              hintText:'Service Day',
            ),
            const SizedBox(width: 15),
            InkWell(
              onTap: ()async{
                dbProvider.toggleFocButton();
                // dbProvider.fetchInitialCustomersDetailsReport(
                //   fromPetBottle: dbProvider.isPetBottleFilterClicked?"Yes":null,
                //   status: dbProvider.selectedCustomerStatus!=''?dbProvider.selectedCustomerStatus:null,
                //
                //   mFoc: dbProvider.selectedMFocForReport,
                //   foc: dbProvider.selectedFocForReport,
                //   queryText: dbProvider.searchCustomerController.text,
                //   regionQuery: dbProvider.selectedCity != "All"
                //       ? dbProvider.selectedCity
                //       : null,
                //   routeNumber:
                //   dbProvider.selectedRouteNoForReport != "Route"
                //       ? dbProvider.selectedRouteNoForReport
                //       : null,
                //   customerTypeQuery:
                //   dbProvider.selectedCustomerTypeForReport !=
                //       "Customer Type"
                //       ? dbProvider.selectedCustomerTypeForReport
                //       : null,
                // );
                // await dbProvider.fetchCustomersDetailsAtPage(
                //   0,
                //   fromPetBottle:dbProvider.isPetBottleFilterClicked?"Yes":null,
                //   status: dbProvider.selectedCustomerStatus!=''?dbProvider.selectedCustomerStatus:null,
                //   queryText: dbProvider.searchCustomerController.text,
                //   foc: dbProvider.selectedFocForReport,
                //   mFoc: dbProvider.selectedMFocForReport,
                //   routeNumber: dbProvider.selectedRouteNoForReport,
                //   regionQuery: dbProvider.selectedCity,
                //   customerTypeQuery: dbProvider.selectedCustomerTypeForReport,
                //   customerLocation: dbProvider.selectedCustomerLocation,
                //   customerBuildingName: dbProvider.selectedBuilding,
                //   customerBuildingNumber: dbProvider.selectedBuildingNumber,
                //     serviceDay: dbProvider.selectedServiceDayForReport
                // );
              },
              child: Container(
                width: 100,
                height: 45,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25.79),
                  color: dbProvider.isEnableFoc? blue3F9D
                      : whiteFFFF,
                  border: Border.all(
                    width: 0.86,
                    color: const Color(0xff9b9b9b),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xff0C0C0D).withOpacity(0.05),
                      spreadRadius: -1,
                      blurRadius: 4,
                      offset: const Offset(0, 4),
                    ),
                    BoxShadow(
                      color: const Color(0xff0C0C0D).withOpacity(0.10),
                      spreadRadius: -1,
                      blurRadius: 4,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child:
                 Center(
                   child: Text("FOC",style: TextStyle(color: dbProvider.isEnableFoc? whiteFFFF
                    : grey5454,),),
                 )
                // DropdownButtonExample(
                //     options: dbProvider.focListForReport,
                //     initialValue: dbProvider.selectedFocForReport,
                //     onChanged: (String? selection) async {
                //       if (selection != null) {
                //         dbProvider.onFocChanged(selection);
                //
                //
                //         await dbProvider.fetchInitialCustomersDetailsReport(
                //           status: dbProvider.selectedCustomerStatus!=''?dbProvider.selectedCustomerStatus:null,
                //
                //           fromPetBottle: dbProvider.isPetBottleFilterClicked?"Yes":null,
                //
                //           foc: selection != "FOC"?selection:null,
                //           mFoc: dbProvider.selectedMFocForReport!="MFOC"?dbProvider.selectedMFocForReport:null,
                //           queryText: dbProvider.searchCustomerController.text,
                //           regionQuery: dbProvider.selectedCity != "All"
                //               ? dbProvider.selectedCity
                //               : null,
                //           routeNumber:
                //               dbProvider.selectedRouteNoForReport != "Route"
                //                   ? dbProvider.selectedRouteNoForReport
                //                   : null,
                //           customerTypeQuery:
                //           dbProvider.selectedCustomerTypeForReport !=
                //               "Customer Type"
                //               ? dbProvider.selectedCustomerTypeForReport
                //               : null,
                //
                //         );
                //       }
                //     }),
              ),
            ),
            sizedBoxWT10,
            InkWell(
              onTap: ()async{
                dbProvider.toggleMFocButton();
                        //  dbProvider.fetchInitialCustomersDetailsReport(
                        //   fromPetBottle: dbProvider.isPetBottleFilterClicked?"Yes":null,
                        //   status: dbProvider.selectedCustomerStatus!=''?dbProvider.selectedCustomerStatus:null,
                        //
                        //   mFoc: dbProvider.selectedMFocForReport,
                        //   foc: dbProvider.selectedFocForReport,
                        //   queryText: dbProvider.searchCustomerController.text,
                        //   regionQuery: dbProvider.selectedCity != "All"
                        //       ? dbProvider.selectedCity
                        //       : null,
                        //   routeNumber:
                        //       dbProvider.selectedRouteNoForReport != "Route"
                        //           ? dbProvider.selectedRouteNoForReport
                        //           : null,
                        //   customerTypeQuery:
                        //   dbProvider.selectedCustomerTypeForReport !=
                        //       "Customer Type"
                        //       ? dbProvider.selectedCustomerTypeForReport
                        //       : null,
                        // );
                // await dbProvider.fetchCustomersDetailsAtPage(
                //   0,
                //   fromPetBottle:dbProvider.isPetBottleFilterClicked?"Yes":null,
                //   status: dbProvider.selectedCustomerStatus!=''?dbProvider.selectedCustomerStatus:null,
                //   queryText: dbProvider.searchCustomerController.text,
                //   foc: dbProvider.selectedFocForReport,
                //   mFoc: dbProvider.selectedMFocForReport,
                //   routeNumber: dbProvider.selectedRouteNoForReport,
                //   regionQuery: dbProvider.selectedCity,
                //   customerTypeQuery: dbProvider.selectedCustomerTypeForReport,
                //   customerLocation: dbProvider.selectedCustomerLocation,
                //   customerBuildingName: dbProvider.selectedBuilding,
                //   customerBuildingNumber: dbProvider.selectedBuildingNumber,
                //     serviceDay: dbProvider.selectedServiceDayForReport
                // );
              },
              child: Container(
                width: 100,
                height: 45,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25.79),
                  color: dbProvider.isEnableMFoc? blue3F9D
                  : whiteFFFF,
                  border: Border.all(
                    width: 0.86,
                    color: const Color(0xff9b9b9b),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xff0C0C0D).withOpacity(0.05),
                      spreadRadius: -1,
                      blurRadius: 4,
                      offset: const Offset(0, 4),
                    ),
                    BoxShadow(
                      color: const Color(0xff0C0C0D).withOpacity(0.10),
                      spreadRadius: -1,
                      blurRadius: 4,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Center(
                  child: Text("MFOC",style: TextStyle(color:dbProvider.isEnableMFoc ? whiteFFFF
                    : grey5454,),),
                )

                // DropdownButtonExample(
                //     options: dbProvider.mFocListForReport,
                //     initialValue: dbProvider.selectedMFocForReport,
                //     onChanged: (String? selection) async {
                //       if (selection != null) {
                //         dbProvider.onMFocChanged(selection);
                //
                //         await dbProvider.fetchInitialCustomersDetailsReport(
                //           fromPetBottle: dbProvider.isPetBottleFilterClicked?"Yes":null,
                //           status: dbProvider.selectedCustomerStatus!=''?dbProvider.selectedCustomerStatus:null,
                //
                //           mFoc: selection != "MFOC"?selection:null,
                //           foc: dbProvider.selectedFocForReport!="FOC"?dbProvider.selectedFocForReport:null,
                //           queryText: dbProvider.searchCustomerController.text,
                //           regionQuery: dbProvider.selectedCity != "All"
                //               ? dbProvider.selectedCity
                //               : null,
                //           routeNumber:
                //               dbProvider.selectedRouteNoForReport != "Route"
                //                   ? dbProvider.selectedRouteNoForReport
                //                   : null,
                //           customerTypeQuery:
                //           dbProvider.selectedCustomerTypeForReport !=
                //               "Customer Type"
                //               ? dbProvider.selectedCustomerTypeForReport
                //               : null,
                //         );
                //       }
                //     }),
              ),
            ),
            sizedBoxWT10,
            Consumer<AdminProvider>(builder: (ctx, adminPro, _) {
              return GestureDetector(
                onTap: () async {
                  adminPro.setPetBottle();
                  // adminPro.fetchInitialCustomersDetailsReport(
                  //   fromPetBottle: "Yes",
                  //   status: dbProvider.selectedCustomerStatus!=''?dbProvider.selectedCustomerStatus:null,
                  //
                  //   foc: adminPro.selectedFocForReport,
                  //   mFoc: adminPro.selectedMFocForReport,
                  //   queryText: adminPro.searchCustomerController.text,
                  //   regionQuery:
                  //   adminPro.selectedCity != "All" ? adminPro.selectedCity : null,
                  //   routeNumber: adminPro.selectedRouteNoForReport != "Route"
                  //       ? adminPro.selectedRouteNoForReport
                  //       : null,
                  //   customerTypeQuery:
                  //   adminPro.selectedCustomerTypeForReport != "Customer Type"
                  //       ? adminPro.selectedCustomerTypeForReport
                  //       : null,
                  // );
                  // await dbProvider.fetchCustomersDetailsAtPage(
                  //   0,
                  //   fromPetBottle:dbProvider.isPetBottleFilterClicked?"Yes":null,
                  //   status: dbProvider.selectedCustomerStatus!=''?dbProvider.selectedCustomerStatus:null,
                  //   queryText: dbProvider.searchCustomerController.text,
                  //   foc: dbProvider.selectedFocForReport,
                  //   mFoc: dbProvider.selectedMFocForReport,
                  //   routeNumber: dbProvider.selectedRouteNoForReport,
                  //   regionQuery: dbProvider.selectedCity,
                  //   customerTypeQuery: dbProvider.selectedCustomerTypeForReport,
                  //   customerLocation: dbProvider.selectedCustomerLocation,
                  //   customerBuildingName: dbProvider.selectedBuilding,
                  //   customerBuildingNumber: dbProvider.selectedBuildingNumber,
                  //     serviceDay: dbProvider.selectedServiceDayForReport
                  // );

                },
                child: Container(
                  width: 180,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  decoration: BoxDecoration(
                    color: adminPro.isPetBottleFilterClicked
                        ? blue3F9D
                        : whiteFFFF,
                    borderRadius: BorderRadius.circular(26),
                    border: Border.all(color: grey9B9B),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.5),
                        spreadRadius: 1,
                        blurRadius: 2,
                        offset: const Offset(0, 1),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text_Widget(
                      text: 'Pet bottle customers',
                      fontSize: 12,
                      color: adminPro.isPetBottleFilterClicked
                          ? whiteFFFF
                          : grey5454,
                    ),
                  ),
                ),
              );
            }),
            Container(
              width: 130,
              height: 45,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25.79),
                color: clFFFFFF,
                border: Border.all(
                  width: 0.86,
                  color: const Color(0xff9b9b9b),
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xff0C0C0D).withOpacity(0.05),
                    spreadRadius: -1,
                    blurRadius: 4,
                    offset: const Offset(0, 4),
                  ),
                  BoxShadow(
                    color: const Color(0xff0C0C0D).withOpacity(0.10),
                    spreadRadius: -1,
                    blurRadius: 4,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: TextField(
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w400,
                  color: const Color(0xff111111),
                  fontSize: 12.04,
                ),
                controller: dbProvider.searchPriceController,
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
                ],
                maxLength: 8,
                decoration: InputDecoration(
                  fillColor: Colors.white,
                  filled: true,
                  hintText: 'Price',
                  counterText: '',
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide.none,
                  ),
                ),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                onSubmitted: (_) async {
                  // await dbProvider.fetchInitialCustomersDetailsReport(
                  //   status: dbProvider.selectedCustomerStatus != '' ? dbProvider.selectedCustomerStatus : null,
                  //   fromPetBottle: dbProvider.isPetBottleFilterClicked ? "Yes" : null,
                  //   foc: dbProvider.selectedFocForReport,
                  //   mFoc: dbProvider.selectedMFocForReport,
                  //   queryText: dbProvider.searchCustomerController.text,
                  //   regionQuery: dbProvider.selectedCity != "All" ? dbProvider.selectedCity : null,
                  //   routeNumber: dbProvider.selectedRouteNoForReport != "Route" ? dbProvider.selectedRouteNoForReport : null,
                  //   customerTypeQuery: dbProvider.selectedCustomerTypeForReport != "Customer Type" ? dbProvider.selectedCustomerTypeForReport : null,
                  // );
                  // await dbProvider.fetchCustomersDetailsAtPage(
                  //   0,
                  //   fromPetBottle:dbProvider.isPetBottleFilterClicked?"Yes":null,
                  //   status: dbProvider.selectedCustomerStatus!=''?dbProvider.selectedCustomerStatus:null,
                  //   queryText: dbProvider.searchCustomerController.text,
                  //   foc: dbProvider.selectedFocForReport,
                  //   mFoc: dbProvider.selectedMFocForReport,
                  //   routeNumber: dbProvider.selectedRouteNoForReport,
                  //   regionQuery: dbProvider.selectedCity,
                  //   customerTypeQuery: dbProvider.selectedCustomerTypeForReport,
                  //   customerLocation: dbProvider.selectedCustomerLocation,
                  //   customerBuildingName: dbProvider.selectedBuilding,
                  //   customerBuildingNumber: dbProvider.selectedBuildingNumber,
                  //     serviceDay: dbProvider.selectedServiceDayForReport
                  // );
                },
              ),
            ),
            Container(
              width: 130,
              height: 45,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25.79),
                color: clFFFFFF,
                border: Border.all(
                  width: 0.86,
                  color: const Color(0xff9b9b9b),
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xff0C0C0D).withOpacity(0.05),
                    spreadRadius: -1,
                    blurRadius: 4,
                    offset: const Offset(0, 4),
                  ),
                  BoxShadow(
                    color: const Color(0xff0C0C0D).withOpacity(0.10),
                    spreadRadius: -1,
                    blurRadius: 4,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: TextField(
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w400,
                  color: const Color(0xff111111),
                  fontSize: 12.04,
                ),
                controller: dbProvider.dsrbottlecontroller,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                ],
                maxLength: 6,
                decoration: InputDecoration(
                  fillColor: Colors.white,
                  filled: true,
                  hintText: 'DSR Bottles',
                  counterText: '',
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide.none,
                  ),
                ),
                keyboardType: TextInputType.phone,
                onSubmitted: (_) async {
                  // await dbProvider.fetchInitialCustomersDetailsReport(
                  //   status: dbProvider.selectedCustomerStatus != '' ? dbProvider.selectedCustomerStatus : null,
                  //   fromPetBottle: dbProvider.isPetBottleFilterClicked ? "Yes" : null,
                  //   foc: dbProvider.selectedFocForReport,
                  //   mFoc: dbProvider.selectedMFocForReport,
                  //   queryText: dbProvider.searchCustomerController.text,
                  //   regionQuery: dbProvider.selectedCity != "All" ? dbProvider.selectedCity : null,
                  //   routeNumber: dbProvider.selectedRouteNoForReport != "Route" ? dbProvider.selectedRouteNoForReport : null,
                  //   customerTypeQuery: dbProvider.selectedCustomerTypeForReport != "Customer Type" ? dbProvider.selectedCustomerTypeForReport : null,
                  // );
                  // await dbProvider.fetchCustomersDetailsAtPage(
                  //   0,
                  //   fromPetBottle:dbProvider.isPetBottleFilterClicked?"Yes":null,
                  //   status: dbProvider.selectedCustomerStatus!=''?dbProvider.selectedCustomerStatus:null,
                  //   queryText: dbProvider.searchCustomerController.text,
                  //   foc: dbProvider.selectedFocForReport,
                  //   mFoc: dbProvider.selectedMFocForReport,
                  //   routeNumber: dbProvider.selectedRouteNoForReport,
                  //   regionQuery: dbProvider.selectedCity,
                  //   customerTypeQuery: dbProvider.selectedCustomerTypeForReport,
                  //   customerLocation: dbProvider.selectedCustomerLocation,
                  //   customerBuildingName: dbProvider.selectedBuilding,
                  //   customerBuildingNumber: dbProvider.selectedBuildingNumber,
                  //     serviceDay: dbProvider.selectedServiceDayForReport
                  // );
                },
              ),
            ),
            Consumer<AdminProvider>(
              builder: (context,adminPro,child) {
                if(adminPro.isDownloadingCustomerDetailsExcel){
                   return const SizedBox(
                    width: 50,
                    height: 50,
                    child:Padding(
                      padding: EdgeInsets.all(10.0),
                      child: CircularProgressIndicator(),
                    ),
                  );
                }
                return SizedBox(
                  width: 50,
                  height: 50,
                  child:ExcelDownloadButton(
                      onTap: adminPro
                          .downloadCustomerDetailsListAsExcel),
                );
              }
            ),
            const SizedBox(width: 10),
            RefreshButton(onTap: dbProvider.refreshCustomerReport),
          ],
        ),
      );
    },
  );
}

Widget buildTableHeader() {
  final headers = [
    {'icon': 'assets/web/icons/personWithCircle.png', 'text': 'Customer'},
    {'icon': 'assets/icons/buildingblackicon.png', 'text': 'Building Name'},
    {'icon': 'assets/icons/call.png', 'text': 'Phone'},
    {'icon': 'assets/web/icons/emptyGallonBottleNew.png', 'text': 'DSR'},
    {'icon': 'assets/icons/floor.png', 'text': 'Floor'},
    {'icon': 'assets/images/bed.png', 'text': 'Room'},
    {'icon': 'assets/images/location.png', 'text': 'Region'},
    {'icon': 'assets/icons/routeIcon.png', 'text': 'Route'},
    {'icon': 'assets/web/icons/mage_building-b.png', 'text': 'Building No'},
    {'icon': 'assets/web/icons/customer id.png', 'text': 'Customer ID'},
    {'icon': 'assets/web/icons/price.png', 'text': 'Price'},
  ];

  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
    decoration: BoxDecoration(
      color: clFFFFFF,
      borderRadius: BorderRadius.circular(8),
      border: Border.all(color: whiteEBEB),
    ),
    child: SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: headers
            .map((header) => Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: Row(
                    children: [
                      Image.asset(header['icon']!, width: 24),
                      const SizedBox(width: 5),
                      Text(
                        header['text']!,
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: cl000000,
                        ),
                      ),
                      const SizedBox(width: 8),
                    ],
                  ),
                ))
            .toList(),
      ),
    ),
  );
}

class PaginationCustomerDetailsWidget extends StatelessWidget {
  const PaginationCustomerDetailsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, provider, child) {
        return FirestorePaginationWidget(
          totalDocCount: provider.customersDocCount,
          pageSize: provider.customersPageSize,
          currentPageIndex: provider.customersCurrentPageIndex,
          isLoading: provider.isLoadingCustomers,
          callType: '',
          onPageSelected: (pageIndex, callType) {
            // provider.fetchCustomersDetailsAtPage(
            //   pageIndex,
            //   fromPetBottle:provider.isPetBottleFilterClicked?"Yes":null,
            //   status: provider.selectedCustomerStatus!=''?provider.selectedCustomerStatus:null,
            //   queryText: provider.searchCustomerController.text,
            //
            //   foc: provider.selectedFocForReport,
            //   mFoc: provider.selectedMFocForReport,
            //   routeNumber: provider.selectedRouteNoForReport,
            //   regionQuery: provider.selectedCity,
            //   customerTypeQuery: provider.selectedCustomerTypeForReport,
            //   customerLocation: provider.selectedCustomerLocation,
            //   customerBuildingName: provider.selectedBuilding,
            //   customerBuildingNumber: provider.selectedBuildingNumber,
            //     serviceDay: provider.selectedServiceDayForReport
            // );
          },
          onPreviousPage: () {
            // provider.fetchCustomersDetailsAtPage(
            //   provider.customersCurrentPageIndex - 1,
            //   fromPetBottle:provider.isPetBottleFilterClicked?"Yes":null,
            //   status: provider.selectedCustomerStatus!=''?provider.selectedCustomerStatus:null,
            //
            //   foc: provider.selectedFocForReport,
            //   mFoc: provider.selectedMFocForReport,
            //   routeNumber: provider.selectedRouteNoForReport,
            //   regionQuery: provider.selectedCity,
            //   customerTypeQuery: provider.selectedCustomerTypeForReport,
            //
            //   queryText: provider.searchCustomerController.text,
            //   customerLocation: provider.selectedCustomerLocation,
            //   customerBuildingName: provider.selectedBuilding,
            //   customerBuildingNumber: provider.selectedBuildingNumber,
            //     serviceDay: provider.selectedServiceDayForReport
            // );
          },
          onNextPage: (callType) {
            // provider.fetchCustomersDetailsAtPage(
            //   provider.customersCurrentPageIndex + 1,
            //   fromPetBottle:provider.isPetBottleFilterClicked?"Yes":null,
            //   status: provider.selectedCustomerStatus!=''?provider.selectedCustomerStatus:null,
            //   queryText: provider.searchCustomerController.text,
            //
            //   foc: provider.selectedFocForReport,
            //   mFoc: provider.selectedMFocForReport,
            //   routeNumber: provider.selectedRouteNoForReport,
            //   regionQuery: provider.selectedCity,
            //   customerTypeQuery: provider.selectedCustomerTypeForReport,
            //   customerLocation: provider.selectedCustomerLocation,
            //   customerBuildingName: provider.selectedBuilding,
            //   customerBuildingNumber: provider.selectedBuildingNumber,
            //     serviceDay: provider.selectedServiceDayForReport
            // );
          },
          selectedColor: const Color(0xFF3F9DFF),
          unselectedColor: Colors.white,
          borderColor: const Color(0xFF9B9B9B),
          textColor: const Color(0xFF111111),
          selectedTextColor: Colors.white,
        );
      },
    );
  }
}
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:provider/provider.dart';
// import 'package:riviere/Constants/SizedBox.dart';
// import 'package:riviere/Constants/fontWeights.dart';
// import 'package:riviere/Constants/myColors.dart';
// import 'package:riviere/Constants/my_functions.dart';
// import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
// import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
// import 'package:riviere/Modules/Admin(web)/models/adminModels.dart';
// import 'package:riviere/Modules/Admin(web)/views/customersScreen/addCustomerScreen.dart';
// import 'package:riviere/Modules/Admin(web)/widgets/custom_dropdown_widget.dart';
// import 'package:riviere/Modules/SalesManager/Widgets/custom_autocomplete_search.dart';
// import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
//
// import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
// import '../../controllers/admin_web_controller.dart';
// import '../../controllers/pagination_provider.dart';
//
// class CustomerScreen extends StatefulWidget {
//   String adminName;
//   String adminPhone;
//   CustomerScreen({super.key,required this.adminName,required this.adminPhone});
//
//   @override
//   State<CustomerScreen> createState() => _CustomerScreenState();
// }
//
// class _CustomerScreenState extends State<CustomerScreen> {
//   @override
//   void initState() {
//     super.initState();
//
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       final dbProvider = Provider.of<AdminProvider>(context, listen: false);
//       dbProvider.getCustomers();
//     });
//   }
//   @override
//   Widget build(BuildContext context) {
//     final provider = Provider.of<DashboardScreenProviderForAdmin>(context,listen: false);
//     final dbProvider = Provider.of<AdminProvider>(context,listen: false);
//
//     // dbProvider.getCustomers();
//     dbProvider.customersCount = dbProvider.filteredCustomers.length;
//
//     return Container(
//       height: double.infinity,
//       padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//       decoration: BoxDecoration(
//         color: whiteFFFF,
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.5),
//             spreadRadius: 1,
//             blurRadius: 2,
//             offset: Offset(0, 3), // changes position of shadow
//           ),
//         ],
//       ),
//       child: Column(
//         children: [
//           Container(
//             padding: EdgeInsets.symmetric(vertical: 12, horizontal: 8),
//             decoration: BoxDecoration(
//               color: whiteFFFF,
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.grey.withOpacity(0.1),
//                   spreadRadius: 1,
//                   blurRadius: 2,
//                   offset: const Offset(0, 4), // changes position of shadow
//                 ),
//               ],
//             ),
//             child: Row(
//               children: [
//                 Text_Widget(
//                   text: "Customers",
//                   fontSize: 22,
//                   fontweight: wt500,
//                 ),
//                 Spacer(),
//                 Container(
//                   width: 180,
//                   decoration: BoxDecoration(
//                     borderRadius: const BorderRadius.all(
//                       Radius.circular(30.0),
//                     ),
//                     // color: whiteFFFF,
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.grey.withOpacity(0.5),
//                         spreadRadius: 1,
//                         blurRadius: 2,
//                         offset:
//                             const Offset(0, 1), // changes position of shadow
//                       ),
//                     ],
//                   ),
//                   child: TextField(
//                     controller: dbProvider.searchCustomerController,
//                     onChanged: (value) {
//                       dbProvider.searchCustomers(value);
//                     },
//                     decoration: InputDecoration(
//                       fillColor: whiteFFFF,
//                       filled: true,
//                       hintText: 'Search customers...',
//                       prefixIcon: const Padding(
//                         padding: EdgeInsets.only(left: 10.0),
//                         child: Icon(Icons.search),
//                       ),
//                       suffixIcon: dbProvider.searchCustomerController.text.isNotEmpty
//                           ? IconButton(
//                               icon: const Icon(Icons.clear),
//                               onPressed: () {
//                                 dbProvider.clearSearch();
//                                 dbProvider.getCustomers();
//                               },
//                             )
//                           : null,
//                       border: const OutlineInputBorder(
//                         borderSide: BorderSide(color: grey5454),
//                         borderRadius: BorderRadius.all(
//                           Radius.circular(30.0),
//                         ),
//                       ),
//                       enabledBorder: const OutlineInputBorder(
//                         borderSide: BorderSide(color: grey5454),
//                         borderRadius: BorderRadius.all(
//                           Radius.circular(30.0),
//                         ),
//                       ),
//                       disabledBorder: const OutlineInputBorder(
//                         borderSide: BorderSide(color: grey5454),
//                         borderRadius: BorderRadius.all(
//                           Radius.circular(30.0),
//                         ),
//                       ),
//                       focusedBorder: const OutlineInputBorder(
//                         borderRadius: BorderRadius.all(Radius.circular(30.0)),
//                       ),
//                     ),
//                   ),
//                 ),
//                 sizedBoxWT15,
//                 PrimaryButton_Widget(
//                   width: 200,
//                   text: 'Add Customer',
//                   fontSize: 19,
//                   fontweight: wt500,
//                   onPressed: () {
//                     // dbProvider.clearControllers(context);
//                     callNext(AddCustomerScreen(adminName:widget.adminName,adminPhone: widget.adminPhone,), context);
//                   },
//                   height: 50,
//                 )
//               ],
//             ),
//           ),
//           Container(
//             padding: EdgeInsets.symmetric(vertical: 12, horizontal: 8),
//             decoration: BoxDecoration(
//               color: whiteFFFF,
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.grey.withOpacity(0.1),
//                   spreadRadius: 1,
//                   blurRadius: 2,
//                   offset: const Offset(0, 4), // changes position of shadow
//                 ),
//               ],
//             ),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 FilterButtons(),
//                 SizedBox(
//                   width: 300,
//                   child: Row(
//                     children: [
//                       Expanded(
//                         child: Consumer<AdminProvider>(
//                           builder: (context, dbProvider, child) {
//                             final options = dbProvider.getRouteNumbersForRegion(dbProvider.selectedCity);
//                             print("CustomAutocomplete options for region ${dbProvider.selectedCity}: $options");
//                             return CustomAutocomplete(
//                               key: ValueKey(dbProvider.selectedCity), // Force rebuild
//                               showTitle: false,
//                               title: "",
//                               hintText: "Select Routes",
//                               hintTextSize: 16,
//                               options: options,
//
//                               onChanged: (String selection) {
//                                 // When the text is cleared, reset to the full list
//                                 if (selection.isEmpty) {
//                                   dbProvider.updateRoute('All'); // Reset the selected route
//                                   dbProvider.filterCustomersByRoute('All');
//                                   dbProvider.getCustomers();
//                                   dbProvider.notifyListeners();// Reset the filtered customers
//                                 }
//                               },
//                               onSelected: (String selection) {
//                                 dbProvider.updateRoute(selection);
//                                 dbProvider.filterCustomersByRoute(selection);
//                               },
//                               borderRadius: 30,
//                               borderColor: dbProvider.selectedCity == 'All'
//                                   ? Colors.grey.withOpacity(0.5)
//                                   : grey9B9B,
//                               showShadow: true,
//                               // enabled: dbProvider.selectedRegion != 'All',
//                             );
//                           },
//                         ),
//                       ),
//                       sizedBoxWT10,
//                       Expanded(
//                         child: Consumer<AdminProvider>(
//                           builder: (context, dbProvider, child) {
//                             return CustomDropdownWidget(
//                               title: '',
//                               showTitle: false,
//                               borderColor: grey9B9B,
//                               borderRadius: 30,
//                               width: 350,
//                               label: 'Added By',
//                               textColor: grey5454,
//                               fontSize: 14,
//                               fontWeight: wt300,
//                               items: dbProvider.jobRolesForCustomer,
//                               showShadow: true,
//                               onChanged: (value) {
//                                 dbProvider.filterCustomersByJobRole(value);
//                               },
//                             );
//                           },
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           SizedBox(height: 16),
//           Container(
//             padding: const EdgeInsets.all(8),
//             decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(8),
//                 border: Border.all(color: whiteEBEB)),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: _buildHeaderItems(double.infinity),
//             ),
//           ),
//           SizedBox(height: 16),
//           Expanded(
//             child:Consumer<PaginationProvider>(
//                 builder: (context, paginationProvider, child) {
//                   final paginatedCustomers = paginationProvider.getPaginatedCustomers(dbProvider.filteredCustomers);
//                   print('Paginated customers length: ${paginatedCustomers.length}');
//                 return ListView.builder(
//                     shrinkWrap: true,
//                     itemCount: paginatedCustomers.length,
//                     itemBuilder: (context, index) {
//                       final customer = paginatedCustomers[index];
//
//
//                       return Padding(
//                         padding: const EdgeInsets.only(bottom: 10),
//                         child: InkWell(
//                           onTap: () {
//                             provider.showCustomerDetailScreen(index);
//                             // callNext(
//                             //     CustomerDetailsForAdmin(
//                             //       customer: customer,
//                             //     ),
//                             //     context);
//                           },
//                           child: Container(
//                             padding: const EdgeInsets.all(8),
//                             decoration: BoxDecoration(
//                                 color: Colors.white,
//                                 borderRadius: BorderRadius.circular(8),
//                                 border: Border.all(color: whiteEBEB)),
//                             child: Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Expanded(
//                                   child: Column(
//                                     crossAxisAlignment: CrossAxisAlignment.start,
//                                     children: [
//                                       Row(
//                                         children: [
//                                           Image.asset(
//                                               'assets/web/icons/personWithCircle.png',
//                                               width: 25),
//                                           sizedBoxWT10,
//                                           Text(customer.customerName,
//                                               style: GoogleFonts.poppins(
//                                                   textStyle: TextStyle(
//                                                       fontSize: 16,
//                                                       fontWeight: FontWeight.w500,
//                                                       color: black0000))),
//                                         ],
//                                       ),
//                                       sizedBoxHT10,
//                                       Row(
//                                         mainAxisAlignment:
//                                             MainAxisAlignment.spaceBetween,
//                                         children: [
//                                           Row(
//                                             children: [
//                                               Image.asset(
//                                                   'assets/icons/buildingblackicon.png',
//                                                   width: 25),
//                                               sizedBoxWT10,
//                                               Text(customer.buildingName,
//                                                   style: GoogleFonts.poppins(
//                                                       textStyle: TextStyle(
//                                                           fontSize: 16,
//                                                           fontWeight: wt600,
//                                                           color: black1111))),
//                                             ],
//                                           ),
//                                           Row(
//                                             children: [
//                                               Image.asset(
//                                                   'assets/web/icons/mage_building-b.png',
//                                                   width: 25),
//                                               sizedBoxWT3,
//                                               Text(customer.buildingNumber,
//                                                   style: GoogleFonts.poppins(
//                                                       textStyle: TextStyle(
//                                                           fontSize: 14,
//                                                           color: black1111))),
//                                               sizedBoxWT10
//                                             ],
//                                           ),
//                                         ],
//                                       ),
//                                       sizedBoxHT10,
//                                       Row(children: _buildDetailsRow(customer)),
//                                     ],
//                                   ),
//                                 ),
//                                 Column(
//                                   children: [
//                                     Container(
//                                       decoration: BoxDecoration(
//                                           color: blueF3FF,
//                                           borderRadius: BorderRadius.circular(15)),
//                                       padding: EdgeInsets.symmetric(
//                                           vertical: 5, horizontal: 10),
//                                       child: Row(
//                                         children: [
//                                           Icon(
//                                             size: 14,
//                                             Icons.person_outline,
//                                             color: blue3F9D,
//                                           ),
//                                           Text(' ${customer.customerType}',
//                                               style: GoogleFonts.poppins(
//                                                   textStyle: TextStyle(
//                                                       fontSize: 11,
//                                                       color: blue3F9D))),
//                                         ],
//                                       ),
//                                     ),
//                                     sizedBoxHT25,
//                                     Row(
//                                       children: [
//                                         Image.asset(
//                                           'assets/mapButton.png',
//                                           scale: 2.5,
//                                         ),
//                                         sizedBoxWT8,
//                                         Image.asset(
//                                           'assets/whatsAppButton.png',
//                                           scale: 2.5,
//                                         ),
//                                         sizedBoxWT8,
//                                         Image.asset(
//                                           'assets/callButton.png',
//                                           scale: 2.5,
//                                         ),
//                                       ],
//                                     ),
//                                   ],
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                       );
//                     });
//               }
//             ),
//           ),
//           SizedBox(height: 16),
//           Padding(
//               padding: const EdgeInsets.only(top: 10),
//               child: _buildPagination(context)
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildPagination(BuildContext context) {
//     return Consumer<PaginationProvider>(
//       builder: (context, paginationProvider, child) {
//         final dbProvider = Provider.of<AdminProvider>(context);
//         final int totalItems = dbProvider.filteredCustomers.length;
//         final int itemsPerPage = 30;
//         final int totalPages = (totalItems / itemsPerPage).ceil();
//         final int currentPage = paginationProvider.currentPage;
//
//         print('Pagination: Total Items: $totalItems, Total Pages: $totalPages, Current Page: $currentPage');
//
//         return Container(
//           constraints: BoxConstraints(
//             maxWidth: MediaQuery.of(context).size.width - 32,
//           ),
//           child: SingleChildScrollView(
//             scrollDirection: Axis.horizontal,
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 _buildPageButton(
//                   icon: Icons.chevron_left,
//                   onPressed: currentPage > 1
//                       ? () {
//                     print('Previous button pressed, currentPage: $currentPage');
//                     paginationProvider.previousPage(totalItems: totalItems);
//                   }
//                       : null,
//                 ),
//                 ...List.generate(
//                   totalPages > 5 ? 5 : totalPages,
//                       (index) {
//                     int startPage = currentPage > 3 ? currentPage - 2 : 1;
//                     if (startPage + 4 > totalPages) startPage = (totalPages - 4).clamp(1, totalPages);
//                     final pageNumber = startPage + index;
//                     return _buildPageButton(
//                       text: pageNumber.toString(),
//                       isSelected: pageNumber == currentPage,
//                       onPressed: () {
//                         print('Selecting page: $pageNumber');
//                         paginationProvider.setPage(pageNumber, totalItems: totalItems);
//                       },
//                     );
//                   },
//                 ),
//                 _buildPageButton(
//                   icon: Icons.chevron_right,
//                   onPressed: currentPage < totalPages
//                       ? () {
//                     print('Next button pressed, currentPage: $currentPage, totalPages: $totalPages');
//                     paginationProvider.nextPage(totalItems);
//                   }
//                       : null,
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
//
//   Widget _buildPageButton({
//     String? text,
//     IconData? icon,
//     bool isSelected = false,
//     VoidCallback? onPressed,
//   }) {
//     print('Building page button: text=$text, isSelected=$isSelected');
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 4.0),
//       child: GestureDetector(
//         onTap: onPressed,
//         child: Container(
//           width: 40,
//           height: 40,
//           decoration: BoxDecoration(
//             color: isSelected ? blue3F9D : whiteFFFF,
//             borderRadius: BorderRadius.circular(8),
//             border: Border.all(color: grey9B9B),
//           ),
//           child: Center(
//             child: text != null
//                 ? Text_Widget(
//               text: text,
//               fontSize: 16,
//               fontweight: FontWeight.w500,
//               color: isSelected ? whiteFFFF : black1111,
//             )
//                 : Icon(
//               icon,
//               color: isSelected ? whiteFFFF : black1111,
//               size: 24,
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildDetailItem(String icon, String text, {bool isBlue = false}) {
//     return Row(
//       children: [
//         Image.asset(icon, width: 25, color: isBlue ? blue8ED0 : null),
//         sizedBoxWT5,
//         Text(text,
//             style: GoogleFonts.poppins(
//               textStyle: TextStyle(
//                 fontSize: 16,
//                 fontWeight: FontWeight.w500,
//                 color: isBlue ? blue8ED0 : black1111,
//               ),
//             )),
//         sizedBoxWT10,
//       ],
//     );
//   }
//
//   Widget _buildCustomerDetails(CustomerDetails customer) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             _buildDetailItem('assets/icons/call.png', customer.mobilenumber),
//             _buildDetailItem('assets/icons/floor.png', customer.floor),
//             _buildDetailItem('assets/images/bed.png', customer.roomNumber),
//             _buildDetailItem('assets/images/location.png', customer.region,
//                 isBlue: true),
//             _buildDetailItem(
//                 'assets/icons/routeIcon.png', customer.routeNumber),
//           ],
//         ),
//         SizedBox(height: 8),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             _buildDetailItem('assets/web/icons/emptyGallonBottleNew.png',
//                 'Weekly: ${customer.weeklyConsumption}'),
//             _buildDetailItem(
//                 'assets/web/icons/price.png', '${customer.bottlePrice} AED'),
//             _buildDetailItem(
//                 'assets/web/icons/customer id.png', customer.customerId),
//           ],
//         ),
//         if (customer.landMark.isNotEmpty)
//           Row(
//             children: [
//               _buildDetailItem('assets/icons/location.png',
//                   'Landmark: ${customer.landMark}'),
//             ],
//           ),
//         if (customer.remark.isNotEmpty)
//           Row(
//             children: [
//               _buildDetailItem(
//                   'assets/web/icons/note.png', 'Note: ${customer.remark}'),
//             ],
//           ),
//       ],
//     );
//   }
//
//   List<Widget> _buildDetailsRow(CustomerDetails customer) {
//     final List<Map<String, dynamic>> details = [
//       {
//         'icon': 'assets/icons/call.png',
//         'text': "${customer.mobilenumber}",
//         'isBlue': false
//       },
//       {
//         'icon': 'assets/web/icons/emptyGallonBottleNew.png',
//         'text': "${customer.weeklyConsumption}",
//         'isBlue': false
//       },
//       {
//         'icon': 'assets/icons/floor.png',
//         'text': "${customer.floor}",
//         'isBlue': false
//       },
//       {
//         'icon': 'assets/images/bed.png',
//         'text': "${customer.roomNumber}",
//         'isBlue': false
//       },
//       {
//         'icon': 'assets/images/location.png',
//         'text': "${customer.region}",
//         'isBlue': true
//       },
//       {
//         'icon': 'assets/icons/routeIcon.png',
//         'text': "${customer.routeNumber}",
//         'isBlue': false
//       },
//       {
//         'icon': 'assets/web/icons/customer id.png',
//         'text': "${customer.customerId}",
//         'isBlue': false
//       },
//       {
//         'icon': 'assets/web/icons/price.png',
//         'text': '${customer.bottlePrice} AED',
//         'isBlue': false
//       },
//     ];
//
//     return details
//         .expand((detail) => [
//               Image.asset(
//                 detail['icon'],
//                 width: 25,
//                 color: detail['isBlue'] ? blue8ED0 : null,
//               ),
//               sizedBoxWT5,
//               Text(detail['text'],
//                   style: GoogleFonts.poppins(
//                     textStyle: TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.w500,
//                       color: detail['isBlue'] ? blue8ED0 : black1111,
//                     ),
//                   )),
//               sizedBoxWT10,
//             ])
//         .toList();
//   }
//
//   List<Widget> _buildHeaderItems(double width) {
//     final List<Map<String, String>> items = [
//       {'icon': 'assets/web/icons/personWithCircle.png', 'text': 'Customer'},
//       {'icon': 'assets/icons/buildingblackicon.png', 'text': 'Building Name'},
//       {'icon': 'assets/icons/call.png', 'text': 'Phone'},
//       {'icon': 'assets/web/icons/emptyGallonBottleNew.png', 'text': 'DSR'},
//       {'icon': 'assets/icons/floor.png', 'text': 'Floor'},
//       {'icon': 'assets/images/bed.png', 'text': 'Room'},
//       {'icon': 'assets/images/location.png', 'text': 'Region'},
//       {'icon': 'assets/icons/routeIcon.png', 'text': 'Route'},
//       {'icon': 'assets/web/icons/mage_building-b.png', 'text': 'Building No'},
//       {'icon': 'assets/web/icons/customer id.png', 'text': 'Customer ID'},
//       {'icon': 'assets/web/icons/price.png', 'text': 'Price'},
//     ];
//
//     return items
//         .expand((item) => [
//               Row(
//                 children: [
//                   Image.asset(item['icon']!, width: 25),
//                   sizedBoxWT5,
//                   Text(item['text']!,
//                       style: GoogleFonts.poppins(
//                           textStyle: GoogleFonts.poppins(
//                               textStyle: TextStyle(
//                                   fontSize: 14, fontWeight: FontWeight.w400)))),
//                   sizedBoxWT5,
//                 ],
//               ),
//             ])
//         .toList();
//   }
// }
//
// class FilterButtons extends StatelessWidget {
//   FilterButtons({
//     Key? key,
//   }) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     // final filterProvider =
//     //     Provider.of<DashboardScreenProviderForAdmin>(context);
//     final dbProvider = Provider.of<AdminProvider>(context);
//     // dbProvider.getCustomers();
//
//     // Get regions from the database provider
//     final regions = [
//       'All',
//       ...dbProvider.regionModelList.map((region) => region.regionName)
//     ];
//
//     return Row(
//       children: regions.map((region) {
//         return Padding(
//           padding: const EdgeInsets.only(right: 8),
//           child: GestureDetector(
//             onTap: () {
//               dbProvider.setSelectedCity(region);
//               dbProvider.updateRegionForAddCustomer(
//                   region); // Remove the if-else condition
//             },
//             child: Container(
//               padding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(30),
//                 border: Border.all(
//                     color: dbProvider.selectedCity == region
//                         ? blue3F9D
//                         : Colors.grey,
//                     width: 1),
//                 color:
//                     dbProvider.selectedCity == region ? blue3F9D : Colors.white,
//               ),
//               child: Center(
//                 child: Row(
//                   children: [
//                     Text(
//                       region,
//                       style: TextStyle(
//                         color: dbProvider.selectedCity == region
//                             ? Colors.white
//                             : Colors.black,
//                       ),
//                     ),
//                     dbProvider.selectedCity == region
//                         ? Container(
//                             margin: EdgeInsets.only(left: 10),
//                             decoration: BoxDecoration(
//                                 color: Colors.white24,
//                                 borderRadius: BorderRadius.circular(15)),
//                             padding: EdgeInsets.symmetric(
//                                 vertical: 3, horizontal: 8),
//                             child: Center(
//                               child: Text(
//                                 dbProvider.customersCount.toString(),
//                                 style: TextStyle(color: Colors.white),
//                               ),
//                             ),
//                           )
//                         : SizedBox()
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         );
//       }).toList(),
//     );
//   }
// }
//
// Widget buildTextField(
//     String label, String hint, double? width, double? height, int? maxline) {
//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       Padding(
//         padding: const EdgeInsets.only(left: 8.0),
//         child: Text(
//           label,
//           style: TextStyle(fontSize: 12, color: Colors.grey[600]),
//         ),
//       ),
//       SizedBox(
//         height: 1,
//       ),
//       Container(
//         width: width ?? double.infinity,
//         margin: EdgeInsets.symmetric(horizontal: 4),
//         padding: EdgeInsets.all(8),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(14),
//         ),
//         child: SizedBox(
//           height: height ?? 30,
//           child: TextField(
//             maxLines: maxline ?? 1,
//             decoration: InputDecoration(
//               contentPadding: EdgeInsets.only(left: 0),
//               hintText: hint,
//               border: OutlineInputBorder(borderSide: BorderSide.none),
//             ),
//             onChanged: (text) {
//               // Handle the text input
//               print('Input: $text');
//             },
//           ),
//         ),
//       ),
//     ],
//   );
// }
