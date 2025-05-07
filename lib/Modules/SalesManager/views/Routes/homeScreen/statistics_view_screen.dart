
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/views/Routes/homeScreen/route_details_screen.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../controllers/salesManager/salesManagerMainProvider.dart';
import '../../../controllers/salesmanager_Home_Screen_Controller.dart';

Widget statisticsViewScreen(BuildContext context, String addedById,
    String addedByName, String addedByPhone, String addedRegion) {
  final managerProvider = Provider.of<SalesManagerMainProvider>(context);
  List<String> allColumns = [
    'Route', 'Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Sat'
  ];

  List<List<String>> allRows = managerProvider.filteredRoutesForListing.map((route) {
    String routeNumber = route['ROUTE_NO'] ??
        route['ROUTE_NUMBER'] ??
        route['ROUTE_NO_NUMBER'] ??
        "";

    Map<String, int> counts = managerProvider.routeCustomerCounts[routeNumber] ?? {
      'Sun': 0,
      'Mon': 0,
      'Tue': 0,
      'Wed': 0,
      'Thu': 0,
      'Sat': 0
    };

    return [
      routeNumber,
      '${counts['Sun'] ?? 0}',
      '${counts['Mon'] ?? 0}',
      '${counts['Tue'] ?? 0}',
      '${counts['Wed'] ?? 0}',
      '${counts['Thu'] ?? 0}',
      '${counts['Sat'] ?? 0}',
    ];
  }).toList();

  return
    managerProvider.filteredRoutesForListing.isEmpty?
    Text('No routes available'):
    SingleChildScrollView(
    child: Column(
      children: [
        _buildDataTable(allColumns, allRows, context,addedById,addedByName,addedByPhone,addedRegion),
      ],
    ),
  );
}


List<DataRow> buildDataRows(List<List<String>> rowData) {
  return rowData.map((row) {
    return DataRow(
      cells: row.map((cellData) {
        return DataCell(
          Text_Widget(
            text: cellData,
            fontSize: font14,
            fontweight: wt400,
            color: black2129,
          ),
        );
      }).toList(),
    );
  }).toList();
}

List<DataColumn> buildDataColumns(List<String> columnLabels) {
  return columnLabels.map((label) {
    return DataColumn(
      label: Text_Widget(
        text: label,
        fontSize: font14,
        fontweight: wt600,
        color: whiteFFFF,
      ),
    );
  }).toList();
}
Widget _buildDataTable(
    List<String> columns,
    List<List<String>> routenumber,
    BuildContext context,
    String addedById,
    String addedByName,
    String addedByPhone,
    String addedRegion) {
  DateTime day = DateTime.now();
  DateTime firstDate = DateTime(day.year, day.month, day.day);
  DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
  final managerProvider = Provider.of<SalesManagerMainProvider>(context, listen: false);
  final managerProviderService = Provider.of<SalesManagerHomeScreenProvider>(context, listen: false);

  // Debug: Log the routenumber data
  print("Route data: $routenumber");

  return SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    child: DataTable(
      dividerThickness: 0,
      border: TableBorder.all(color: whiteF7F7),
      columns: buildDataColumns(columns),
      rows: List.generate(routenumber.length, (index) {
        Color rowColor = index.isEven ? whiteFFFF : whiteF4F4;
        String routeNumber = routenumber[index][0]; // First column is route number
        print("Rendering row $index with route: $routeNumber"); // Debug log

        return DataRow(
          color: WidgetStateProperty.resolveWith((states) => rowColor),
          cells: routenumber[index].asMap().entries.map((entry) {
            int cellIndex = entry.key;
            String cellData = entry.value;
            return DataCell(
              // Use InkWell for tap feedback (ripple effect)
              Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () async {
                    print("Tapped on route: $routeNumber, cell: $cellData, row: $index"); // Debug tap

                    // Save navigator context
                    final navigator = Navigator.of(context);

                    // Show loading dialog
                    showDialog(
                      context: context,
                      barrierDismissible: false,
                      builder: (dialogContext) {
                        return Dialog(
                          backgroundColor: Colors.transparent,
                          elevation: 0,
                          child: Center(
                            child: Image.asset('assets/loading.gif', scale: 5),
                          ),
                        );
                      },
                    );

                    try {
                      print("Fetching data for route: $routeNumber");
                      await Future.wait<void>([
                        managerProvider.getBuildingsAndFloorsByRoute(routeNumber),
                        managerProvider.getExecutivesForRoute(routeNumber),
                        managerProvider.salesMenForRouteSelect(routeNumber),
                        managerProvider.driverForRouteSelect(routeNumber),
                        managerProvider.getBuildingSettings(routeNumber),
                        managerProvider.getSalesmen(),
                        managerProviderService.fetchServiceAgreementsForSalesMan(DateTime.now(), routeNumber),
                      ]);
                      print("Fetching deliveries count for route: $routeNumber");
                      await managerProvider.fetchTodayDeliveriesCount(routeNumber, firstDate, endDate);
                      print("Completed fetching for route: $routeNumber");
                    } catch (e, stackTrace) {
                      print('Error for route $routeNumber: $e');
                      print(stackTrace);
                      // Show error to user
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Failed to load data for route $routeNumber')),
                      );
                    } finally {
                      navigator.pop(); // Close dialog
                    }

                    print("Navigating to RouteDetailsScreen for route: $routeNumber");
                    callNext(
                      RouteDetailsScreen(
                        addedById: addedById,
                        addedByName: addedByName,
                        addedByPhone: addedByPhone,
                        addedRegion: addedRegion,
                        routeNumber: routeNumber,
                        regionId: '',
                      ),
                      context,
                    );
                  },
                  child: Text_Widget(
                    text: cellData,
                    fontSize: font14,
                  ),
                ),
              ),
            );
          }).toList(),
          onSelectChanged: null, // Disable selection to avoid checkboxes
        );
      }),
      headingRowColor: WidgetStateProperty.resolveWith((states) => blue8ED0),
    ),
  );
}

