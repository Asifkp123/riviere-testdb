import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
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
import 'package:url_launcher/url_launcher.dart';

import '../../../../Constants/my_functions.dart';
import '../../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../homeScreen/views/phoneOrderScreen/replace_screen.dart';

class Approvedservicerequestlist extends StatelessWidget {
  final String addedById;
  final String addedByName;
  final String addedByPhone;
  final String addedRoute; // Added to match Servicerequestlistscreen
  final String regionId; // Added to match Servicerequestlistscreen

  const Approvedservicerequestlist({
    super.key,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
    required this.addedRoute,
    required this.regionId,
  });

  @override
  Widget build(BuildContext context) {
    return IssueListScreen(
      addedById: addedById,
      addedByName: addedByName,
      addedByPhone: addedByPhone,
      addedRoute: addedRoute,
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

  @override
  Widget build(BuildContext context) {
    SalesExecutiveProvider salesExe =
        Provider.of<SalesExecutiveProvider>(context, listen: false);
    return Consumer<Servicerequestcontrollers>(
      builder: (context, controller, child) {
        if (controller.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (salesExe.hasNoApprovedServiceRequests(controller)) {
          return const Center(
              child: Padding(
            padding: EdgeInsets.only(top: 20),
            child: Text('No Approved Service Requests'),
          ));
        }

        return ListView.builder(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: controller.approvedserviceRequests.length,
          itemBuilder: (context, index) {
            final request = controller.approvedserviceRequests[index];
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              child: InkWell(
                onTap: () {},
                child: IssueCard(
                  request: request,
                  onMapTap: Provider.of<SalesmenHomescreenProvider>(context,
                          listen: false)
                      .launchGoogleMaps,
                  onWhatsAppTap: Provider.of<SalesmenHomescreenProvider>(
                          context,
                          listen: false)
                      .launchWhatsApp,
                  onCallTap: Provider.of<SalesmenHomescreenProvider>(context,
                          listen: false)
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
                  padding:
                      const EdgeInsets.symmetric(horizontal: 13, vertical: 6),
                  decoration: BoxDecoration(
                    color: greenFCE6,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text_Widget(
                        text: "Returned",
                        fontSize: 12,
                        fontweight: FontWeight.w400,
                        color: greenA140,
                      ),
                      sizedBoxWT3,
                      Image.asset(
                        'assets/images/truck-return.png',
                        scale: 3.5,
                        color: greenA140,
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 100,
                  width: 100,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(19),
                    image: DecorationImage(
                      image: request.serviceProductImage != null &&
                              request.serviceProductImage!.isNotEmpty
                          ? NetworkImage(request.serviceProductImage!)
                          : const AssetImage('assets/images/cooler.jpg')
                              as ImageProvider,
                      fit: BoxFit.cover,
                      onError: (exception, stackTrace) =>
                          const AssetImage('assets/images/cooler.jpg'),
                    ),
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text_Widget(
                        text: request.complaintTitle,
                        color: blue8ED0,
                        fontweight: FontWeight.w600,
                        fontSize: 16,
                      ),
                      const SizedBox(height: 4),
                      Text_Widget(
                        text: request.complaintDetails,
                        fontSize: 12,
                        fontweight: wt400,
                      ),
                      const SizedBox(height: 4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            formatDate((request.createdDate)),
                            style: const TextStyle(
                                color: Colors.grey, fontSize: 12),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: const Color.fromARGB(125, 244, 244, 245),
              ),
              padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text_Widget(
                    text: request.customerName,
                    color: black0000,
                    fontweight: wt400,
                    fontSize: font10,
                  ),
                  sizedBoxHT3,
                  Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text_Widget(
                            text: request.customerPhone,
                            fontweight: wt400,
                            fontSize: font10,
                            color: grey5A5A,
                          ),
                          Text_Widget(
                            text: request.customerId,
                            fontweight: wt400,
                            fontSize: font10,
                            color: grey5A5A,
                          ),
                        ],
                      ),
                      Consumer<SalesmenHomescreenProvider>(
                          builder: (context1, value1, child) {
                        return Expanded(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              sizedBoxWT10,
                              InkWell(
                                onTap: () {
                                  whatsappLaunch(
                                      number: request.customerPhone,
                                      message: '');
                                  print('whatsapp Button clicked');
                                },
                                child: Image.asset(
                                  'assets/whatsAppButton.png',
                                  scale: 2.9,
                                ),
                              ),
                              sizedBoxWT10,
                              InkWell(
                                onTap: () {
                                  launchUrl(Uri.parse(
                                      "tel://${request.customerPhone}"));
                                  print('call Button clicked');
                                },
                                child: Image.asset(
                                  'assets/callButton.png',
                                  scale: 2.67,
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 6),
                padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(42),
                  color: greyF4F5,
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.corporate_fare_outlined,
                      color: black0000,
                      size: 14,
                    ),
                    const SizedBox(width: 2),
                    Text_Widget(
                      text: request.floorno ?? '1025', // Use dynamic data
                      fontSize: font14,
                      fontweight: wt500,
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(42),
                  color: greyF4F5,
                ),
                child: Row(
                  children: [
                    const ImageIcon(
                      AssetImage('assets/icons/stackIcon.png'),
                      color: black0000,
                      size: 14,
                    ),
                    const SizedBox(width: 2),
                    Text_Widget(
                      text: request.routeno ?? '5', // Use dynamic data
                      fontSize: font14,
                      fontweight: wt500,
                    ),
                  ],
                ),
              ),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 6),
                padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(42),
                  color: greyF4F5,
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.bed_outlined,
                      color: black0000,
                      size: 16,
                    ),
                    const SizedBox(width: 2),
                    Text_Widget(
                      text: request.buildingno ?? '200', // Use dynamic data
                      fontSize: font14,
                      fontweight: wt500,
                    ),
                  ],
                ),
              ),
            ],
          ),
          sizedBoxHT10,
        ],
      ),
    );
  }

  String formatDate(Timestamp timestamp) {
    final date = timestamp.toDate();
    return DateFormat('dd-MM-yyyy   hh:mm a').format(date);
  }
}
