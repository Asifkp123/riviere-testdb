import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Salesman/controllers/ServiceRequestControllers.dart';
import '../../../Salesman/models/serviceRequestSalesman.dart';
import '../../controllers/serviceTech_Provider.dart';

class SalesCompletedServiceDetailsScreen extends StatelessWidget {
  String userName;
  String userId;
  String userPhone;
  String userRouteNumber;
  String userRegionId;
  String userRegion;
  String userDesignation;
  String userPhoto;
  final ServiceRequestSalesMan request;
  SalesCompletedServiceDetailsScreen({super.key,required this.userName,required this.userId,required this.userRouteNumber,required this.userRegion,required this.userPhone,required this.userDesignation,required this.userRegionId,required this.userPhoto,required this.request});



  @override
  Widget build(BuildContext context) {
    final approvedSpares = request.sparePartsList.where((item) {
      if (item is Map) {
        final status = (item['SPARE_STATUS'] ?? '').toString().toLowerCase();
        return status == 'approved' || status == 'used';
      }
      return false;
    }).toList();
    final double sparesTotal = approvedSpares.fold<double>(0.0, (sum, item) {
      final price = (item['PRICE'] as num?)?.toDouble() ?? 0.0;
      final qty = (item['REQUESTED_QUANTITY'] as num?)?.toInt() ?? 1;
      return sum + (price * qty);
    });
    final double chargesTotal = request.charges.fold<double>(
      0,
          (sum, item) => sum + ((item['SERVICE_AMOUNT'] as num?) ?? 0).toDouble(),
    );
    final double baseServiceAmount =
        double.tryParse(request.serviceAmount ?? '0') ?? 0.0;
    final double totalAmountsss = sparesTotal + chargesTotal + baseServiceAmount;
    String formatDate(Timestamp timestamp) {
      final date = timestamp.toDate();
      return DateFormat('dd-MM-yyyy   hh:mm a').format(date);
    }
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: Appbar_Widget(
        title: "Service  Details",
        fontSize: 16,
        fontWeight: wt500,
        onBackPressed: () {
          Navigator.pop(context);
        },
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Consumer<ServiceTechProvider>(
                  builder: (context, provider, child) {
                    return InkWell(
                      onTap: () {
                        provider.toggle(0);
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            color: whiteFFFF),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Image.asset(
                                  "assets/images/user 2.png",
                                  scale: 1.9,
                                ),
                                const SizedBox(
                                  width: 5,
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                     Text_Widget(
                                      text: request.customerName,
                                      fontSize: 14,
                                      fontweight: FontWeight.w500,
                                      color: black1111,
                                    ),
                                     Text_Widget(
                                      text: request.customerPhone,
                                      fontSize: 14,
                                      fontweight: FontWeight.w400,
                                      color: black1111,
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10, vertical: 6),
                                      decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(20),
                                          color: blueDBF3),
                                      child: Row(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                        children: [
                                          Image.asset(
                                            "assets/images/user.png",
                                            scale: 5,
                                            color: blue2C3F,
                                          ),
                                          const SizedBox(
                                            width: 3,
                                          ),
                                          const Text_Widget(
                                            text: "Normal Customer",
                                            fontSize: 10,
                                            fontweight: FontWeight.w400,
                                            color: blue2C3F,
                                          )
                                        ],
                                      ),
                                    )
                                  ],
                                )
                              ],
                            ),
                            const SizedBox(
                              height: 16,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  width: width / 2.5,
                                  padding: const EdgeInsets.symmetric(vertical: 11),
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(14),
                                      color: whiteF4F4),
                                  child: const Column(
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Text_Widget(
                                        text: "Customer Status",
                                        fontSize: 10,
                                        fontweight: FontWeight.w400,
                                        color: black1111,
                                      ),
                                      Text_Widget(
                                        text: "Active",
                                        fontSize: 16,
                                        fontweight: FontWeight.w700,
                                        color: green35CB,
                                      ),
                                      Text_Widget(
                                        text: "",
                                        fontSize: 10,
                                        fontweight: FontWeight.w700,
                                        color: green35CB,
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  width: width / 2.5,
                                  padding: const EdgeInsets.symmetric(vertical: 11),
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(14),
                                      color: whiteF4F4),
                                  child: const Column(
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      Text_Widget(
                                        text: "Weekly Average \n Consumption",
                                        fontSize: 10,
                                        fontweight: FontWeight.w400,
                                        color: black1111,
                                      ),
                                      Text_Widget(
                                        text: "2",
                                        fontSize: 16,
                                        fontweight: FontWeight.w700,
                                        color: blue008E,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: 16,
                            ),
                            const Text_Widget(
                              text: "Building Name",
                              fontSize: 12,
                              fontweight: FontWeight.w400,
                              color: grey9B9B,
                            ),
                            const SizedBox(
                              height: 3,
                            ),
                             Text_Widget(
                              text: request.buildingname,
                              fontSize: 14,
                              fontweight: FontWeight.w400,
                              color: black1111,
                            ),
                            const SizedBox(
                              height: 16,
                            ),
                             Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text_Widget(
                                      text: "Region",
                                      fontSize: 12,
                                      fontweight: FontWeight.w400,
                                      color: grey9B9B,
                                    ),
                                    SizedBox(
                                      height: 3,
                                    ),
                                    Text_Widget(
                                      text: userRegion,
                                      fontSize: 14,
                                      fontweight: FontWeight.w400,
                                      color: black1111,
                                    ),
                                  ],
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text_Widget(
                                      text: "Route",
                                      fontSize: 12,
                                      fontweight: FontWeight.w400,
                                      color: grey9B9B,
                                    ),
                                    SizedBox(
                                      height: 3,
                                    ),
                                    Text_Widget(
                                      text: userRouteNumber,
                                      fontSize: 14,
                                      fontweight: FontWeight.w400,
                                      color: black1111,
                                    ),
                                  ],
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text_Widget(
                                      text: "Floor Number",
                                      fontSize: 12,
                                      fontweight: FontWeight.w400,
                                      color: grey9B9B,
                                    ),
                                    SizedBox(
                                      height: 3,
                                    ),
                                    Text_Widget(
                                      text: request.floorno,
                                      fontSize: 14,
                                      fontweight: FontWeight.w400,
                                      color: black1111,
                                    ),
                                  ],
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text_Widget(
                                      text: "Room Number",
                                      fontSize: 12,
                                      fontweight: FontWeight.w400,
                                      color: grey9B9B,
                                    ),
                                    SizedBox(
                                      height: 3,
                                    ),
                                    Text_Widget(
                                      text: request.buildingno,
                                      fontSize: 14,
                                      fontweight: FontWeight.w400,
                                      color: black1111,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: 16,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text_Widget(
                                      text: "Five Gallon Bottle Prize",
                                      fontSize: 12,
                                      fontweight: FontWeight.w400,
                                      color: grey9B9B,
                                    ),
                                    SizedBox(
                                      height: 3,
                                    ),
                                    Text_Widget(
                                      text: "6.5 AED",
                                      fontSize: 14,
                                      fontweight: FontWeight.w400,
                                      color: black1111,
                                    ),
                                  ],
                                ),
                                if (provider.isExpanded(0))
                                   Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(
                                        text: "Customer ID",
                                        fontSize: 12,
                                        fontweight: FontWeight.w400,
                                        color: grey9B9B,
                                      ),
                                      SizedBox(
                                        height: 3,
                                      ),
                                      Text_Widget(
                                        text: request.customerId,
                                        fontSize: 14,
                                        fontweight: FontWeight.w400,
                                        color: black1111,
                                      ),
                                    ],
                                  ),
                                const SizedBox()
                              ],
                            ),
                            const SizedBox(
                              height: 16,
                            ),
                            if (provider.isExpanded(0))
                              Column(mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text_Widget(
                                    text: "WhatsApp Number",
                                    fontSize: 12,
                                    fontweight: FontWeight.w400,
                                    color: grey9B9B,
                                  ),
                                  const SizedBox(
                                    height: 3,
                                  ),
                                   Text_Widget(
                                    text: request.whatsappnum,
                                    fontSize: 14,
                                    fontweight: FontWeight.w400,
                                    color: black1111,
                                  ),
                                  const SizedBox(
                                    height: 16,
                                  ),
                                  const Text_Widget(
                                    text: "Email ID",
                                    fontSize: 12,
                                    fontweight: FontWeight.w400,
                                    color: grey9B9B,
                                  ),
                                  const SizedBox(
                                    height: 3,
                                  ),
                                   Text_Widget(
                                    text:request.email,
                                    fontSize: 14,
                                    fontweight: FontWeight.w400,
                                    color: black1111,
                                  ),
                                  const SizedBox(
                                    height: 16,
                                  ),
                                   Text_Widget(
                                    text: "Location",
                                    fontSize: 12,
                                    fontweight: FontWeight.w400,
                                    color: grey9B9B,
                                  ),
                                  const SizedBox(
                                    height: 3,
                                  ),
                                   Text_Widget(
                                    text: request.location,
                                    fontSize: 14,
                                    fontweight: FontWeight.w400,
                                    color: black1111,
                                  ),
                                  const SizedBox(
                                    height: 16,
                                  ),
                                  const Text_Widget(
                                    text: "Street Name",
                                    fontSize: 12,
                                    fontweight: FontWeight.w400,
                                    color: grey9B9B,
                                  ),
                                  const SizedBox(
                                    height: 3,
                                  ),
                                   Text_Widget(
                                    text: request.street,
                                    fontSize: 14,
                                    fontweight: FontWeight.w400,
                                    color: black1111,
                                  ),
                                  const SizedBox(
                                    height: 16,
                                  ),
                                  const Text_Widget(
                                    text: "Main Road",
                                    fontSize: 12,
                                    fontweight: FontWeight.w400,
                                    color: grey9B9B,
                                  ),
                                  const SizedBox(
                                    height: 3,
                                  ),
                                   Text_Widget(
                                    text: request.mainroad,
                                    fontSize: 14,
                                    fontweight: FontWeight.w400,
                                    color: black1111,
                                  ),
                                  const SizedBox(
                                    height: 16,
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                       Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text_Widget(
                                            text: "salesman",
                                            fontSize: 12,
                                            fontweight: FontWeight.w400,
                                            color: grey9B9B,
                                          ),
                                          SizedBox(
                                            height: 3,
                                          ),
                                          Text_Widget(
                                            text: request.addedByName,
                                            fontSize: 14,
                                            fontweight: FontWeight.w400,
                                            color: black1111,
                                          ),
                                        ],
                                      ),
                                      if (provider.isExpanded(0))
                                         Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text_Widget(
                                              text: "Sales Executive",
                                              fontSize: 12,
                                              fontweight: FontWeight.w400,
                                              color: grey9B9B,
                                            ),
                                            SizedBox(
                                              height: 3,
                                            ),
                                            Text_Widget(
                                              text:  request.addedByName,
                                              fontSize: 14,
                                              fontweight: FontWeight.w400,
                                              color: black1111,
                                            ),
                                          ],
                                        ),
                                    ],
                                  ),
                                  const SizedBox(
                                    height: 16,
                                  ),
                                  const Text_Widget(
                                    text: "Previous Supplier",
                                    fontSize: 12,
                                    fontweight: FontWeight.w400,
                                    color: grey9B9B,
                                  ),
                                  const SizedBox(
                                    height: 3,
                                  ),
                                  const Text_Widget(
                                    text: "Rainbow Water LLC",
                                    fontSize: 14,
                                    fontweight: FontWeight.w400,
                                    color: black1111,
                                  ),
                                  const SizedBox(
                                    height: 16,
                                  ),
                                  const Text_Widget(
                                    text: "Remarks",
                                    fontSize: 12,
                                    fontweight: FontWeight.w400,
                                    color: grey9B9B,
                                  ),
                                  const SizedBox(
                                    height: 3,
                                  ),
                                  const Text_Widget(
                                    text: "Preffered Deliver Time 8 AM - 12 PM",
                                    fontSize: 14,
                                    fontweight: FontWeight.w400,
                                    color: black1111,
                                  ),
                                  const SizedBox(
                                    height: 16,
                                  ),
                                ],
                              ),

                            provider.isExpanded(0)
                                ? InkWell(
                              onTap: () {
                                provider.toggle(0);
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(vertical: 7),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  color: whiteF4F4,
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Image.asset(
                                      "assets/images/foldIcon.png",
                                      scale: 4,
                                    ),
                                    const SizedBox(
                                      width: 5,
                                    ),
                                    const Text_Widget(
                                      text: "View Less",
                                      fontSize: 16,
                                      fontweight: FontWeight.w400,
                                      color: blue2C3F,
                                    )
                                  ],
                                ),
                              ),
                            )
                                : InkWell(
                              onTap: () {
                                provider.toggle(0);
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(vertical: 7),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  color: whiteF4F4,
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Image.asset(
                                      "assets/images/foldIcon.png",
                                      scale: 4,
                                    ),
                                    const SizedBox(
                                      width: 5,
                                    ),
                                    const Text_Widget(
                                      text: "View More",
                                      fontSize: 16,
                                      fontweight: FontWeight.w400,
                                      color: blue2C3F,
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
              const SizedBox(height: 16,),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),

                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text_Widget(
                            text: request.serviceRequestId,
                            fontSize: font16,
                            color: blue2C3F,
                            fontweight: wt600,),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 13,vertical: 6),
                            decoration: BoxDecoration(
                              color:greenFCE6,
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: Row(mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text_Widget(text: "Completed", fontSize: 12,fontweight: FontWeight.w400,
                                    color: greenA140),
                                sizedBoxWT3,
                                Image.asset("assets/images/tick.png",scale: 3.5,)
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
                                image: request.servicePhoto.isNotEmpty
                                    ? NetworkImage(request.servicePhoto)
                                    : const AssetImage('assets/images/water.png')
                                as ImageProvider,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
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
                                Text_Widget(
                                  text: request.customerType,
                                  color: Colors.black,
                                  fontweight: FontWeight.w500,
                                  fontSize: 10,
                                ),
                                const SizedBox(height: 4),
                                Text_Widget(
                                  text: request.complaintDetails,
                                  fontSize: 12,
                                  fontweight: wt400,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  formatDate(request.createdDate),
                                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 8),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(42),
                          color: const Color.fromARGB(125, 244, 244, 245),
                        ),
                        padding:
                        const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text_Widget(
                                        text: request.customerName,
                                        color: black0000,
                                        fontweight: wt400,
                                        fontSize: font10),
                                    sizedBoxHT3,

                                    Text_Widget(
                                      text: request.customerPhone,
                                      fontweight: wt400,
                                      fontSize: font10,
                                      color: grey5A5A,
                                    ),
                                  ],
                                ),
                                Consumer<ServiceTechProvider>(
                                    builder: (context1,value1,child) {
                                      return Expanded(
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.end,
                                          children: [
                                            InkWell(
                                              onTap: () {
                                                print('whatapp Button clicked');
                                                whatsappLaunch(
                                                number: request.whatsappnum, message: '');
                                            },
                                              child: Image.asset(
                                                'assets/whatsAppButton.png',
                                                scale: 2.50,
                                              ),
                                            ),
                                            sizedBoxWT10,
                                            InkWell(
                                              onTap: () {
                                                 launchUrl(
                                             Uri.parse("tel://${request.customerPhone}"));
                                                  },


                                              child: Image.asset(
                                                'assets/callButton.png',
                                                scale: 2.30,
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    }
                                ),
                              ],
                            ),
                            Row(mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                SizedBox(
                                  width:width/5,
                                  child: Text_Widget(
                                    text: 'J14602',
                                    fontweight: wt400,
                                    fontSize: font10,
                                    color: grey5A5A,
                                  ),
                                ),
                                SizedBox(
                                  width:width/2,
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          Image.asset("assets/images/location.png",scale: 4.5,color: grey5454,),
                                          const SizedBox(width: 2,),
                                          Text_Widget(
                                            text: 'Ajman',
                                            fontweight: wt400,
                                            fontSize: font10,
                                            color: grey5454,
                                          ),

                                        ],
                                      ),

                                      Row(
                                        children: [
                                          Image.asset("assets/images/routeimg.png",scale: 4.5,color: grey5454,),
                                          const SizedBox(width: 2,),
                                          Text_Widget(
                                            text: '109',
                                            fontweight: wt400,
                                            fontSize: font10,
                                            color: grey5454,
                                          ),

                                        ],
                                      ),
                                      Row(
                                        children: [
                                          Image.asset("assets/images/userIcon.png",scale: 4.5,color: grey5454,),
                                          const SizedBox(width: 2,),
                                          Text_Widget(
                                            text: 'Rahman Ali',
                                            fontweight: wt400,
                                            fontSize: font10,
                                            color: grey5454,
                                          ),

                                        ],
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

                    sizedBoxHT10,
                  ],
                ),
              ),

              sizedBoxHT16,
              Container(
                // height: 70,
                width: width,
                padding: const EdgeInsets.symmetric(vertical: 15),
                decoration: const BoxDecoration(
                    image: DecorationImage(image: AssetImage("assets/images/serviceInvoiceBg.png"),fit: BoxFit.cover),
                    borderRadius: BorderRadius.only(topRight:Radius.circular(16),topLeft: Radius.circular(16))
                ),
                child: Column(mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text_Widget(
                      text: "Service Invoice",
                      fontSize: 18,
                      fontweight: FontWeight.w700,
                      color: whiteFFFF,
                    ),
                    Text_Widget(
                      text: (request.products != null && request.products!.isNotEmpty)
                          ? request.products!.values.first.productName
                          : "Product",
                      fontSize: 10,
                      fontweight: FontWeight.w500,
                      color: whiteFFFF,
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 17),
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(16),
                      bottomRight: Radius.circular(16)),
                  color: whiteFFFF,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (approvedSpares.isNotEmpty) ...[
                      ...approvedSpares.map((item) {
                        final pName = item['PRODUCT_NAME'] ?? 'Spare Part';
                        final pQty = item['REQUESTED_QUANTITY'] ?? 1;
                        final pPrice = (item['PRICE'] as num?)?.toDouble() ?? 0.0;
                        final totalPartPrice = pPrice * (pQty as num);
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                text: "$pName (x$pQty)",
                                fontSize: 12,
                                fontweight: FontWeight.w400,
                                color: black1111,
                              ),
                              Text_Widget(
                                text: "${totalPartPrice.toStringAsFixed(2)} AED",
                                fontSize: 13,
                                fontweight: FontWeight.w400,
                                color: black1111,
                              ),
                            ],
                          ),
                        );
                      }),
                    ],
                    if (request.charges.isNotEmpty) ...[
                      ...request.charges.map((item) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                text: item['SERVICE_NAME'] ?? '',
                                fontSize: 12,
                                fontweight: FontWeight.w400,
                                color: black1111,
                              ),
                              Text_Widget(
                                text:
                                    "${(item['SERVICE_AMOUNT'] as num?)?.toStringAsFixed(2) ?? '0.00'} AED",
                                fontSize: 13,
                                fontweight: FontWeight.w400,
                                color: black1111,
                              ),
                            ],
                          ),
                        );
                      }),
                    ],
                    if (baseServiceAmount > 0 || (approvedSpares.isEmpty && request.charges.isEmpty))
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text_Widget(
                              text: "Service Charge",
                              fontSize: 12,
                              fontweight: FontWeight.w400,
                              color: black1111,
                            ),
                            Text_Widget(
                              text: "${baseServiceAmount.toStringAsFixed(2)} AED",
                              fontSize: 13,
                              fontweight: FontWeight.w400,
                              color: black1111,
                            ),
                          ],
                        ),
                      ),
                    const Divider(
                      height: 0.9,
                      color: greyE8E8,
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text_Widget(
                          text: "Total Amount",
                          fontSize: 16,
                          fontweight: FontWeight.w600,
                          color: blue2C3F,
                        ),
                        Text_Widget(
                          text: "${totalAmountsss.toStringAsFixed(2)} AED",
                          fontSize: 16,
                          fontweight: FontWeight.w600,
                          color: blue2C3F,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              sizedBoxHT16,

            ],
          ),
        ),
      ),
    );
  }
}
