import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Driver/Provider/Driver_provider.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Modules/Salesman/controllers/ServiceRequestControllers.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/phoneOrderScreen/phoneOrderScreen.dart';
import 'package:riviere/Modules/Salesman/views/serviceRequestScreen/serviceRequestListScreen.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/my_functions.dart';

/// Notifications list for Sales Executive **or** Salesman.
///
/// Pass [forSalesman]: uses [SalesExecutiveProvider.fetchNotificationForSalesMan]
/// (job role Salesman + region + route). Otherwise uses
/// [SalesExecutiveProvider.fetchNotificationForSalesExecutive].
class NotificationforSalesExecutive extends StatefulWidget {
  final String regionId;
  final String route;
  final String userId;
  final bool forSalesman;

  const NotificationforSalesExecutive({
    super.key,
    required this.regionId,
    required this.route,
    required this.userId,
    required this.forSalesman,
  });

  @override
  State<NotificationforSalesExecutive> createState() =>
      _NotificationforSalesExecutiveState();
}

class _NotificationforSalesExecutiveState
    extends State<NotificationforSalesExecutive> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _loadAndMarkViewed());
  }

  Future<void> _loadAndMarkViewed() async {
    final se = context.read<SalesExecutiveProvider>();
    if (widget.forSalesman) {
      // await se.fetchNotificationForSalesMan(widget.regionId, widget.route);
    } else {
      // await se.fetchNotificationForSalesExecutive(
      //     widget.regionId, widget.route);
    }
    if (!mounted) return;
    await se.markNotificationsAsViewed(widget.userId);
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: AppBar(
        centerTitle: true,
        scrolledUnderElevation: 0,
        title: Text_Widget(
          text: 'Notifications',
          fontSize: font16,
          fontweight: wt600,
          color: black0000,
        ),
        backgroundColor: whiteFFFF,
        elevation: 0,
      ),
      body: SafeArea(
        child: Consumer<SalesExecutiveProvider>(
          builder: (context32, saleExPro, child) {
            return saleExPro.isLoadingNotification
                ? Image.asset(
                    'assets/loading-ezgif.com-gif-to-webp-converter.webp',
                    scale: 4.5,
                  )
                : saleExPro.notificationsList.isEmpty
                    ? Container(
                        height: height / 1.7,
                        alignment: Alignment.center,
                        child: Text_Widget(
                          text: "No notifications  found",
                          fontSize: font14,
                          fontweight: wt500,
                          color: Colors.black,
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: saleExPro.notificationsList.length,
                        itemBuilder: (context89, index) {
                          var item = saleExPro.notificationsList[index];
                          return InkWell(
                            onTap: () async {
                              final String titleLower =
                                  item.title.toLowerCase();
                              final String descLower =
                                  item.description.toLowerCase();
                              final bool isTaskOrTicket = titleLower
                                      .contains('ticket') ||
                                  titleLower.contains('service') ||
                                  titleLower.contains('shift') ||
                                  titleLower.contains('return') ||
                                  titleLower.contains('task') ||
                                  titleLower.contains('assigned') ||
                                  descLower.contains('ticket') ||
                                  descLower.contains('service') ||
                                  descLower.contains('shift') ||
                                  descLower.contains('return');

                              if (isTaskOrTicket) {
                                SalesExecutiveProvider saleExPro =
                                    Provider.of<SalesExecutiveProvider>(
                                        context,
                                        listen: false);
                                DriverProvider driver =
                                    Provider.of<DriverProvider>(context,
                                        listen: false);
                                await saleExPro.fetchDeliveriesCount(
                                    widget.regionId, 'PENDING');
                                SalesManProvider salesmanPro =
                                    Provider.of<SalesManProvider>(context,
                                        listen: false);
                                salesmanPro.fetchAssignedPendingTasks(
                                    widget.regionId,
                                    '',
                                    'SALES_EXECUTIVE',
                                    widget.userId);
                                salesmanPro.fetchAssignedShiftedLocationTasks(
                                    widget.userId);
                                driver.fetchBottleProductIds();
                                final serviceRequestPro =
                                    Provider.of<Servicerequestcontrollers>(
                                        context,
                                        listen: false);
                                serviceRequestPro.setCategory('Pending');

                                callNext(
                                    PendingTaskScreenForSalesMan(
                                      addedById: widget.userId,
                                      addedbyName: '',
                                      addedbyPhone: '',
                                      addedRoute: widget.route,
                                      region: '',
                                      regionId: widget.regionId,
                                      taskId: '',
                                      fromWhere: 'SE',
                                      routeId: '',
                                    ),
                                    context);
                              } else {
                                final salesManPro =
                                    Provider.of<SalesManProvider>(context,
                                        listen: false);
                                final salesHomePro =
                                    Provider.of<SalesmenHomescreenProvider>(
                                        context,
                                        listen: false);
                                DateTime now = DateTime.now();
                                DateTime firstDate =
                                    DateTime(now.year, now.month, now.day);
                                DateTime endDate = firstDate.add(const Duration(
                                    hours: 23, minutes: 59, seconds: 59));

                                salesManPro.updatePhoneOrderDate(now);
                                salesManPro.resetSaleState();

                                await salesManPro.fetchPhoneOrdersForSalesMan(
                                  widget.regionId,
                                  'Sales Executive',
                                  widget.route,
                                  "PENDING",
                                  firstDate,
                                  endDate,
                                );

                                salesHomePro
                                    .selectCategoryPhoneOrder('Pending');

                                callNext(
                                  PhoneOrderScreen(
                                    addedById: widget.userId,
                                    addedByName: '',
                                    addedByPhone: '',
                                    userRouteNumber: widget.route,
                                    fromWhere: 'SALES_EXECUTIVE',
                                    userDesignation: 'Sales Executive',
                                    isFromPhoneOrder: 'YES',
                                  ),
                                  context,
                                );
                              }
                            },
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 10),
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                    text: item.title,
                                    fontSize: font14,
                                    fontweight: wt600,
                                    color: black0000,
                                  ),
                                  sizedBoxHT10,
                                  Text_Widget(
                                    text: item.description,
                                    fontSize: font14,
                                    color: grey5454,
                                  ),
                                  sizedBoxHT10,
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Align(
                                        alignment: Alignment.bottomLeft,
                                        child: Text_Widget(
                                          text: outputDateTimeFormat
                                              .format(item.addedDate),
                                          fontSize: 10,
                                          fontweight: wt500,
                                          color: grey8585,
                                        ),
                                      ),
                                      Align(
                                        alignment: Alignment.bottomRight,
                                        child: Text_Widget(
                                          text: item.addedBy,
                                          fontSize: 10,
                                          fontweight: wt500,
                                          color: blue4E9E,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      );
          },
        ),
      ),
    );
  }
}
