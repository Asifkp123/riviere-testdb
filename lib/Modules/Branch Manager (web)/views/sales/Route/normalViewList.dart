import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/branchProvider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/dashboardScreenProviderforBM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Provider/branchManager_sales_provider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Route/routeDetailScreenForBM.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../Admin(web)/controllers/admin_controllers.dart';
import '../../../../SalesManager/controllers/salesManager/salesManagerMainProvider.dart';
import 'Widgets/normalList Widgets.dart';

Widget normalViewList(BuildContext context, BranchProvider branchValue ,String regionId){
  final provider = Provider.of<DashboardScreenProviderForBM>(context);
  // final managerProvider = Provider.of<SalesManagerMainProvider>(context);
  BranchManagerSalesProvider bmSalesProvider = Provider.of<BranchManagerSalesProvider>(
      context, listen: false);
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;

  return Consumer<BranchManagerSalesProvider>(
    builder: (context33,value,child) {
      return
        value.regionLoader?
        Center(
          child: SizedBox(
              height: 50,
              width: 50,
              child: CircularProgressIndicator(color: Colors.blue,)),
        ):
        MasonryGridView(
        shrinkWrap: true,
        gridDelegate: const SliverSimpleGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 1,
        ),
        crossAxisSpacing: 56,
        children: List.generate(value.filterBranchRoutesList.length, (index) {
          final route = value.filterBranchRoutesList[index];

          return InkWell(
            // onTap: () async {
            //   showDialog(
            //     context: context,
            //     barrierDismissible: false,
            //     builder: (context) => const Center(
            //       child: CircularProgressIndicator(color: Colors.blue),
            //     ),
            //   );
            //
            //   final adminProvider = Provider.of<AdminProvider>(context, listen: false);
            //   SharedPreferences prefs = await SharedPreferences.getInstance();
            //   String regionID = prefs.getString('regionId') ?? '';
            //   String regionName = prefs.getString('region') ?? '';
            //   DateTime day = DateTime.now();
            //   DateTime firstDate = DateTime(day.year, day.month, day.day);
            //   DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
            //   print("routeid.............."+route.id);
            //   print("regioId.............."+regionId);
            //   print("routeNumber.............."+route.routeNo);
            //   bmSalesProvider.fetchProductSalesAmountRoute(regionId: regionId,regionName: regionName,routeNumber:route.routeNo,startDate: firstDate,endDate: endDate);
            //   provider.showRouteDetailScreenForSales(route.id,regionId,route.routeNo,route.regionName,);
            //   managerProvider.setRouteCurrentDate(day);
            //   managerProvider.fetchTodayDeliveriesCount(regionId,route.routeNo, firstDate, endDate);
            //
            //   adminProvider.fetchStaffData(
            //     regionID,
            //     route.routeNo,
            //   );
            //   final today = DateFormat('EEEE').format(day);
            //   managerProvider.getBuildingsAndFloorsByRoute(route.routeNo,today);
            //   adminProvider.getBuildingDetailsRoutes(route.routeNo);
            //   bmSalesProvider.setBranchRoute(route.routeNo);
            //   bmSalesProvider.getDashBoardCount(route.routeNo);
            // },
            onTap: () async {
              // ✅ Dialog ഉടനെ show ആകും
              showDialog(
                context: context,
                barrierDismissible: false,
                builder: (_) => const Center(
                  child: CircularProgressIndicator(color: Colors.blue),
                ),
              );

              // ✅ Dialog render ആകാൻ wait ചെയ്യുക
              await Future.delayed(const Duration(milliseconds: 100));

              try {
                final adminProvider = Provider.of<AdminProvider>(context, listen: false);
                final managerProvider = Provider.of<SalesManagerMainProvider>(context, listen: false);

                SharedPreferences prefs = await SharedPreferences.getInstance();
                String regionID = prefs.getString('regionId') ?? '';
                String regionName = prefs.getString('region') ?? '';
                DateTime day = DateTime.now();
                DateTime firstDate = DateTime(day.year, day.month, day.day);
                DateTime endDate = firstDate.add(
                    const Duration(hours: 23, seconds: 59, minutes: 59));

                // ✅ ഓരോന്നും await ചെയ്യുക
                await bmSalesProvider.fetchProductSalesAmountRoute(
                  regionId: regionId,
                  regionName: regionName,
                  routeNumber: route.routeNo,
                  startDate: firstDate,
                  endDate: endDate,
                );
                await managerProvider.fetchTodayDeliveriesCount(
                    regionId, route.routeNo, firstDate, endDate);
                await adminProvider.fetchStaffData(regionID, route.routeNo);
                await adminProvider.getBuildingDetailsRoutes(route.routeNo);
                await bmSalesProvider.getDashBoardCount(route.routeNo);
                await managerProvider.getBuildingsAndFloorsByRoute(
                    route.routeNo, DateFormat('EEEE').format(day));

                managerProvider.setRouteCurrentDate(day);
                bmSalesProvider.setBranchRoute(route.routeNo);

                if (context.mounted) Navigator.pop(context);

                provider.showRouteDetailScreenForSales(
                    route.id, regionId, route.routeNo, route.regionName);

              } catch (e) {
                if (context.mounted) Navigator.pop(context);
                print('Error: $e');
              }
            },
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 2),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.10),
                    spreadRadius: 1,
                    blurRadius: 2,
                    offset: const Offset(0, 0),
                  ),
                ],
              ),
              child: Column(
                children: [
                  buildRouteHeader(route.routeNo), // ✅ dynamic route number
                  // sizedBoxHT5,
                  // buildDaysHeader(),
                  // sizedBoxHT5,
                  // buildDataRow(),
                ],
              ),
            ),
          );
        }),
      );
    }
  );
}
Widget normalViewListGM(BuildContext context, BranchProvider branchValue) {
  final provider = Provider.of<DashboardScreenProviderForBM>(context);
  final managerProvider = Provider.of<SalesManagerMainProvider>(context);
  BranchManagerSalesProvider bmSalesProvider = Provider.of<BranchManagerSalesProvider>(
      context, listen: false);
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  final adminProvider = Provider.of<AdminProvider>(context, listen: false);

  return Consumer<BranchManagerSalesProvider>(
    builder: (context33, value, child) {
      return value.regionLoader
          ? Center(
        child: SizedBox(
          height: 50,
          width: 50,
          child: CircularProgressIndicator(color: Colors.blue),
        ),
      )
          : Column(
        children: [
          MasonryGridView(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: const SliverSimpleGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 1,
            ),
            crossAxisSpacing: 56,
            children: List.generate(value.filterBranchRoutesList.length, (index) {
              final route = value.filterBranchRoutesList[index];

              return InkWell(
                onTap: () async {
                  DateTime day = DateTime.now();
                  DateTime firstDate = DateTime(day.year, day.month, day.day);
                  DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                  print("routeid.............."+route.id);
                  print("regioId.............."+route.regionId);
                  print("routeNumber.............."+route.routeNo);
                  bmSalesProvider.fetchProductSalesAmountRoute(regionId: route.regionId,regionName: route.regionName,routeNumber:route.routeNo,startDate: firstDate,endDate: endDate);
                  // provider.showRouteDetailScreenForSales(route.id,route.regionId,route.routeNo,route.regionName,);
                  callNext(RouteDetailScreenForGM(routeId:route.id,regionId: route.regionId,routeNumber: route.routeNo,regionName: route.regionName,), context);
                  managerProvider.setRouteCurrentDate(day);
                  managerProvider.fetchTodayDeliveriesCount(route.regionId,route.routeNo, firstDate, endDate);

                  adminProvider.fetchStaffData(
                    route.regionId,
                    route.routeNo,
                  );
                  final today = DateFormat('EEEE').format(day);
                  managerProvider.getBuildingsAndFloorsByRouteGM(route.routeNo,today,route.regionId);
                  adminProvider.getBuildingDetailsRoutes(route.routeNo);
                  bmSalesProvider.setBranchRoute(route.routeNo);
                  bmSalesProvider.setBranchRegion(route.regionId);
                  bmSalesProvider.getDashBoardCountGMRoute(route.routeNo,route.regionId);
                },
                child: Container(
                  margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 2),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(22),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.10),
                        spreadRadius: 1,
                        blurRadius: 2,
                        offset: const Offset(0, 0),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      buildRouteHeader(route.routeNo),
                      // sizedBoxHT5,
                      // buildDaysHeader(),
                      // sizedBoxHT5,
                      // buildDataRow(),
                    ],
                  ),
                ),
              );
            }),
          ),

          if (value.hasMoreRoutesGM && value.searchQueryGM.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 2),
              child: value.isLoadingMoreRoutesGM
                  ? const Center(
                child: CircularProgressIndicator(color: Colors.blue),
              )
                  : ElevatedButton(
                onPressed: () {
                  value.fetchRouteGM(isLoadMore: true);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(22),
                  ),
                ),
                child: const Text(
                  'Load More Routes',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
        ],
      );
    },
  );
}

