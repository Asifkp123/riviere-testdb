import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/fontWeights.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../Sales Executive/models/EnquiryModel.dart';
import '../../controllers/admin_controllers.dart';
import '../../controllers/admin_web_controller.dart';
import 'editEnquiryScreen.dart';

class NewEnquiryDetailsForAdmin extends StatelessWidget {
  String addedBy;
  final AdminEnquiryModel enquiry;
   NewEnquiryDetailsForAdmin({super.key,required this.enquiry,required this.addedBy});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Padding(
        padding: const EdgeInsets.all(8),
        child: Consumer<AdminWebProvider>(
          builder: (context, adWebPro, child) {
            return Container(
              decoration: const BoxDecoration(
                color: whiteFFFF,
                boxShadow: [
                  BoxShadow(
                    color: Color(0x1F000000),
                    offset: Offset(1, 4),
                    blurRadius: 15,
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: adWebPro.isLoadingEnquiry
                    ? Column(
                        children: [
                          _buildHeader(width, context),
                          const Expanded(
                            child: Center(
                              child: CircularProgressIndicator(),
                            ),
                          ),
                        ],
                      )
                    : Consumer<AdminProvider>(
                        builder: (context, adPro, _) {
                          return Column(
                            children: [
                              _buildHeader(width, context),
                              sizedBoxHT20,
                              _buildCustomerDetailsCard(
                                  context, adPro.isExpanded, enquiry, adWebPro),
                            ],
                          );
                        },
                      ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeader(double width, BuildContext context) {
    final provider = Provider.of<DashboardScreenProviderForAdmin>(context);
    return Row(
      children: [
        InkWell(
            onTap: () {
              provider.backToPreviousScreen();
            },
            child: Icon(Icons.arrow_back_ios_new, size: width / 53.33)),
        sizedBoxWT5,
        Text_Widget(text: 'New Enquiry', fontSize: width / 58.18),
        Spacer(),
        Consumer<AdminProvider>(
          builder: (context,adPro,_) {
            if (!adPro.hasPermission('new_enquiry', 'edit')) {
              return const SizedBox.shrink();
            }
            return InkWell(
              onTap: (){
                final databaseProvider = Provider.of<AdminWebProvider>(context, listen: false);

                 callNext(EditEnquiryScreen(adminName:addedBy,isEditing:true,existingEnquiry: enquiry,), context);
                adPro.fetchSuppliers(enquiry.region);
                 databaseProvider.fetchAndAssignEnquiryData(enquiry.enquiryId);
                 databaseProvider.getRoutesByRegionCCForRoute(context,databaseProvider.selectedBuildingRegion);
                 databaseProvider.getLocationByRoutesCC(context,databaseProvider.routeController.text);
                 databaseProvider.getBuldingNameByLocationCCForNew(databaseProvider.selectedBuildingRegion, databaseProvider.routeController.text, databaseProvider.locationController.text);

              },
              child: Container(
                height: 50,
                // width: 200,
                padding: EdgeInsets.symmetric(
                    horizontal:
                    MediaQuery
                        .of(context)
                        .size
                        .width / 106.6),
                decoration: BoxDecoration(
                  color: blue3F9D,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0xFF333333),
                      offset: Offset(0, 4),
                      blurRadius: 10,
                      spreadRadius: -2,
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.edit,color: Colors.white,),
                    SizedBox(
                        width: MediaQuery
                            .of(context)
                            .size
                            .width /
                            300),
                    Text_Widget(
                      text: "Edit",
                      fontSize: 18,
                      fontweight: wt500,
                      color: whiteFFFF,
                    ),
                  ],
                ),
              ),
            );
          }
        ),
      ],
    );
  }

  Widget _buildCustomerDetailsCard(BuildContext context, bool isExpanded,AdminEnquiryModel enquiry,AdminWebProvider pro) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildCustomerInfoGrid(isExpanded,enquiry,pro),
          if (isExpanded)
            _buildInfoItem(
              label: 'Remarks',
              value:
               displayValue( pro.remarkController.text)  ,
            ),
          sizedBoxHT10,
          _buildViewToggleButton(),
          sizedBoxHT10,
        ],
      ),
    );
  }

  Widget _buildCustomerInfoGrid(bool isExpanded, AdminEnquiryModel enquiry,AdminWebProvider pro) {

    final List<String> phoneNumbers =pro.customerPhoneList;
    final List<Widget> column1BaseItems = [
      _buildInfoItem(
          label: 'Customer Name',
          value: displayValue(pro.enqcustomerNameController.text),
          valueColor: blue3F9D,
          valueWeight: wt700),
      phoneNumbers.length > 0
          ? _buildInfoItem(label: 'Phone Number 1', value: phoneNumbers[0])
          : const SizedBox(),
      phoneNumbers.length > 3
          ? _buildInfoItem(label: 'Phone Number 4', value: phoneNumbers[3])
          : const SizedBox(),
    ];

    final List<Widget> column1ExpandedItems = [
      _buildInfoItem(label: 'Required Bottles', value:displayValue(pro.requiredBottlesController.text) ),
      Consumer<AdminWebProvider>(
        builder: (context,pros,child) {
          print("Email value: ${pros.emailController.text}");
          return _buildInfoItem(label: 'Email', value:displayValue(pros.emailController.text) );
        }
      ),
      _buildInfoItem(label: 'Street Name',value:displayValue(pro.streetNameController.text) ),
      _buildInfoItem(label: 'Building Number', value: displayValue(pro.buildingNamesController.text)),
      _buildInfoItem(label: 'Previous Supplier', value: displayValue(pro.currentSupplierController.text)),
      enquiry.addedType=='salesman'?_buildInfoItem(label: 'Salesman', value:displayValue(enquiry.salesman)):
      enquiry.addedType=='sales executive'?_buildInfoItem(label: 'Sales Executive', value:displayValue(enquiry.salesexecutive)):SizedBox(),

    ];

    final List<Widget> column2BaseItems = [
      _buildInfoItem(
          label: 'Customer Price',
          value: '${pro.customerPriceController.text} AED',
          valueColor: blue3F9D,
          valueWeight: wt700),
      phoneNumbers.length > 1
          ? _buildInfoItem(label: 'Phone Number 2', value: phoneNumbers[1])
          : const SizedBox(),
      _buildInfoItem(label: 'WhatsApp Number', value: displayValue(pro.whatsappNumberController.text)),
    ];

    final List<Widget> column2ExpandedItems = [
      _buildInfoItem(label: 'Service Day', value:  displayValue(pro.serviceDayController.text)),
      _buildInfoItem(label: 'Region', value:displayValue(pro.regionController.text) ),
      _buildInfoItem(label: 'Main Road', value:displayValue(pro.mainRoadController.text) ),
      _buildInfoItem(label: 'Previous Weekly Consumption', value: enquiry.previousWeeklyConsumption.toString()),
      _buildInfoItem(label: 'Previous Price', value: enquiry.previousPrice.toString()),
      _buildInfoItem(label: 'Floor', value: displayValue(enquiry.floor)),

    ];

    final List<Widget> column3BaseItems = [
      _buildInfoItem(
          label: 'Customer type',
          value: enquiry.customerCategory,
          valueColor: blue3F9D,
          valueWeight: wt700),
      phoneNumbers.length > 2
          ? _buildInfoItem(label: 'Phone Number 3', value: phoneNumbers[2])
          : const SizedBox(),
      // _buildInfoItem(label: 'Joined Date', value: '12-02-2022'),
      _buildInfoItem(label: 'Location', value: displayValue(pro.locationController.text), valueColor: black1111),

    ];

    final List<Widget> column3ExpandedItems = [
      // _buildInfoItem(label: 'Next Service Date', value: displayValue(pro.serviceDayController.text)),
      // _buildInfoItem(label: 'Location', value: displayValue(pro.locationController.text), valueColor: black1111),
      _buildInfoItem(label: 'Landmark', value: displayValue(pro.landmarkController.text)),
      _buildInfoItem(label: 'Building Name', value: displayValue(pro.buildingNamesController.text)),
      _buildInfoItem(label: 'Room Numbers', value: displayValue(pro.roomNumberController.text)),
      _buildInfoItem(label: 'Added By', value: displayValue(enquiry.addedBy)),
      _buildInfoItem(label: 'Added Date', value: enquiry.enquiryDate != null ? outputDateFormat.format(enquiry.enquiryDate!) : "-"),
      enquiry.customerCategory=="Watchman"? _buildInfoItem(label: 'Foc', value: pro.focBottlesController.text.isEmpty?"0":displayValue(pro.focBottlesController.text)):SizedBox(),
          enquiry.creditCustomer.toUpperCase()=="YES"? _buildInfoItem(label: 'Credit Customer', value: displayValue(enquiry.creditCustomer)):SizedBox(),
      enquiry.creditCustomer.toUpperCase()=="YES"? _buildInfoItem(label: 'Payment Mode', value: displayValue(enquiry.paymentMode)):SizedBox(),
      enquiry.creditCustomer.toUpperCase()=="YES"? _buildInfoItem(label: 'Payment Term', value: displayValue(enquiry.paymentTerm)):SizedBox(),
      enquiry.creditCustomer.toUpperCase()=="YES"? _buildInfoItem(label: 'Credit Limit', value: displayValue(enquiry.creditLimit)):SizedBox(),
    ];



    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
            child: _buildInfoColumn(
                column1BaseItems, isExpanded ? column1ExpandedItems : [])),
        sizedBoxWT20,
        Expanded(
            child: _buildInfoColumn(
                column2BaseItems, isExpanded ? column2ExpandedItems : [])),
        sizedBoxWT20,
        Expanded(
            child: _buildInfoColumn(
                column3BaseItems, isExpanded ? column3ExpandedItems : [])),
      ],
    );
  }

  Widget _buildInfoColumn(List<Widget> baseItems, List<Widget> expandedItems) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        ...baseItems,
        if (expandedItems.isNotEmpty) ...[
          sizedBoxHT10,
          ...expandedItems,
        ],
      ],
    );
  }

  Widget _buildViewToggleButton() {
    return Consumer<AdminProvider>(
      builder: (context, controller, child) {
        return GestureDetector(
          onTap: controller.toggleExpansion,
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 7),
            decoration: const BoxDecoration(
              color: whiteF4F4,
              borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(16),
                  bottomRight: Radius.circular(16)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  controller.isExpanded
                      ? 'assets/icons/compactModeIcon.png'
                      : 'assets/icons/ExpandModeIcon.png',
                  color: blue3F9D,
                  scale: 3.5,
                ),
                sizedBoxWT5,
                Text_Widget(
                  text: controller.isExpanded ? 'View Less' : 'View More',
                  fontSize: 16,
                  fontweight: wt400,
                  color: blue3F9D,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildInfoItem({
    required String label,
    required String value,
    Color? labelColor,
    Color? valueColor,
    FontWeight? labelWeight,
    FontWeight? valueWeight,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text_Widget(
            text: label,
            fontSize: 12,
            fontweight: labelWeight ?? wt400,
            color: labelColor ?? grey9B9B,
          ),
          Text_Widget(
            text: value,
            fontSize: 14,
            fontweight: valueWeight ?? wt400,
            color: valueColor ?? black1111,
          ),
        ],
      ),
    );
  }
}
String displayValue(String? value) {
  return value?.trim().isNotEmpty == true ? value! : '-';
}
