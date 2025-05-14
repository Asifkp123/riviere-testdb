import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/Modules/Salesman/controllers/ServiceRequestControllers.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Modules/Salesman/models/serviceRequestSalesman.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/phoneOrderScreen/service_screen_for_phone_orders.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/phoneOrderScreen/serviced_for_servicedList.dart';
import 'package:riviere/Modules/Salesman/views/serviceAgreementScreen/views/Service%20Agreement%20For%20PhoneOrder.dart';

import '../homeScreen/views/phoneOrderScreen/replace_screen.dart';

class Approvedservicerequestlist extends StatefulWidget {
  final String addedById;
  final String addedByName;
  final String addedByPhone;
  final String addedRoute; // Added to match Servicerequestlistscreen

  const Approvedservicerequestlist({
    super.key,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
    required this.addedRoute,
  });

  @override
  State<Approvedservicerequestlist> createState() => _ApprovedservicerequestlistState();
}

class _ApprovedservicerequestlistState extends State<Approvedservicerequestlist> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<Servicerequestcontrollers>(context, listen: false)
          .fetchApprovedServiceRequests(widget.addedRoute);
    });
  }

  @override
  Widget build(BuildContext context) {
    return IssueListScreen(
      addedById: widget.addedById,
      addedByName: widget.addedByName,
      addedByPhone: widget.addedByPhone,
      addedRoute: widget.addedRoute,
    );
  }
}

class IssueListScreen extends StatelessWidget {
  final String addedById;
  final String addedByName;
  final String addedByPhone;
  final String addedRoute;

  const IssueListScreen({
    super.key,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
    required this.addedRoute,
  });

  static  Map<String, Widget Function(BuildContext, String, String, String)>
  _statusToScreen = {
    // 'Pending': (context, id, name, phone) => ServiceScreenForPhoneOrders(
    //   addedById: id,
    //   addedByName: name,
    //   addedByPhone: phone,
    //   request: request,

    // ),
    'Serviced': (context, id, name, phone) => ServicedForServicedList(
      addedById: id,
      addedByName: name,
      addedByPhone: phone,
    ),
    'Returned From Store': (context, id, name, phone) =>
        ServiceAgreementForStandBySecond(
          addedById: id,
          addedByName: name,
          addedByPhone: phone,
        ),
  };

  @override
  Widget build(BuildContext context) {
    return Consumer<Servicerequestcontrollers>(
      builder: (context, controller, child) {
        if (controller.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.error != null) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Error: ${controller.error}'),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => controller.fetchApprovedServiceRequests(addedRoute),
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }

        if (controller.approvedserviceRequests.isEmpty) {
          return const Center(child: Text('No Approved Service Requests'));
        }

        return ListView.builder(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: controller.approvedserviceRequests.length,
          itemBuilder: (context, index) {
            final request = controller.approvedserviceRequests[index];
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
              child: InkWell(
                onTap: () {
                  final screenBuilder = _statusToScreen[request.requestStatus];
                  if (screenBuilder != null) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => screenBuilder(
                          context,
                          addedById,
                          addedByName,
                          addedByPhone,
                        ),
                      ),
                    );
                  }
                },
                child: IssueCard(
                  request: request,
                  onMapTap: Provider.of<SalesmenHomescreenProvider>(context, listen: false)
                      .launchGoogleMaps,
                  onWhatsAppTap: Provider.of<SalesmenHomescreenProvider>(context, listen: false)
                      .launchWhatsApp,
                  onCallTap: Provider.of<SalesmenHomescreenProvider>(context, listen: false)
                      .launchPhoneDialer,
                ),
              ),
            );
          },
        );
      },
    );
  }
}

// Assuming IssueCard remains the same as provided previously
class IssueCard extends StatelessWidget {
  final ServiceRequestSalesMan request;
  final VoidCallback onMapTap;
  final VoidCallback onWhatsAppTap;
  final VoidCallback onCallTap;

  const IssueCard({
    super.key,
    required this.request,
    required this.onMapTap,
    required this.onWhatsAppTap,
    required this.onCallTap,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            spreadRadius: 2,
            blurRadius: 5,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Row(
                    children: [
                      const Icon(
                        Icons.corporate_fare_outlined,
                        color: black0000,
                        size: 24,
                      ),
                      Flexible(
                        child: Padding(
                          padding: const EdgeInsets.only(left: 8, right: 2),
                          child: Text_Widget(
                            text: request.buildingname,
                            fontSize: font14,
                            fontweight: wt500,
                            textOverflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  constraints: const BoxConstraints(maxWidth: 120),
                  padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 6),
                  decoration: BoxDecoration(
                    color: request.requestStatus == 'Pending' ? redDE6E6 : greenFCE6,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Flexible(
                        child: Text_Widget(
                          text: request.requestStatus,
                          fontSize: width / 36.25,
                          fontweight: FontWeight.w400,
                          color: request.requestStatus == 'Pending'
                              ? orange8000
                              : greenA140,
                          textOverflow: TextOverflow.ellipsis,
                        ),
                      ),
                      sizedBoxWT3,
                      Image.asset(
                        request.requestStatus == 'Pending'
                            ? 'assets/images/avg_pace.png'
                            : request.requestStatus == 'Serviced'
                            ? 'assets/images/power-service.png'
                            : 'assets/images/truck-return.png',
                        scale: 4,
                        width: 16,
                        height: 16,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Rest of the IssueCard implementation remains the same as provided previously
          // Omitted for brevity, but include the full Column content from your previous IssueCard
        ],
      ),
    );
  }

  String formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}