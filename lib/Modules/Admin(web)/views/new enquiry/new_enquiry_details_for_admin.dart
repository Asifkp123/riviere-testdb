import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/fontWeights.dart';
import '../../../Sales Executive/models/EnquiryModel.dart';
import '../../controllers/admin_controllers.dart';

class NewEnquiryDetailsForAdmin extends StatelessWidget {
  final EnquiryModel enquiry;
   NewEnquiryDetailsForAdmin({super.key,required this.enquiry});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Padding(
        padding: const EdgeInsets.all(8),
        child: Consumer<AdminProvider>(
          builder: (context, controller, child) {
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
                child: Column(
                  children: [
                    _buildHeader(width, context),
                    sizedBoxHT20,
                    _buildCustomerDetailsCard(context, controller.isExpanded,enquiry),
                  ],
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
      ],
    );
  }

  Widget _buildCustomerDetailsCard(BuildContext context, bool isExpanded,EnquiryModel enquiry) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildCustomerInfoGrid(isExpanded,enquiry),
          if (isExpanded)
            _buildInfoItem(
              label: 'Remarks',
              value:
                  'Business customer - deliver during office hours (10 AM - 4 PM)',
            ),
          sizedBoxHT10,
          _buildViewToggleButton(),
          sizedBoxHT10,
        ],
      ),
    );
  }

  Widget _buildCustomerInfoGrid(bool isExpanded,EnquiryModel enquiry) {
    final List<Widget> column1BaseItems = [
      _buildInfoItem(
          label: 'Customer Status',
          value: 'Active',
          valueColor: greenCB00,
          valueWeight: wt700),
      _buildInfoItem(label: 'Phone Number 1', value: enquiry.customerPhone),
      _buildInfoItem(label: 'Phone Number 4', value:enquiry.whatsappNumber),
    ];

    final List<Widget> column1ExpandedItems = [
      _buildInfoItem(label: 'Customer ID', value: enquiry.customerId),
      _buildInfoItem(label: 'Email', value: enquiry.email),
      _buildInfoItem(label: 'Street Name', value: enquiry.street),
      _buildInfoItem(label: 'Sales Executive', value: enquiry.salesexecutive??"-"),
      _buildInfoItem(label: 'Building Number', value: enquiry.buildingNumber),
      _buildInfoItem(label: 'Previous Supplier', value: 'Rainbow Water LLC'),
    ];

    final List<Widget> column2BaseItems = [
      _buildInfoItem(
          label: 'Weekly Average Consumption',
          value: '14',
          valueColor: blue8ED0,
          valueWeight: wt700),
      _buildInfoItem(label: 'Phone Number 2', value: enquiry.customerPhone),
      _buildInfoItem(label: 'WhatsApp Number', value: enquiry.whatsappNumber),
    ];

    final List<Widget> column2ExpandedItems = [
      _buildInfoItem(label: 'Service Day', value: enquiry.serviceDay),
      _buildInfoItem(label: 'Region', value: enquiry.region),
      _buildInfoItem(label: 'Main Road', value:enquiry.road),
      _buildInfoItem(label: 'Salesman', value: enquiry.salesman??"-"),
      _buildInfoItem(label: 'Floor', value: enquiry.floor),
      _buildInfoItem(label: 'Previous Weekly Consumption', value: '5'),
    ];

    final List<Widget> column3BaseItems = [
      _buildInfoItem(
          label: 'Customer Price',
          value: '${enquiry.customerPrice} AED',
          valueColor: blue3F9D,
          valueWeight: wt700),
      _buildInfoItem(label: 'Phone Number 3', value: '+054 839 2339'),
      _buildInfoItem(label: 'Joined Date', value: '12-02-2022'),
    ];

    final List<Widget> column3ExpandedItems = [
      _buildInfoItem(label: 'Next Service Date', value:enquiry.serviceDay),
      _buildInfoItem(label: 'Location', value:enquiry.location, valueColor: black1111),
      _buildInfoItem(label: 'Landmark', value: enquiry.landmark),
      _buildInfoItem(label: 'Building Name', value: enquiry.buildingName),
      _buildInfoItem(label: 'Room Number', value: enquiry.roomNumber),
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
