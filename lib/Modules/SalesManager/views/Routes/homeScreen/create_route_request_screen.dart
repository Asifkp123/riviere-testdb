import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/controllers/Route_Controllers.dart';
import 'package:riviere/Modules/SalesManager/views/Routes/homeScreen/create_route.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../Customers/widgets/CustomCustomersTabBar.dart';

class CreateRouteRequestScreen extends StatelessWidget {
  const CreateRouteRequestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: const Appbar_Widget(
        title: 'Create Route',
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Consumer<RouteProvider>(
          builder: (context, routeProvider, child) {
            return Column(
              children: [
                CustomCustomerTabBar(
                  categories: const ["Requests", "Approved"],
                  selectedCategory: routeProvider.selectedRouteCategory,
                  onCategorySelected: routeProvider.setRouteCategory,
                  onTabIndexChanged: (_) => routeProvider.setPageIndex,
                ),
                const SizedBox(height: 20),
                _buildRouteContent(routeProvider.selectedRouteCategory),

              ],
            );
          },
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
        child: PrimaryButton_Widget(text: 'Create Route', onPressed: (){
            callNext(CreateRoute(), context);
        }),
      ),
    );
  }

  Widget _buildRouteContent(String category) {
    return switch (category) {
      "Requests" => _buildRouteList(_getRequestRoutes(), category: category),
      "Approved" => _buildRouteList(_getApprovedRoutes(), category: category),
      _ => const Center(child: Text("No Data Available")),
    };
  }

  Widget _buildRouteList(List<Map<String, String>> routes, {required String category}) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: routes.length,
      separatorBuilder: (context, index) => const SizedBox(height: 16),
      itemBuilder: (context, index) {
        return _buildRouteCard(routes[index], category: category);
      },
    );
  }

  Widget _buildRouteCard(Map<String, String> route, {required String category}) {
    return Container(
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(16),
      child: _buildRouteDetails(route, category: category),
    );
  }

  Widget _buildRouteDetails(Map<String, String> route, {required String category}) {
    return Column(
      children: _buildDetailRows(route, category: category),
    );
  }

  List<Widget> _buildDetailRows(Map<String, String> route, {required String category}) {
    final detailKeys = category == "Requests"
        ? ['Route', 'Service Day', 'Buildings', 'Request Date'] // Exclude "Approved Date"
        : ['Route', 'Service Day', 'Buildings', 'Request Date', 'Approved Date']; // Include "Approved Date"

    return detailKeys.map((label) {
      final value = route[label.replaceAll(' ', '').toLowerCase()] ?? 'N/A';
      return _buildDetailRow(label, value);
    }).toList();
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          Expanded(
            child: Text_Widget(
              text: label,
              fontSize: font14,
              fontweight: wt400,
              color: black0000,
            ),
          ),
          Text_Widget(
            text: ':',
            fontSize: font14,
            fontweight: wt400,
            color: black0000,
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Text_Widget(
              text: value,
              fontSize: font14,
              fontweight: wt400,
              color: black0000,
            ),
          ),
        ],
      ),
    );
  }

  List<Map<String, String>> _getRequestRoutes() {
    return [
      {
        'route': '104',
        'serviceday': 'Monday',
        'buildings': '1140,1804,1425,1402,1058,1084,1024,1058,508',
        'requestdate': '12/04/2025',
      },
      {
        'route': '105',
        'serviceday': 'Tuesday',
        'buildings': '1058,1084,1024,508',
        'requestdate': '15/04/2025',
      },
    ];
  }

  List<Map<String, String>> _getApprovedRoutes() {
    return [
      {
        'route': '104',
        'serviceday': 'Monday',
        'buildings': '1140,1804,1425,1402,1058,1084,1024,1058,508',
        'requestdate': '12/04/2025',
        'approveddate': '12/12/2025',
      },
      {
        'route': '105',
        'serviceday': 'Tuesday',
        'buildings': '1058,1084,1024,508',
        'requestdate': '15/04/2025',
        'approveddate': '12/12/2025',
      },
    ];
  }
}


