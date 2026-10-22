

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../controllers/salesManager/salesManagerMainProvider.dart';
import '../../../controllers/salesmanager_Home_Screen_Controller.dart';
import 'route_details_screen.dart';

Widget normalViewScreen(BuildContext context, String addedById,
    String addedByName, String addedByPhone, String addedRegion,String addedRegionId) {
  final managerProvider = Provider.of<SalesManagerMainProvider>(context);
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 3),
    child:managerProvider.filteredRoutesForListing.isEmpty?
        const Text('No routes available'):
    ListView.builder(
      itemCount: managerProvider.filteredRoutesForListing.length,
      itemBuilder: (BuildContext context59, int index) {
        String routeId = managerProvider.filteredRoutesForListing[index]['ROUTE_ID'] ?? "";
        String routeNumber = managerProvider.filteredRoutesForListing[index]['ROUTE_NO'] ??"";
            managerProvider.filteredRoutesForListing[index]['ROUTE_NUMBER'] ??
            managerProvider.filteredRoutesForListing[index]['ROUTE_NO_NUMBER'] ?? "";
        return _buildRouteCard(routeNumber, context, addedById, addedByName, addedByPhone, addedRegion,addedRegionId,routeId);
      },
    ),
  );
}

Widget _buildRouteCard(String routeNumber, BuildContext context, String addedById,
    String addedByName, String addedByPhone, String addedRegion,String regionId,String routeId) {

  return InkWell(
    onTap: () async {
      final managerProvider = Provider.of<SalesManagerMainProvider>(context, listen: false);
      final managerProviderServive = Provider.of<SalesManagerHomeScreenProvider>(context, listen: false);
      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
      final today = DateFormat('EEEE').format(day);
      managerProvider.setRouteCurrentMonth(day);
      managerProvider.setRouteCurrentDate(day);
      print("Route ID: $routeId");
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return Dialog(
            backgroundColor: Colors.transparent,
            elevation: 0,
            child: Center(
              child: Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 5),
            ),
          );
        },
      );

      try {
        await Future.wait<void>([
          managerProvider.getBuildingsAndFloorsByRoute(routeNumber,today),
          managerProvider.getExecutivesForRoute(routeNumber),
          managerProvider.salesMenForRouteSelect(routeNumber),
          managerProvider.driverForRouteSelect(routeNumber),
          managerProvider.getSalesmen(routeNumber),
          managerProviderServive.fetchServiceAgreementsForSalesMan(DateTime.now(),'route', routeNumber),
          managerProvider.fetchTodayDeliveriesCount(regionId,routeNumber, firstDate, endDate),
        ]);

      } catch (e, stackTrace) {
        print('Error in parallel fetching: $e');
        print(stackTrace);
      } finally {

      }


      Navigator.of(context).pop();

        callNext(RouteDetailsScreen(
          addedById: addedById,
          addedByName: addedByName,
          addedByPhone: addedByPhone,
          addedRegion: addedRegion,
          routeNumber: routeNumber,
          regionId: regionId,
          routeId: routeId,
        ), context);
      },
    child: Container(
      padding: const EdgeInsets.only(top: 14, bottom: 14, left: 16, right: 16),
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildRouteHeader(routeNumber),
          // sizedBoxHT10,
          Column(
            children: [
              // _buildDaysHeader(),
              // _buildDataRow(context, routeNumber),
            ],
          ),
        ],
      ),
    ),
  );
}

Widget _buildRouteHeader(String routeNumber) {
  return Row(
    children: [
      Container(
        padding: const EdgeInsets.all(5),
        width: 35,
        height: 35,
        decoration: const BoxDecoration(
          color: Color(0x26008ED0),
          shape: BoxShape.circle,
        ),
        child: Image.asset(
          'assets/icons/route-03New.png',
          fit: BoxFit.contain,
          color: const Color(0xFF008ED0),
        ),
      ),
      const SizedBox(width: 10),
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text_Widget(
            text: 'Route $routeNumber',
            fontSize: 16,
            fontweight: FontWeight.w500,
            color: black1111,
          ),
        ],
      ),
    ],
  );
}

Widget _buildDaysHeader() {
  return Padding(
    padding: const EdgeInsets.only(left: 3),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Padding(
          padding: const EdgeInsets.only(right: 9),
          child: Center(
            child: Image.asset(
              'assets/icons/calender.png',
              fit: BoxFit.cover,
              scale: 3.5,
            ),
          ),
        ),
        ...['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Sat']
            .map((day) => Padding(
          padding: const EdgeInsets.only(right: 1),
          child: Text_Widget(
            text: day,
            fontSize: 16,
            fontweight: FontWeight.w500,
            color: grey5454,
          ),
        ))
            .toList(),
      ],
    ),
  );
}

Widget _buildDataRow(BuildContext context, String routeNumber) {
  final managerProvider = Provider.of<SalesManagerMainProvider>(context);

  Map<String, int> dayCounts = managerProvider.routeCustomerCounts[routeNumber] ?? {
    'Sun': 0,
    'Mon': 0,
    'Tue': 0,
    'Wed': 0,
    'Thu': 0,
    'Sat': 0
  };

  return Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Center(
        child: Image.asset(
          'assets/icons/user-group.png',
          fit: BoxFit.cover,
          scale: 3.6,
        ),
      ),
      _buildDataColumn('${dayCounts['Sun'] ?? 0}'),
      _buildDataColumn('${dayCounts['Mon'] ?? 0}'),
      _buildDataColumn('${dayCounts['Tue'] ?? 0}'),
      _buildDataColumn('${dayCounts['Wed'] ?? 0}'),
      _buildDataColumn('${dayCounts['Thu'] ?? 0}'),
      _buildDataColumn('${dayCounts['Sat'] ?? 0}'),
    ],
  );
}

Widget _buildDataColumn(String text) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: const EdgeInsets.only(right: 3),
        child: Text_Widget(
          text: text,
          fontSize: 16,
          fontweight: FontWeight.w500,
          color: blue8ED0,
        ),
      ),
    ],
  );
}


class RouteCache {
  static final RouteCache _i = RouteCache._();
  factory RouteCache() => _i;
  RouteCache._();

  final Map<String, Future<void>> _futures = {};

  Future<void> loadOnce(
      String routeNumber,
      String regionId,
      BuildContext context,
      ) =>
      _futures.putIfAbsent(
        routeNumber,
            () => _realLoad(routeNumber, regionId, context),
      );

  Future<void> _realLoad(String r, String id, BuildContext c) async {
    final p1 = c.read<SalesManagerMainProvider>();
    final p2 = c.read<SalesManagerHomeScreenProvider>();
    final day   = DateTime.now();
    final first = DateTime(day.year, day.month, day.day);
    final last  = first.add(const Duration(hours: 23, minutes: 59, seconds: 59));
    final today = DateFormat('EEEE').format(day);
    p1.setRouteCurrentMonth(day);
    p1.setRouteCurrentDate(day);
    await Future.wait([
      p1.fetchTodayDeliveriesCount(id, r, first, last),
      p1.getBuildingsAndFloorsByRoute(r, today),
      p1.getExecutivesForRoute(r),
      p1.salesMenForRouteSelect(r),
      p1.driverForRouteSelect(r),
      p1.getSalesmen(r),
      p2.fetchServiceAgreementsForSalesMan(day, 'route',r),

    ]);
  }
}
