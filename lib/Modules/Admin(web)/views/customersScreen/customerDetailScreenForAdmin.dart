import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/models/adminModels.dart';
import 'package:riviere/Modules/Admin(web)/views/customersScreen/addCustomerScreen.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/fontWeights.dart';
import '../../controllers/admin_controllers.dart';

class CustomerDetailsForAdmin extends StatelessWidget {
  String adminName;
  String adminPhone;
   CustomerDetailsForAdmin({super.key, this.customer,required this.adminName,required this.adminPhone});
  final CustomerDetails? customer;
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
                    _buildCustomerDetailsCard(context, controller.isExpanded),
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
        Row(
          children: [
            InkWell(
                onTap: () {
                  provider.backToPreviousScreen();
                },
                child: Icon(Icons.arrow_back_ios_new, size: 22)),
            sizedBoxWT5,
            Text_Widget(text: 'Customer Details', fontSize: 22),
          ],
        ),
        Spacer(),
        Row(
          children: [
            ElevatedButton(
              onPressed: () {
                // Navigator.push(
                //   context,
                //   MaterialPageRoute(
                //     builder: (context) => AddCustomerScreen(
                //       existingCustomer: customer,adminName:adminName ,adminPhone:adminPhone ,
                //       isEditing: true,
                //     ),
                //   ),
                // );
              },
              child: Text('Edit'),
            ),
            sizedBoxWT10,
            ElevatedButton(
              onPressed: () => _showDeleteConfirmation(context),
              child: Text('Delete'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCustomerDetailsCard(BuildContext context, bool isExpanded) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildCustomerInfoGrid(isExpanded),
          if (isExpanded)
            _buildInfoItem(
              label: 'Remarks',
              value: customer!.remark.isEmpty ? 'No remarks' : customer!.remark,
            ),
          sizedBoxHT10,
          _buildViewToggleButton(),
          sizedBoxHT10,
        ],
      ),
    );
  }

  Widget _buildCustomerInfoGrid(bool isExpanded) {
    final List<Widget> column1BaseItems = [
      _buildInfoItem(
          label: 'Customer Status',
          value: customer!.status,
          valueColor: greenCB00,
          valueWeight: wt700),
      _buildInfoItem(
        label: 'Phone Number 1',
        value: customer!.mobileNumbers.isNotEmpty
            ? customer!.mobileNumbers[0]
            : (customer!.mobilenumber.isNotEmpty ? customer!.mobilenumber : 'N/A'),
      ),

      _buildInfoItem(
        label: 'Phone Number 4',
        value: customer!.mobileNumbers.length > 3 ? customer!.mobileNumbers[3] : 'N/A',
      ),
    ];

    final List<Widget> column1ExpandedItems = [
      _buildInfoItem(label: 'Customer ID', value: "${customer!.customerId}"),
      _buildInfoItem(label: 'Email', value: customer!.email),
      _buildInfoItem(label: 'Street Name', value: customer!.streetName),
      _buildInfoItem(label: 'Enquiry By', value: customer!.addedAdminType),
      _buildInfoItem(
          label: 'Building Number', value: customer!.buildingNumber.toString()),
      _buildInfoItem(
          label: 'Previous Supplier', value: customer!.currentSupplier),
    ];

    final List<Widget> column2BaseItems = [
      _buildInfoItem(
          label: 'Weekly Average Consumption',
          value: customer!.weeklyConsumption.toString(),
          valueColor: blue8ED0,
          valueWeight: wt700),
      _buildInfoItem(
        label: 'Phone Number 2',
        value: customer!.mobileNumbers.length > 1 ? customer!.mobileNumbers[1] : 'N/A',
      ),

      _buildInfoItem(
        label: 'WhatsApp Number',
        value: customer!.whatsappNumber.isNotEmpty
            ? customer!.whatsappNumber.join(', ')
            : 'N/A',
      ),
    ];

    final List<Widget> column2ExpandedItems = [
      _buildInfoItem(label: 'Service Day', value: customer!.serviceDay.join(', ')),
      _buildInfoItem(label: 'Region', value: customer!.region),
      _buildInfoItem(label: 'Main Road', value: customer!.mainRoad),
      _buildInfoItem(label: 'Salesman', value: 'Not Set'),
      _buildInfoItem(label: 'Floor', value: customer!.floor),
      _buildInfoItem(
          label: 'Previous Weekly Consumption',
          value: customer!.currentWeeklyConsumption.toString()),
    ];

    final List<Widget> column3BaseItems = [
      _buildInfoItem(
          label: 'Customer Price',
          value: '${customer!.bottlePrice.toStringAsFixed(2)} AED',
          valueColor: blue3F9D,
          valueWeight: wt700),
      _buildInfoItem(
        label: 'Phone Number 3',
        value: customer!.mobileNumbers.length > 2 ? customer!.mobileNumbers[2] : 'N/A',
      ),

      _buildInfoItem(
          label: 'Joined Date', value: customer!.addedDate.toString()),
    ];

    final List<Widget> column3ExpandedItems = [
      // _buildInfoItem(label: 'Next Service Date', value: 'Not Set'),
      _buildInfoItem(
          label: 'Location', value: customer!.location, valueColor: black1111),
      _buildInfoItem(label: 'Landmark', value: customer!.landMark),
      _buildInfoItem(label: 'Building Name', value: customer!.buildingName),
      _buildInfoItem(label: 'Room Number', value: customer!.roomNumber),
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
                  text: controller.isExpanded ? 'View Less' : 'View Morssse',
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

  void _showDeleteConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        DashboardScreenProviderForAdmin dashboardProvider =
            DashboardScreenProviderForAdmin();

        return AlertDialog(
          title: Text('Delete Customer'),
          content: Text('Are you sure you want to delete this customer?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancel'),
            ),
            TextButton(
              style: TextButton.styleFrom(
                foregroundColor: Colors.red,
              ),
              onPressed: () async {
                try {
                  final provider =
                      Provider.of<AdminProvider>(context, listen: false);
                  final dashboardProvider =
                      Provider.of<DashboardScreenProviderForAdmin>(context,
                          listen: false);
                  await provider.deleteCustomer(customer!.customerId);
                  Navigator.pop(context); // Close dialog
                  dashboardProvider
                      .backToPreviousScreen(); // Return to customer list
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Customer deleted successfully')),
                  );
                } catch (e) {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Error deleting customer: $e')),
                  );
                }
              },
              child: Text('Delete'),
            ),
          ],
        );
      },
    );
  }
}
