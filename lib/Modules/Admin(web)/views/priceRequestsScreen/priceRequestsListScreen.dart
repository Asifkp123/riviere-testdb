import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/report_section_widgets.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Customer Care (Web)/Controllers/CustomerCareWebMainProvider.dart';
import '../../../Customer Care Manager(web)/widgets/widget_for_customer_care_manager.dart';
import '../../../SalesManager/Widgets/custom_autocomplete_search.dart';
import '../../controllers/admin_controllers.dart';
import '../../controllers/admin_web_controller.dart';
import '../../widgets/custom_dropdown_widget.dart';


class PriceRequestListScreen extends StatelessWidget {
  PriceRequestListScreen({super.key});

  final List<String> statuses = ['Pending', 'Approved', 'Rejected'];

  @override
  Widget build(BuildContext context) {
    final adminController = Provider.of<AdminWebProvider>(context);
    final selectedCategory = Provider.of<AdminWebProvider>(context);
    final dateProvider = Provider.of<AdminProvider>(context);

    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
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
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text_Widget(
                        text: 'Price Requests',
                        fontSize: 22,
                        fontweight: wt500,
                        color: black1111,
                      ),
                      sizedBoxHT10,
                      Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                          width: 310,
                          height: 50,
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            border: Border.all(color: grey9B9B),
                            borderRadius: BorderRadius.circular(30),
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
                          ),
                          child: TextField(
                            // controller: adminController.searchController,
                            // onChanged: (value) {
                            //   adminController.searchEnquiries(value); // Call search function on text change
                            // },
                            // textAlign: TextAlign.start,
                            // textAlignVertical: TextAlignVertical.center,
                            decoration: InputDecoration(
                              contentPadding: const EdgeInsets.symmetric(
                                  vertical: 15),
                              hintText: "Search here",
                              hintStyle: TextStyle(
                                  color: grey5454,
                                  fontSize: 16,
                                  fontWeight: wt400),
                              border: InputBorder.none,
                              prefixIcon: const Icon(Icons.search,
                                  color: black1111),
                            ),
                          ),
                        ),
                        sizedBoxWT10,
                        SizedBox(
                          width: 210,
                          height: 50,
                          child: CustomDropdownWidget(
                            title: '',
                            showTitle: false,
                            borderColor: grey9B9B,
                            borderRadius: 30,
                            width: 250,
                            label: 'Select Region',
                            textColor: grey5454,
                            fontSize: 16,
                            fontWeight: wt400,
                            selectedValue: adminController
                                .selectedCityRegion,
                            onChanged: (val) async {
                              selectedCategory
                                  .setSelectedCity(val!);
                            },
                            items: dateProvider.regionsList
                                .map((e) => e.regionName ?? '')
                                .toList(),
                            showShadow: true,
                          ),
                        ),
                        sizedBoxWT10,
                        Consumer2<AdminWebProvider,
                            AdminProvider>(
                            builder:
                                (context1, adWebPro, adPro, _) {
                              return SizedBox(
                                width: 210,
                                height: 50, // Adjust width as needed
                                child: CustomAutocompleteForRoute(
                                  controller:
                                  adWebPro.routeController,
                                  key: ValueKey(
                                      adWebPro.selectedCityRegion),
                                  showTitle: false,
                                  title: "",
                                  hintText: "Select Routes",
                                  hintTextSize: 16,
                                  options: adPro.getRoutesByRegion(
                                      context,
                                      adWebPro.selectedCityRegion),
                                  onSelected: (String? selection) {
                                    if (selection != null) {
                                      adWebPro.setSelectedRoute(
                                          selection);
                                      print(
                                          'Selected Route: $selection');
                                    }
                                  },
                                  onChanged: (value) {
                                    if (value.isEmpty) {
                                      adWebPro.setSelectedRoute('');
                                      adWebPro.routeController
                                          .clear();
                                      print('Route cleared');
                                    }
                                  },
                                  borderRadius: 30,
                                  borderColor: grey9B9B,
                                  showShadow: true,
                                ),
                              );
                            }),

                                    ],
                                  ),
                      sizedBoxHT5,
                      Row(
                        children: [
                          Consumer2<AdminWebProvider,
                              AdminProvider>(
                              builder:
                                  (context1, adWebPro, adPro, _) {
                              return SizedBox(
                                width: 180,
                                child: CustomAutocompleteReportExample(
                                  initialValue: adPro.selectedValueforreport,
                                ),
                              );
                            }
                          ),
                          sizedBoxWT10,
                          Consumer<AdminProvider>(
                              builder: (context,adPro,_) {
                                return Consumer<CustomerCareWebMainProvider>(
                                    builder: (context,custCare,_) {
                                      return SizedBox(
                                         width: context.width/4.5,
                                          child: Container(
                                            // width: context.width/3.5,
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(30),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: Colors.grey.withOpacity(0.5),
                                                  spreadRadius: 1,
                                                  blurRadius: 2,
                                                  offset: const Offset(0, 1),
                                                ),
                                              ],
                                            ),
                                            child: buildProductDropdownField(
                                              'Products',
                                              custCare.allProductNames,
                                              custCare.selectedProductName,
                                                  (value) {
                                                custCare.selectedProductName.value = value;
                                              },
                                              110, // Width
                                              40, // Height
                                              14, // Font size
                                              16, // Icon size
                                            ),
                                          ));
                                    }
                                );
                              }
                          ),
                        ],
                      ),
                    ],
                  ),
          ),
          sizedBoxHT20,

          // Tabs
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Consumer<AdminProvider>(
              builder: (context, adminPro, child) {
                final selectedStatus = adminPro.selectedPriceRequestStatus;
                return Row(
                  children: statuses.map((status) {
                    bool isSelected = selectedStatus == status;
                    return GestureDetector(
                      onTap: () {
                        adminPro.setSelectedPriceRequestStatus(status);
                      },
                      child: Container(
                        margin: const EdgeInsets.only(right: 15),
                        height: 41,
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        decoration: BoxDecoration(
                          color: isSelected ? blue3F9D : whiteF3F3,
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(
                            color: isSelected ? blue3F9D : Colors.transparent,
                            width: 1,
                          ),
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0x1A000000),
                              offset: Offset(0, 4),
                              blurRadius: 10,
                              spreadRadius: -2,
                            ),
                          ],
                        ),
                        child: Center(
                          child: Text(
                            status,
                            style: TextStyle(
                              color: isSelected ? whiteFFFF : black0000,
                              fontWeight: FontWeight.w400,
                              fontSize: 15,
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                );
              },
            ),
          ),
          sizedBoxHT20,

          // List Body
          Expanded(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                // border: Border.all(color: greyEBEB),
              ),
              child: Consumer<AdminProvider>(
                builder: (context, adminPro, child) {
                  final selectedStatus = adminPro.selectedPriceRequestStatus;
                  return ListView.separated(
                    itemCount: 5, // Placeholder count
                    separatorBuilder: (context, index){
                      return sizedBoxHT15;
                    },
                    itemBuilder: (context, index) {
                      return Container(
                        padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 12),
                        decoration: BoxDecoration(
                          color: clFFFFFF,
                          // boxShadow: [
                          //   BoxShadow(
                          //     color: cl000000.withOpacity(0.02),
                          //     offset: const Offset(0, 2),
                          //     blurRadius: 5,
                          //     spreadRadius: 12,
                          //   )
                          // ],
                          border: Border.all(color: greyEBEB),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Image.asset('assets/icons/personWithCircle.png',
                                    width: MediaQuery.of(context).size.width / 67.36),
                                sizedBoxWT10,
                                 Text('Francis',
                                    style: GoogleFonts.poppins(
                                        textStyle: const TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.w500,
                                            color: black0000))),
                              ],
                            ),
                            sizedBoxHT5,
                            Align(
                              alignment: AlignmentGeometry.centerLeft,
                              child: Text('ID: CT3435453423434',
                                  style: GoogleFonts.poppins(
                                      textStyle: const TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                          color: black0000))),
                            ),

                            sizedBoxHT5,
                            Align(
                              alignment: AlignmentGeometry.centerLeft,
                              child: Text('Phone: 574636220',
                                  style: GoogleFonts.poppins(
                                      textStyle: const TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                          color: black0000))),
                            ),
                            sizedBoxHT5,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Building Name: Test Building Name',
                                    style: GoogleFonts.poppins(
                                        textStyle: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500,
                                            color: black0000))),

                                Text('Building Number: 123456',
                                    style: GoogleFonts.poppins(
                                        textStyle: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500,
                                            color: black0000))),
                              ],
                            ),
                            sizedBoxHT5,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text('Floor: 001',
                                    style: GoogleFonts.poppins(
                                        textStyle: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500,
                                            color: black0000))),
                                sizedBoxWT10,
                                Text('Room: 122',
                                    style: GoogleFonts.poppins(
                                        textStyle: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500,
                                            color: black0000))),
                              ],
                            ),
                            sizedBoxHT5,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Added Staff: SalesMan',
                                    style: GoogleFonts.poppins(
                                        textStyle: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500,
                                            color: black0000))),

                                Text('Added Date: 12,11,2024',
                                    style: GoogleFonts.poppins(
                                        textStyle: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500,
                                            color: black0000))),
                              ],
                            ),

                            sizedBoxHT5,
                            // const Divider(color: greyEBEB),
                            sizedBoxHT5,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  flex: 3,
                                  child: Text('Product Name',
                                      style: GoogleFonts.poppins(
                                          textStyle: const TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w600,
                                              color: black0000))),
                                ),
                                Expanded(
                                  flex: 1,
                                  child: Text('Qty',
                                      textAlign: TextAlign.center,
                                      style: GoogleFonts.poppins(
                                          textStyle: const TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w600,
                                              color: black0000))),
                                ),
                                Expanded(
                                  flex: 1,
                                  child: Text('Price',
                                      textAlign: TextAlign.right,
                                      style: GoogleFonts.poppins(
                                          textStyle: const TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w600,
                                              color: black0000))),
                                ),
                              ],
                            ),
                            sizedBoxHT5,
                            ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: 2, // Dummy count
                              itemBuilder: (context, productIndex) {
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 8.0),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        flex: 3,
                                        child: Text('5 Gallon Water Bottle',
                                            style: GoogleFonts.poppins(
                                                textStyle: const TextStyle(
                                                    fontSize: 13,
                                                    fontWeight: FontWeight.w500,
                                                    color: grey5454))),
                                      ),
                                      Expanded(
                                        flex: 1,
                                        child: Text('${productIndex + 1}',
                                            textAlign: TextAlign.center,
                                            style: GoogleFonts.poppins(
                                                textStyle: const TextStyle(
                                                    fontSize: 13,
                                                    fontWeight: FontWeight.w500,
                                                    color: grey5454))),
                                      ),
                                      Expanded(
                                        flex: 1,
                                        child: selectedStatus == 'Pending'
                                            ? Container(
                                                height: 30,
                                                padding: const EdgeInsets.only(left: 8),
                                                decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(12),
                                                  border: Border.all(color: greyB2B2,width: 1)
                                                ),
                                                child: TextFormField(
                                                  initialValue: '10.00',
                                                  keyboardType: TextInputType.number,
                                                  textAlign: TextAlign.right,
                                                  style: GoogleFonts.poppins(
                                                      textStyle: const TextStyle(
                                                          fontSize: 13,
                                                          fontWeight: FontWeight.w500,
                                                          color: grey5454)),
                                                  decoration: const InputDecoration(
                                                    contentPadding: EdgeInsets.only(bottom: 12),
                                                    border: UnderlineInputBorder(
                                                        borderSide: BorderSide.none),
                                                    enabledBorder: UnderlineInputBorder(
                                                        borderSide: BorderSide.none),
                                                    focusedBorder: UnderlineInputBorder(
                                                        borderSide: BorderSide.none),
                                                  ),
                                                ),
                                              )
                                            : Text('10.00',
                                                textAlign: TextAlign.right,
                                                style: GoogleFonts.poppins(
                                                    textStyle: const TextStyle(
                                                        fontSize: 13,
                                                        fontWeight: FontWeight.w500,
                                                        color: grey5454))),
                                      ),

                                    ],
                                  ),
                                );
                              },
                            ),
                            if (selectedStatus == 'Pending') ...[
                              sizedBoxHT10,
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  InkWell(
                                    onTap: () {},
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 20, vertical: 8),
                                      decoration: BoxDecoration(
                                        color: whiteFFFF,
                                        border: Border.all(color: Colors.red),
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Text(
                                        'Reject',
                                        style: GoogleFonts.poppins(
                                          textStyle: const TextStyle(
                                            color: Colors.red,
                                            fontWeight: FontWeight.w500,
                                            fontSize: 13,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  sizedBoxWT10,
                                  InkWell(
                                    onTap: () {},
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 20, vertical: 8),
                                      decoration: BoxDecoration(
                                        color: green34C7,
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Text(
                                        'Approve',
                                        style: GoogleFonts.poppins(
                                          textStyle: const TextStyle(
                                            color: whiteFFFF,
                                            fontWeight: FontWeight.w500,
                                            fontSize: 13,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ],
                        ),


                      );
                    },
                  );
                },
              ),
            ),
          ),
          sizedBoxHT20,
        ],
      ),
    );
  }
}
