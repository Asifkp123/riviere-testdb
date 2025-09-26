import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Salesman/views/serviceAgreementScreen/views/Service%20Agreement%20For%20PhoneOrder.dart';

import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/buttonWidgets/containerButton_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../roomClipper.dart';
import '../../../controllers/salesmanHomeScreenController.dart';
import '../../../models/serviceRequestSalesman.dart';
import '../../serviceAgreementScreen/views/ServiceAgreementForRetrun.dart';
import '../views/phoneOrderScreen/ReturnedForReturnedList.dart';
import '../views/phoneOrderScreen/service_screen_for_phone_orders.dart';
import '../views/phoneOrderScreen/serviced_for_servicedList.dart';

class ServiceRequestOrderlist extends StatelessWidget {
  const ServiceRequestOrderlist({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      body: IssueListScreen(),
    );
  }
}

class IssueListScreen extends StatelessWidget {
  late String addedById;
  late String addedByName;
  late String addedByPhone;
  late String regionId;
  late final ServiceRequestSalesMan request;
  final List<Map<String, dynamic>> issues = [
    {
      'status': 'Pending',
      'title': 'Overheating',
      'subtitle': 'Mini Water Dispenser',
      'image': "assets/images/avg_pace.png"
    },
    {
      'status': 'Serviced',
      'title': 'Overheating',
      'subtitle': 'Mini Water Dispenser',
      'image': "assets/images/power-service.png"
    },
    {
      'status': 'Returned From Store',
      'title': 'Overheating',
      'subtitle': 'Mini Water Dispenser',
      'image': "assets/images/truck-return.png"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      scrollDirection: Axis.vertical,
      physics: ScrollPhysics(),
      shrinkWrap: true,
      itemCount: issues.length,
      itemBuilder: (context56, index) {
        final issue = issues[index];
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
          child: InkWell(
            onTap: () {
              if (issue['status'] == 'Pending') {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) =>
                           ServiceScreenForPhoneOrders(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,region: '',
                             request:request, regionId: '' ,)),
                );
              }
              else if (issue['status'] == 'Serviced') {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) =>  ServicedForServicedList(addedByPhone: addedByPhone,addedById: addedById,
                        addedByName: addedByName,request: request, regionId: regionId,)),
                );
              }
              else if (issue['status'] == 'Returned From Store') {
                // Navigator.push(
                //   context,
                //   MaterialPageRoute(
                //       builder: (context) =>
                //            ServiceAgreementForReturnProduct(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,)),
                // );
              }
            },
            child: IssueCard(
              status: issue['status'],
              title: issue['title'],
              subtitle: issue['subtitle'],
              image: issue['image'],
            ),
          ),
        );
      },
    );
  }
}

class IssueCard extends StatelessWidget {
  final String status;
  final String title;
  final String subtitle;
  final String image;

  const IssueCard({
    required this.status,
    required this.title,
    required this.subtitle,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<SalesmenHomescreenProvider>(
        builder: (context1, value1, child) {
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
                  Row(
                    children: [
                      const Icon(
                        Icons.corporate_fare_outlined,
                        color: black0000,
                        size: 24,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 8,right: 2),
                        child: Text_Widget(
                          text: 'Demo Building Name',
                          fontSize: font14,
                          fontweight: wt500,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 13, vertical: 6),
                    decoration: BoxDecoration(
                      color: status == "Pending" ? redDE6E6 : greenFCE6,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text_Widget(
                            text: status,
                            fontSize: width / 36.25,
                            fontweight: FontWeight.w400,
                            color: status == 'Pending'
                                ? orange8000
                                : status == 'Serviced'
                                    ? greenA140
                                    : greenA140),
                        sizedBoxWT3,
                        Image.asset(
                          image,
                          scale: 4,
                        )
                      ],
                    ),
                  )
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
                        image: AssetImage('assets/images/water.png'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text_Widget(
                          text: title,
                          color: blue8ED0,
                          fontweight: FontWeight.w600,
                          fontSize: 16,
                        ),
                        Text_Widget(
                          text: subtitle,
                          color: Colors.black,
                          fontweight: FontWeight.w500,
                          fontSize: 10,
                        ),
                        const SizedBox(height: 4),
                        Text_Widget(
                          text:
                              "I Received A Water Dispenser That Is Leaking, Causing Inconvenience.",
                          fontSize: 12,
                          fontweight: wt400,
                        ),
                        SizedBox(height: 4),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '12-08-2024   12:40 PM',
                              style:
                                  TextStyle(color: Colors.grey, fontSize: 12),
                            ),
                            Text_Widget(
                              text: status == "Returned" ? "4 AED" : "",
                              fontSize: 15,
                              fontweight: wt600,
                              color: blue3F9D,
                            )
                          ],
                        ),
                        if (status == "Returned From Store")
                          Text_Widget(
                            text: "Service Charge - 4 AED",
                            fontSize: 15,
                            fontweight: wt600,
                            color: blue3F9D,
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
                padding:
                    const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text_Widget(
                        text: 'Muhammed Faris kk',
                        color: black0000,
                        fontweight: wt400,
                        fontSize: font10),
                    sizedBoxHT3,
                    Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text_Widget(
                              text: '055 7483347 ',
                              fontweight: wt400,
                              fontSize: font10,
                              color: grey5A5A,
                            ),
                            Text_Widget(
                              text: 'J14602',
                              fontweight: wt400,
                              fontSize: font10,
                              color: grey5A5A,
                            ),
                          ],
                        ),
                        Expanded(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              InkWell(
                                onTap: () {
                                  value1.launchGoogleMaps();
                                  print('map Button clicked');
                                },
                                child: Image.asset(
                                  'assets/mapButton.png',
                                  scale: 2.9,
                                ),
                              ),
                              sizedBoxWT10,
                              InkWell(
                                onTap: () {
                                  value1.launchWhatsApp();
                                  print('whatapp Button clicked');
                                },
                                child: Image.asset(
                                  'assets/whatsAppButton.png',
                                  scale: 2.9,
                                ),
                              ),
                              sizedBoxWT10,
                              InkWell(
                                onTap: () {
                                  value1.launchPhoneDialer();
                                  print('call Button clicked');
                                },
                                child: Image.asset(
                                  'assets/callButton.png',
                                  scale: 2.67,
                                ),
                              ),
                            ],
                          ),
                        ),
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
                  padding:
                      const EdgeInsets.symmetric(vertical: 5, horizontal: 8),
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
                      const SizedBox(
                        width: 2,
                      ),
                      Text_Widget(
                        text: '1025',
                        fontSize: font14,
                        fontweight: wt500,
                      ),
                    ],
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(vertical: 5, horizontal: 8),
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
                      const SizedBox(
                        width: 2,
                      ),
                      Text_Widget(
                        text: '5',
                        fontSize: font14,
                        fontweight: wt500,
                      ),
                    ],
                  ),
                ),
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 6),
                  padding:
                      const EdgeInsets.symmetric(vertical: 5, horizontal: 8),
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
                      const SizedBox(
                        width: 2,
                      ),
                      Text_Widget(
                        text: '200',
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
    });
  }
}
