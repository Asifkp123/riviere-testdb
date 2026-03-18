import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesManager/salesManagerMainProvider.dart';
import 'package:riviere/Modules/SalesManager/views/Customers/views/Customer%20HomeScreen/addCustomer.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Constants/my_functions.dart';
import '../../../../../Providers/MainProvider.dart';
import '../../../../../Widgets/TextFormField_Widget.dart';
import '../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Sales Executive/models/EnquiryModel.dart';
import '../../../../Salesman/controllers/customerDetailScreenController.dart';
import '../../../../Salesman/controllers/serviceAgreementController.dart';
import '../../../../Salesman/views/customerScreen/views/PhoneOrderFroCustomer/ServiceAgreementForCustomerDetails/ServiceAgreementForCustomerDetails.dart';
import '../../../../Salesman/views/customerScreen/views/customerDetailsScreen/in_hand_product_for_salesman.dart';
import '../../../../Salesman/views/customerScreen/views/customerDetailsScreen/phoneOrdersScreen_ForSalesman.dart';
import '../../../../Salesman/views/customerScreen/views/customerDetailsScreen/salesScreen_ForSalesman.dart';
import '../../../modelsScreen/percentage_Model.dart';
import '../../Customers/views/Customer HomeScreen/Customer Details/CustomerDetails_Activity.dart';
import '../../Customers/views/Customer HomeScreen/Customer Details/CustomerDetails_Sales.dart';
import '../../Customers/views/Customer HomeScreen/Customer Details/Phone Orders/phoneOrders_Customers.dart';
// import '../../Customers/views/Customer HomeScreen/addCustomer.dart';
class ActiveCustomerDetailsForRoute extends StatelessWidget {
  CustomerModel? customerData;
  String? customerRegion;
   ActiveCustomerDetailsForRoute({super.key, this.customerData, this.customerRegion});

  @override
  Widget build(BuildContext context) {
    var width=MediaQuery.of(context).size.width;

    final cDPro = Provider.of<CustomerDetailsProvider>(context, listen: false);
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: const Appbar_Widget(
        title: "Customer Details",
        fontSize: 16,
        fontWeight: FontWeight.w500,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: SingleChildScrollView(
            child: Column(
              children: [
                sizedBoxHT10,
                Consumer<MainProvider>(
                  builder: (context,value,child) {
                    return Container(
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Padding(
                        padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                        child: Padding(
                          padding: const EdgeInsets.all(8),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Image.asset(
                                    "assets/images/user 2.png",
                                    width: 28.5,
                                    height: 28.5,
                                  ),
                                  sizedBoxWT5,
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(
                                        text: customerData!.customerName??"",
                                        fontSize: 14,
                                        fontweight: wt600,
                                      ),
                                      Text_Widget(
                                        text: customerData!.customerPhone??"",
                                        fontSize: 14,
                                        fontweight: wt400,
                                      ),
                                    ],
                                  ),

                                ],
                              ),
                              sizedBoxHT20,
                              Row(
                                children: [
                                  customerData!.customerStatus.trim().isEmpty?
                                  SizedBox():
                                  Expanded(
                                      flex: 2,
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 8, vertical: 8),
                                        decoration: BoxDecoration(
                                          color: whiteF4F4,
                                          borderRadius: BorderRadius.circular(14),
                                        ),
                                        child:Column(
                                          children: [
                                            Text_Widget(
                                              text: 'Customer Status',
                                              fontSize: 10,
                                              fontweight: wt400,
                                            ),
                                            sizedBoxHT5,

                                            Text_Widget(
                                              text: customerData!.customerStatus,
                                              fontSize: 16,
                                              fontweight: wt700,
                                              color: greenCB00,
                                            )
                                          ],
                                        ),
                                      )),
                                  sizedBoxWT5,
                                  Expanded(
                                      flex: 3,
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 6, vertical: 8),
                                        decoration: BoxDecoration(
                                          color: whiteF4F4,
                                          borderRadius: BorderRadius.circular(14),
                                        ),
                                        child: Column(
                                          children: [
                                            Text_Widget(
                                              text: 'Last Weekly Consumption',
                                              fontSize: 10,
                                              fontweight: wt400,
                                            ),
                                            sizedBoxHT5,
                                            Text_Widget(
                                              text:cDPro.weeklyAverage.toString(),
                                              fontSize: 16,
                                              fontweight: wt700,
                                              color: blue8ED0,
                                            )
                                          ],
                                        ),
                                      ))
                                ],
                              ),
                              sizedBoxHT10,
                              Text_Widget(
                                text: 'Building Name',
                                fontSize: 12,
                                fontweight: wt400,
                                color: grey9B9B,
                              ),
                              sizedBoxHT5,
                              Text_Widget(
                                text: customerData!.buildingName??"",
                                fontSize: 14,
                                fontweight: wt400,
                                color: black1111,
                              ),
                              sizedBoxHT10,
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    children: [
                                      Text_Widget(
                                        text: 'Region',
                                        fontSize: 12,
                                        fontweight: wt400,
                                        color: grey9B9B,
                                      ),
                                      sizedBoxHT5,
                                      Text_Widget(
                                        text:customerData!.region??"",
                                        fontSize: 14,
                                        fontweight: wt400,
                                        color: black1111,
                                      ),
                                    ],
                                  ),
                                  Column(
                                    children: [
                                      Text_Widget(
                                        text: 'Route',
                                        fontSize: 12,
                                        fontweight: wt400,
                                        color: grey9B9B,
                                      ),
                                      sizedBoxHT5,
                                      Text_Widget(
                                        text: customerData!.routeNumber??"",
                                        fontSize: 14,
                                        fontweight: wt400,
                                        color: black1111,
                                      ),
                                    ],
                                  ),
                                  Column(
                                    children: [
                                      Text_Widget(
                                        text: 'Floor',
                                        fontSize: 12,
                                        fontweight: wt400,
                                        color: grey9B9B,
                                      ),
                                      sizedBoxHT5,
                                      Text_Widget(
                                        text: customerData!.floor??"",
                                        fontSize: 14,
                                        fontweight: wt400,
                                        color: black1111,
                                      ),
                                    ],
                                  ),
                                  Column(
                                    children: [
                                      Text_Widget(
                                        text: 'Room Number',
                                        fontSize: 12,
                                        fontweight: wt400,
                                        color: grey9B9B,
                                      ),
                                      sizedBoxHT5,
                                      Text_Widget(
                                        text:customerData!.roomNumber??"",
                                        fontSize: 14,
                                        fontweight: wt400,
                                        color: black1111,
                                      ),
                                    ],
                                  )
                                ],
                              ),
                              sizedBoxHT15,
                              Text_Widget(
                                text: 'Bottle Price',
                                fontSize: 12,
                                fontweight: wt400,
                                color: grey9B9B,
                              ),
                              sizedBoxHT5,
                              Text_Widget(
                                text: '${customerData!.customerPrice.toStringAsFixed(2)} AED',
                                fontSize: 14,
                                fontweight: wt400,
                                color: black1111,
                              ),
                              sizedBoxHT10,

                              // Expanded content
                              if (value.isExpanded)
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [

                                        Expanded(
                                          child: SizedBox(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                sizedBoxHT10,
                                                Text_Widget(
                                                    text: "Customer ID",
                                                    color: grey9B9B,
                                                    fontSize: font12),
                                                sizedBoxHT5,
                                                Text_Widget(
                                                    text: customerData!.customerId??"", fontSize: font14),
                                              ],
                                            ),
                                          ),
                                        )
                                      ],
                                    ),
                                    Row(
                                      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                          child: SizedBox(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                sizedBoxHT10,
                                                Text_Widget(
                                                    text: "Service Day",
                                                    color: grey9B9B,
                                                    fontSize: font12),
                                                sizedBoxHT5,
                                                Text_Widget(
                                                    text: customerData!.deliveryDay.join(',')??"", fontSize: font14),
                                              ],
                                            ),
                                          ),
                                        ),
                                        // Expanded(
                                        //   child: SizedBox(
                                        //     child: Column(
                                        //       crossAxisAlignment: CrossAxisAlignment.start,
                                        //       children: [
                                        //         sizedBoxHT10,
                                        //         Text_Widget(
                                        //             text: "Next Service Date",
                                        //             color: grey9B9B,
                                        //             fontSize: font12),
                                        //         sizedBoxHT5,
                                        //         Text_Widget(
                                        //             text: "12/12/2024", fontSize: font14),
                                        //       ],
                                        //     ),
                                        //   ),
                                        // )
                                      ],
                                    ),
                                    sizedBoxHT10,
                                    Text_Widget(
                                        text: "WhatsApp Number",
                                        color: grey9B9B,
                                        fontSize: font12),
                                    sizedBoxHT5,
                                    Text_Widget(text: customerData!.whatsappNumber??"", fontSize: font14),
                                    sizedBoxHT10,
                                    Text_Widget(
                                        text: "Email ID",
                                        color: grey9B9B,
                                        fontSize: font12),
                                    sizedBoxHT5,
                                    Text_Widget(
                                        text: customerData!.emailId??"Nil", fontSize: font14),
                                    sizedBoxHT10,
                                    Text_Widget(
                                        text: "Location",
                                        color: grey9B9B,
                                        fontSize: font12),
                                    sizedBoxHT5,
                                    Text_Widget(text:customerData!.location??"", fontSize: font14),
                                    sizedBoxHT10,
                                    Text_Widget(
                                        text: "Street Name",
                                        color: grey9B9B,
                                        fontSize: font12),
                                    sizedBoxHT5,
                                    Text_Widget(text: customerData!.streetName??"", fontSize: font14),
                                    sizedBoxHT10,
                                    Text_Widget(
                                        text: "Main Road",
                                        color: grey9B9B,
                                        fontSize: font12),
                                    sizedBoxHT5,
                                    Text_Widget(text:customerData!.mainRoad??"", fontSize: font14),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        SizedBox(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              sizedBoxHT10,
                                              Text_Widget(
                                                  text: "Salesman",
                                                  color: grey9B9B,
                                                  fontSize: font12),
                                              sizedBoxHT5,
                                              customerData!.addedAdminType =="salesman"?
                                              Text_Widget(
                                                  text: customerData!.addedByName??"",
                                                  fontSize: font14):
                                              Text_Widget(
                                                  text: "N/A",
                                                  color: grey9B9B,
                                                  fontSize: font12),
                                            ],
                                          ),
                                        ),
                                        SizedBox(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              sizedBoxHT10,
                                              Text_Widget(
                                                  text: "Sales Executive",
                                                  color: grey9B9B,
                                                  fontSize: font12),
                                              sizedBoxHT5,
                                              customerData!.addedAdminType =="sales executive"?
                                              Text_Widget(
                                                  text: customerData!.addedByName??"",
                                                  fontSize: font14):Text_Widget(
                                                  text: "N/A",
                                                  color: grey9B9B,
                                                  fontSize: font12),
                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                    sizedBoxHT10,
                                    Text_Widget(
                                        text: "Previous Supplier",
                                        color: grey9B9B,
                                        fontSize: font12),
                                    sizedBoxHT5,
                                    Text_Widget(
                                        text: "Rainbow Water LLC", fontSize: font14),
                                    sizedBoxHT10,
                                    Text_Widget(
                                        text: "Remarks",
                                        color: grey9B9B,
                                        fontSize: font12),
                                    sizedBoxHT5,
                                    Text_Widget(
                                        text: "Preffered deliver time 8 AM- 12 PM",
                                        fontSize: font14),
                                  ],
                                ),
                              InkWell(
                                onTap: () {
                                  value.toggle(); // Toggle function from provider
                                },
                                child: Container(
                                    margin: EdgeInsets.symmetric(vertical: 8),
                                    padding: const EdgeInsets.all(5),
                                    width: width / 1.2,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                      color: greyF4F5,
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Text_Widget(
                                          text: value.isExpanded
                                              ? 'View Less'
                                              : 'View More',
                                          fontSize: font16,
                                          color: blue3F9D,
                                        ),
                                      ],
                                    )),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }
                ),
                sizedBoxHT10,

                Row(
                  children: [
                    Expanded(
                     child: Consumer<CustomerDetailsProvider>(
                      builder: (context25,customerPro,child) {
                        return InkWell(
                          onTap: () {
                            print("testttt");
                            DateTime day = DateTime.now();
                            DateTime firstDate = DateTime(
                              day.subtract(const Duration(days: 180)).year,
                              day.subtract(const Duration(days: 180)).month,
                              day.subtract(const Duration(days: 180)).day,
                            );
                            // DateTime firstDate =
                            //     DateTime(day.year, day.month, day.day);
                            DateTime endDate = DateTime(
                                day.year, day.month, day.day, 23, 59, 59, 999);
                            customerPro.defaultSalesDate(firstDate,endDate);
                            customerPro
                                .fetchCustomerActivities(customerData!.customerId,startDate: firstDate,endDate: endDate);
                            callNext( CustomerDetailsActivity(from: "SalesMan",customerId: customerData!.customerId,), context);

                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 10),
                            decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(14)),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: 'Activity',
                                  fontSize: 14,
                                  fontweight: wt400,
                                ),
                                const Icon(
                                  Icons.arrow_forward_ios_sharp,
                                  size: 18,
                                  color: black454F,
                                )
                              ],
                            ),
                          ),
                        );
                      }
                    )),
                    sizedBoxWT10,
                    Expanded(
                        child: Consumer<CustomerDetailsProvider>(
                            builder: (context25,customerPro,child) {
                              return InkWell(
                                onTap: () {
                                  DateTime day = DateTime.now();
                                  DateTime firstDate = DateTime(
                                    day.subtract(const Duration(days: 180)).year,
                                    day.subtract(const Duration(days: 180)).month,
                                    day.subtract(const Duration(days: 180)).day,
                                  );
                                  // DateTime firstDate = DateTime(day.year, day.month, day.day);
                                  DateTime endDate = DateTime(day.year, day.month, day.day, 23, 59, 59, 999);
                                  // CT1745991290047
                                  customerPro.defaultSalesDate(firstDate,endDate);
                                  customerPro.fetchSalesForCustomer(customerData!.customerId,firstDate,endDate);
                                  callNext(SalesScreenForSalesman(customerId: customerData!.customerId,), context);
                                },
                                // callNext(const CustomerDetailsSales(), context);

                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 10),
                                  decoration: BoxDecoration(
                                      color: whiteFFFF,
                                      borderRadius: BorderRadius.circular(14)),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text_Widget(
                                        text: 'Sales',
                                        fontSize: 14,
                                        fontweight: wt400,
                                      ),
                                      const Icon(
                                        Icons.arrow_forward_ios_sharp,
                                        size: 18,
                                        color: black454F,
                                      )
                                    ],
                                  ),
                                ),
                              );
                            }
                        ))
                  ],
                ),
                sizedBoxHT10,
                // Consumer<CustomerDetailsProvider>(
                //     builder: (context25,customerPro,child) {
                //       return InkWell(
                //         onTap: () {
                //           DateTime day = DateTime.now();
                //           DateTime firstDate = DateTime(day.year, day.month, day.day);
                //           DateTime endDate = DateTime(day.year, day.month, day.day, 23, 59, 59, 999);
                //           customerPro.fetchPhoneOrdersForCustomer(customerData!.customerId,firstDate,endDate);
                //          customerPro.defaultPhoneOrderDate(day);
                //           // customerPro.fetchPhoneOrdersForCustomer("CT1745991290047",firstDate,endDate);
                //           callNext(PhoneOrderScreenForSalesman(customerId:customerData!.customerId,), context);
                //         // callNext(const PhoneOrdersForCustomer(), context);
                //       },
                //       child: Container(
                //         padding:
                //         const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                //         decoration: BoxDecoration(
                //             color: whiteFFFF,
                //             borderRadius: BorderRadius.circular(14)),
                //         child: Row(
                //           children: [
                //             Container(
                //               width: 40,
                //               height: 40,
                //               decoration: const BoxDecoration(
                //                 shape: BoxShape.circle,
                //                 color: Color(0x1A0066FF),
                //               ),
                //               child: Center(
                //                   child: Image.asset(
                //                     'assets/images/phoneordericon.png',
                //                     color: blue66FF,
                //                     scale: 2.8,
                //                   )),
                //             ),
                //             sizedBoxWT10,
                //             Text_Widget(
                //               text: 'Phone Order',
                //               fontSize: 14,
                //               fontweight: wt400,
                //               color: black0000,
                //             ),
                //             const Spacer(),
                //             const Icon(
                //               Icons.arrow_forward_ios_sharp,
                //               size: 18,
                //               color: black454F,
                //             )
                //           ],
                //         ),
                //       ),
                //     );
                //   }
                // ),
                sizedBoxHT10,
                // Consumer<ServiceAgreementProviderForSalesMan>(
                //     builder: (context55,serviceProvider, child) {
                //       return InkWell(
                //         onTap: () {
                //           serviceProvider.fetchServiceAgreementsForCustomer(customerData!.customerId,"NEW");
                //           callNext(ServiceAgreementsScreenCustomerDetails(customerId:customerData!.customerId), context);
                //           // callNext(ServiceAgreenemtSM(), context);
                //         },
                //         child: Container(
                //           padding:
                //           const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                //           decoration: BoxDecoration(
                //               color: whiteFFFF,
                //               borderRadius: BorderRadius.circular(14)),
                //           child: Row(
                //             children: [
                //               Container(
                //                 width: 40,
                //                 height: 40,
                //                 decoration: const BoxDecoration(
                //                   shape: BoxShape.circle,
                //                   color: greenFCE6,
                //                 ),
                //                 child: Center(
                //                     child: Image.asset(
                //                       'assets/icons/serviceAgreements_Icon.png',
                //                       color: greenE100,
                //                       scale: 2.2,
                //                     )),
                //               ),
                //               sizedBoxWT10,
                //               Text_Widget(
                //                 text: 'Service Agreements',
                //                 fontSize: 14,
                //                 fontweight: wt400,
                //                 color: black0000,
                //               ),
                //               const Spacer(),
                //               const Icon(
                //                 Icons.arrow_forward_ios_sharp,
                //                 size: 18,
                //                 color: black454F,
                //               )
                //             ],
                //           ),
                //         ),
                //       );
                //     }
                // ),

                sizedBoxHT10,
                // Consumer<CustomerDetailsProvider>(
                //     builder: (context25,customerPro,child) {
                //     return InkWell(
                //       onTap: () {
                //         customerPro.loadInHandProductData(customerData!.customerId);
                //         callNext(const InHandProductForSalesman(), context);
                //       },
                //       child: Container(
                //         padding:
                //         const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                //         decoration: BoxDecoration(
                //             color: whiteFFFF,
                //             borderRadius: BorderRadius.circular(14)),
                //         child: Row(
                //           children: [
                //             const CircleAvatar(
                //               backgroundColor: violet00DA,
                //               child: ImageIcon(
                //                   AssetImage(
                //                       'assets/icons/inHandIcon.png',
                //                   ),
                //                   color: violet100DA,
                //                   size: 20),
                //             ),
                //             sizedBoxWT10,
                //             Text_Widget(
                //               text: "In Hand Products",
                //               fontSize: font14,
                //             ),
                //             const Spacer(),
                //             IconButton(
                //               onPressed: () {
                //               },
                //               icon: Icon(
                //                 Icons.navigate_next_outlined,
                //               ),
                //             ),
                //           ],
                //         ),
                //       ),
                //     );
                //   }
                // ),
                // sizedBoxHT10,
                // GestureDetector(
                //   onTap: () {
                //     showShiftCustomerDialog(context);
                //   },
                //   child: Container(
                //     padding:
                //     const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                //     decoration: BoxDecoration(
                //         color: whiteFFFF,
                //         borderRadius: BorderRadius.circular(14)),
                //     child: Row(
                //       children: [
                //         Container(
                //           width: 40,
                //           height: 40,
                //           decoration: const BoxDecoration(
                //             shape: BoxShape.circle,
                //             color: Color(0x1A00C6E1),
                //           ),
                //           child: Center(
                //               child: Image.asset(
                //                 'assets/icons/shiftCustomer_Icon.png',
                //                 color: blueC6E1,
                //                 scale: 2.8,
                //               )),
                //         ),
                //         sizedBoxWT10,
                //         Text_Widget(
                //           text: 'Shift Customer',
                //           fontSize: 14,
                //           fontweight: wt400,
                //           color: black0000,
                //         ),
                //         const Spacer(),
                //         const Icon(
                //           Icons.arrow_forward_ios_sharp,
                //           size: 18,
                //           color: black454F,
                //         )
                //       ],
                //     ),
                //   ),
                // ),
                // sizedBoxHT10,
                // GestureDetector(
                //   onTap: () {
                //     showDeactivateCustomerDialog(context);
                //   },
                //   child: Container(
                //     padding:
                //     const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                //     decoration: BoxDecoration(
                //         color: whiteFFFF,
                //         borderRadius: BorderRadius.circular(14)),
                //     child: Row(
                //       children: [
                //         Container(
                //           width: 40,
                //           height: 40,
                //           decoration: const BoxDecoration(
                //             shape: BoxShape.circle,
                //             color: Color(0x1AE70000),
                //           ),
                //           child: Center(
                //               child: Image.asset(
                //                 'assets/icons/deactivateCustomer_Icon.png',
                //                 color: red70000,
                //                 scale: 2.8,
                //               )),
                //         ),
                //         sizedBoxWT10,
                //         Text_Widget(
                //           text: 'Deactivate Customer',
                //           fontSize: 14,
                //           fontweight: wt400,
                //           color: black0000,
                //         ),
                //         const Spacer(),
                //         const Icon(
                //           Icons.arrow_forward_ios_sharp,
                //           size: 18,
                //           color: black454F,
                //         )
                //       ],
                //     ),
                //   ),
                // ),
                // sizedBoxHT10,
                // GestureDetector(
                //   onTap: () {
                //     showMarkVacationDialog(context);
                //   },
                //   child: Container(
                //     padding:
                //     const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                //     decoration: BoxDecoration(
                //         color: whiteFFFF,
                //         borderRadius: BorderRadius.circular(14)),
                //     child: Row(
                //       children: [
                //         Container(
                //           width: 40,
                //           height: 40,
                //           decoration: const BoxDecoration(
                //             shape: BoxShape.circle,
                //             color: Color(0x1ADBD300),
                //           ),
                //           child: Center(
                //               child: Image.asset(
                //                 'assets/icons/markVacation_Img.png',
                //                 color: yellowD300,
                //                 scale: 2.8,
                //               )),
                //         ),
                //         sizedBoxWT10,
                //         Text_Widget(
                //           text: 'Mark Vacation',
                //           fontSize: 14,
                //           fontweight: wt400,
                //           color: black0000,
                //         ),
                //         const Spacer(),
                //         const Icon(
                //           Icons.arrow_forward_ios_sharp,
                //           size: 18,
                //           color: black454F,
                //         )
                //       ],
                //     ),
                //   ),
                // ),
                sizedBoxHT10,
                Consumer<SalesManagerMainProvider>(
                    builder: (context23,provider,child) {
                    return provider.followUpList.isNotEmpty?Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: grey.withOpacity(0.1),
                            spreadRadius: 0.5,
                            blurRadius: 1,
                            offset: const Offset(0, 1),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text_Widget(
                            text: "Follow-Up History",
                            fontSize: font16,
                            fontweight: wt500,
                          ),
                          sizedBoxHT5,
                          ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: provider.followUpList.length,
                              itemBuilder: (BuildContext context45, int index) {
                                var item = provider.followUpList[index];

                                String nextFollowUpDate = DateFormat('dd-MM-yyyy').format(item.date);


                                String addedDateTime = DateFormat('dd-MM-yyyy hh:mm a').format(item.addedDate);

                                return Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 5),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Text_Widget(text: "Next Follow Up : ", color: grey9B9B, fontSize: font12),
                                          Text_Widget(text: nextFollowUpDate, fontSize: font12),
                                        ],
                                      ),
                                      sizedBoxHT5,
                                      Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text_Widget(text: "Remark : ", color: grey9B9B, fontSize: font12),
                                          SizedBox(
                                              width: width*.65,
                                              child: Text_Widget(text: item.remarks, fontSize: font14)),
                                        ],
                                      ),
                                      sizedBoxHT5,
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        children: [
                                          Text_Widget(text: addedDateTime, color: grey9B9B, fontSize: font12),
                                        ],
                                      ),
                                      const SizedBox(height: 8),
                                    ],
                                  ),
                                );
                              }
                          ),

                        ],
                      ),
                    ):const SizedBox.shrink();
                  }
                ),
                sizedBoxHT20,
              ],
            ),
          ),
        ),
      ),
    );
  }

  void showShiftCustomerDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: whiteF4F4,
          insetPadding: const EdgeInsets.symmetric(horizontal: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          content: Container(
            width: 400,
            padding: const EdgeInsets.symmetric(vertical: 1),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text_Widget(
                  text: 'Shift Location',
                  fontSize: font14,
                  fontweight: wt600,
                  color: black1111,
                ),
                TextFormField_Widget(
                  titleColor: grey5454,
                  title: "Customer ID/Mobile Number",
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter Mobile Number';
                    }
                    return null;
                  },
                ),
                TextFormField_Widget(
                  titleColor: grey5454,
                  title: "Building Name",
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter Building Name';
                    }
                    return null;
                  },
                ),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField_Widget(
                        titleColor: grey5454,
                        title: "Floor",
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter Floor Number';
                          }
                          return null;
                        },
                      ),
                    ),
                    sizedBoxWT10,
                    Expanded(
                      child: TextFormField_Widget(
                        titleColor: grey5454,
                        title: "Room Number",
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter Room Number';
                          }
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
                sizedBoxHT20,
                Row(
                  children: [
                    Expanded(
                        child: SecondaryButton_Widget(
                            text: 'Cancel',
                            onPressed: () {
                              Navigator.pop(context);
                            })),
                    sizedBoxWT10,
                    Expanded(
                      child: PrimaryButton_Widget(
                        text: "Submit",
                        onPressed: () {
                          Navigator.pop(context);
                        },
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
  }

  void showDeactivateCustomerDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: whiteF4F4,
          insetPadding: const EdgeInsets.symmetric(horizontal: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          content: Container(
            width: 400,
            padding: const EdgeInsets.symmetric(vertical: 1),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text_Widget(
                  text: 'Deactivate Customer',
                  fontSize: font14,
                  fontweight: wt600,
                  color: redB0004,
                ),
                sizedBoxHT5,
                Text_Widget(
                  text: 'Are you sure you want to deactivate the customer? If deactivated, the customer will not receive water supply',
                  fontSize: 11.8,
                  fontweight: wt500,
                  color: black1111,
                  textAlign: TextAlign.justify,
                ),
                // Text_Widget(
                //   text:
                //   'If deactivated, the customer will not receive water supply',
                //   fontSize: 11.8,
                //   fontweight: wt500,
                //   color: black1111,
                //   textAlign: TextAlign.start,
                // ),
                sizedBoxHT20,
                Row(
                  children: [
                    Expanded(
                        child: SecondaryButton_Widget(
                            text: 'Cancel',
                            onPressed: () {
                              Navigator.pop(context);
                            })),
                    sizedBoxWT10,
                    Expanded(
                      child: PrimaryButton_Widget(
                        text: "Deactivate",
                        backgroundColor: redB0004,
                        textColor: whiteFFFF,
                        onPressed: () {
                          Navigator.pop(context);
                        },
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
  }

  void showMarkVacationDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: whiteF4F4,
          insetPadding: const EdgeInsets.symmetric(horizontal: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          content: Container(
            width: 400,
            padding: const EdgeInsets.symmetric(vertical: 1),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text_Widget(
                  text: 'Mark Vacation',
                  fontSize: font14,
                  fontweight: wt600,
                  color: black1111,
                ),
                sizedBoxHT20,
                Consumer<MainProvider>(builder: (context, value, child) {
                  return InkWell(
                    onTap: () {
                      value.pickDate(context, true);
                    },
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(14)),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text_Widget(
                            text: value.fromDateCustomer != null
                                ? "${value.fromDateCustomer!.day}/${value.fromDateCustomer!.month}/${value.fromDateCustomer!.year}"
                                : 'From Date',
                            fontSize: 14,
                            fontweight: wt400,
                            color: grey5454,
                          ),
                          const Icon(
                            Icons.calendar_month_outlined,
                            color: blue8ED0,
                          ),
                        ],
                      ),
                    ),
                  );
                }),
                sizedBoxHT10,
                Consumer<MainProvider>(builder: (context, value, child) {
                  return InkWell(
                    onTap: () {
                      value.pickDate(context, false);
                    },
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(14)),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text_Widget(
                            text: value.fromDateCustomer != null
                                ? "${value.fromDateCustomer!.day}/${value.fromDateCustomer!.month}/${value.fromDateCustomer!.year}"
                                : 'To Date',
                            fontSize: 14,
                            fontweight: wt400,
                            color: grey5454,
                          ),
                          const Icon(
                            Icons.calendar_month_outlined,
                            color: blue8ED0,
                          ),
                        ],
                      ),
                    ),
                  );
                }),
                sizedBoxHT20,
                Row(
                  children: [
                    Expanded(
                        child: SecondaryButton_Widget(
                            text: 'Cancel',
                            onPressed: () {
                              Navigator.pop(context);
                            })),
                    sizedBoxWT10,
                    Expanded(
                      child: PrimaryButton_Widget(
                        text: "Submit",
                        onPressed: () {
                          Navigator.pop(context);
                        },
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
  }
}






/// FOR SALES EXECUTIVE CUSTOMER DETAILS ................


class CustomerDetailsForExecutive extends StatelessWidget {
  CustomerModel? customerData;
  String? customerRegion;
  CustomerDetailsForExecutive({super.key, this.customerData, this.customerRegion});

  @override
  Widget build(BuildContext context) {
    double depositPrice = (customerData!.fiveGallonBottle['DEPOSIT'] ?? 0).toDouble();
    double facilityPrice = (customerData!.fiveGallonBottle['FACILITY'] ?? 0).toDouble();
    double totalPrice = depositPrice + facilityPrice;
    var width=MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: const Appbar_Widget(
        title: "Customer Details",
        fontSize: 16,
        fontWeight: FontWeight.w500,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: SingleChildScrollView(
            child: Column(
              children: [
                sizedBoxHT10,
                Consumer<MainProvider>(
                    builder: (context,value,child) {
                      return Container(
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Padding(
                          padding:
                          const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                          child: Padding(
                            padding: const EdgeInsets.all(8),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Image.asset(
                                      "assets/images/user 2.png",
                                      width: 28.5,
                                      height: 28.5,
                                    ),
                                    sizedBoxWT5,
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text_Widget(
                                          text: customerData!.customerName??"",
                                          fontSize: 14,
                                          fontweight: wt600,
                                        ),
                                        Text_Widget(
                                          text: customerData!.customerPhone??"",
                                          fontSize: 14,
                                          fontweight: wt400,
                                        ),
                                      ],
                                    ),
        
                                  ],
                                ),
                                sizedBoxHT20,
                                Row(
                                  children: [
                                    Expanded(
                                        flex: 2,
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 8, vertical: 8),
                                          decoration: BoxDecoration(
                                            color: whiteF4F4,
                                            borderRadius: BorderRadius.circular(14),
                                          ),
                                          child: Column(
                                            children: [
                                              Text_Widget(
                                                text: 'Customer Status',
                                                fontSize: 10,
                                                fontweight: wt400,
                                              ),
                                              sizedBoxHT5,
                                              Text_Widget(
                                                text: 'Active',
                                                fontSize: 16,
                                                fontweight: wt700,
                                                color: greenCB00,
                                              )
                                            ],
                                          ),
                                        )),
                                    sizedBoxWT5,
                                    Expanded(
                                        flex: 3,
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 6, vertical: 8),
                                          decoration: BoxDecoration(
                                            color: whiteF4F4,
                                            borderRadius: BorderRadius.circular(14),
                                          ),
                                          child: Column(
                                            children: [
                                              Text_Widget(
                                                text: 'Last Weekly Consumption',
                                                fontSize: 10,
                                                fontweight: wt400,
                                              ),
                                              sizedBoxHT5,
                                              Text_Widget(
                                                text: totalPrice.toStringAsFixed(0),
                                                fontSize: 16,
                                                fontweight: wt700,
                                                color: blue8ED0,
                                              )
                                            ],
                                          ),
                                        ))
                                  ],
                                ),
                                sizedBoxHT10,
                                Text_Widget(
                                  text: 'Building Name',
                                  fontSize: 12,
                                  fontweight: wt400,
                                  color: grey9B9B,
                                ),
                                sizedBoxHT5,
                                Text_Widget(
                                  text: customerData!.buildingName??"",
                                  fontSize: 14,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                sizedBoxHT10,
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      children: [
                                        Text_Widget(
                                          text: 'Region',
                                          fontSize: 12,
                                          fontweight: wt400,
                                          color: grey9B9B,
                                        ),
                                        sizedBoxHT5,
                                        Text_Widget(
                                          text: customerData!.region??"",
                                          fontSize: 14,
                                          fontweight: wt400,
                                          color: black1111,
                                        ),
                                      ],
                                    ),
                                    Column(
                                      children: [
                                        Text_Widget(
                                          text: 'Route',
                                          fontSize: 12,
                                          fontweight: wt400,
                                          color: grey9B9B,
                                        ),
                                        sizedBoxHT5,
                                        Text_Widget(
                                          text: customerData!.routeNumber??"",
                                          fontSize: 14,
                                          fontweight: wt400,
                                          color: black1111,
                                        ),
                                      ],
                                    ),
                                    Column(
                                      children: [
                                        Text_Widget(
                                          text: 'Floor',
                                          fontSize: 12,
                                          fontweight: wt400,
                                          color: grey9B9B,
                                        ),
                                        sizedBoxHT5,
                                        Text_Widget(
                                          text: customerData!.floor??"",
                                          fontSize: 14,
                                          fontweight: wt400,
                                          color: black1111,
                                        ),
                                      ],
                                    ),
                                    Column(
                                      children: [
                                        Text_Widget(
                                          text: 'Room Number',
                                          fontSize: 12,
                                          fontweight: wt400,
                                          color: grey9B9B,
                                        ),
                                        sizedBoxHT5,
                                        Text_Widget(
                                          text:customerData!.roomNumber??"",
                                          fontSize: 14,
                                          fontweight: wt400,
                                          color: black1111,
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                                sizedBoxHT15,
                                Text_Widget(
                                  text: 'Five Gallon Bottle Prize',
                                  fontSize: 12,
                                  fontweight: wt400,
                                  color: grey9B9B,
                                ),
                                sizedBoxHT5,
                                Text_Widget(
                                  text: '6.5 AED',
                                  fontSize: 14,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                sizedBoxHT10,
        
                                // Expanded content
                                if (value.isExpanded)
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
        
                                          Expanded(
                                            child: SizedBox(
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  sizedBoxHT10,
                                                  Text_Widget(
                                                      text: "Customer ID",
                                                      color: grey9B9B,
                                                      fontSize: font12),
                                                  sizedBoxHT5,
                                                  Text_Widget(
                                                      text: customerData!.customerId??"", fontSize: font14),
                                                ],
                                              ),
                                            ),
                                          )
                                        ],
                                      ),
                                      Row(
                                        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                            child: SizedBox(
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  sizedBoxHT10,
                                                  Text_Widget(
                                                      text: "Service Day",
                                                      color: grey9B9B,
                                                      fontSize: font12),
                                                  sizedBoxHT5,
                                                  Text_Widget(
                                                      text: customerData!.deliveryDay.join(',')??"", fontSize: font14),
                                                ],
                                              ),
                                            ),
                                          ),
                                          // Expanded(
                                          //   child: SizedBox(
                                          //     child: Column(
                                          //       crossAxisAlignment: CrossAxisAlignment.start,
                                          //       children: [
                                          //         sizedBoxHT10,
                                          //         Text_Widget(
                                          //             text: "Next Service Date",
                                          //             color: grey9B9B,
                                          //             fontSize: font12),
                                          //         sizedBoxHT5,
                                          //         Text_Widget(
                                          //             text: "12/12/2024", fontSize: font14),
                                          //       ],
                                          //     ),
                                          //   ),
                                          // )
                                        ],
                                      ),
                                      sizedBoxHT10,
                                      Text_Widget(
                                          text: "WhatsApp Number",
                                          color: grey9B9B,
                                          fontSize: font12),
                                      sizedBoxHT5,
                                      Text_Widget(text: customerData!.whatsappNumber??"", fontSize: font14),
                                      sizedBoxHT10,
                                      Text_Widget(
                                          text: "Email ID",
                                          color: grey9B9B,
                                          fontSize: font12),
                                      sizedBoxHT5,
                                      Text_Widget(
                                          text: customerData!.emailId??"", fontSize: font14),
                                      sizedBoxHT10,
                                      Text_Widget(
                                          text: "Location",
                                          color: grey9B9B,
                                          fontSize: font12),
                                      sizedBoxHT5,
                                      Text_Widget(text:customerData!.location??"", fontSize: font14),
                                      sizedBoxHT10,
                                      Text_Widget(
                                          text: "Street Name",
                                          color: grey9B9B,
                                          fontSize: font12),
                                      sizedBoxHT5,
                                      Text_Widget(text: customerData!.streetName??"", fontSize: font14),
                                      sizedBoxHT10,
                                      Text_Widget(
                                          text: "Main Road",
                                          color: grey9B9B,
                                          fontSize: font12),
                                      sizedBoxHT5,
                                      Text_Widget(text:customerData!.mainRoad??"", fontSize: font14),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          SizedBox(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                sizedBoxHT10,
                                                Text_Widget(
                                                    text: "Salesman",
                                                    color: grey9B9B,
                                                    fontSize: font12),
                                                sizedBoxHT5,
                                                Text_Widget(
                                                    text: customerData!.addedByName??"",
                                                    fontSize: font14),
                                              ],
                                            ),
                                          ),
                                          SizedBox(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                sizedBoxHT10,
                                                Text_Widget(
                                                    text: "Sales Executive",
                                                    color: grey9B9B,
                                                    fontSize: font12),
                                                sizedBoxHT5,
                                                Text_Widget(
                                                    text: customerData!.addedByName??"",
                                                    fontSize: font14),
                                              ],
                                            ),
                                          )
                                        ],
                                      ),
                                      sizedBoxHT10,
                                      Text_Widget(
                                          text: "Previous Supplier",
                                          color: grey9B9B,
                                          fontSize: font12),
                                      sizedBoxHT5,
                                      Text_Widget(
                                          text: "Rainbow Water LLC", fontSize: font14),
                                      sizedBoxHT10,
                                      Text_Widget(
                                          text: "Remarks",
                                          color: grey9B9B,
                                          fontSize: font12),
                                      sizedBoxHT5,
                                      Text_Widget(
                                          text: "Preffered deliver time 8 AM- 12 PM",
                                          fontSize: font14),
                                    ],
                                  ),
                                InkWell(
                                  onTap: () {
                                    value.toggle(); // Toggle function from provider
                                  },
                                  child: Container(
                                      margin: EdgeInsets.symmetric(vertical: 8),
                                      padding: const EdgeInsets.all(5),
                                      width: width / 1.2,
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(8),
                                        color: greyF4F5,
                                      ),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Text_Widget(
                                            text: value.isExpanded
                                                ? 'View Less'
                                                : 'View More',
                                            fontSize: font16,
                                            color: blue3F9D,
                                          ),
                                        ],
                                      )),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }
                ),
                sizedBoxHT10,
        
                Row(
                  children: [
                    Expanded(
                        child: Consumer<CustomerDetailsProvider>(
                            builder: (context25,customerPro,child) {
                              return InkWell(
                                onTap: () {
                                  DateTime day = DateTime.now();
                                  DateTime firstDate = DateTime(
                                    day.subtract(const Duration(days: 180)).year,
                                    day.subtract(const Duration(days: 180)).month,
                                    day.subtract(const Duration(days: 180)).day,
                                  );
                                  // DateTime firstDate =
                                  //     DateTime(day.year, day.month, day.day);
                                  DateTime endDate = DateTime(
                                      day.year, day.month, day.day, 23, 59, 59, 999);
                                  customerPro.defaultSalesDate(firstDate,endDate);
                                  customerPro.fetchCustomerActivities(customerData!.customerId??"",startDate: firstDate,endDate: endDate);
                                  callNext( CustomerDetailsActivity(customerId: customerData!.customerId,from: "22222",), context);
        
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 10),
                                  decoration: BoxDecoration(
                                      color: whiteFFFF,
                                      borderRadius: BorderRadius.circular(14)),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text_Widget(
                                        text: 'Activity',
                                        fontSize: 14,
                                        fontweight: wt400,
                                      ),
                                      const Icon(
                                        Icons.arrow_forward_ios_sharp,
                                        size: 18,
                                        color: black454F,
                                      )
                                    ],
                                  ),
                                ),
                              );
                            }
                        )),
                    sizedBoxWT10,
                    Expanded(
                        child: Consumer<CustomerDetailsProvider>(
                            builder: (context25,customerPro,child) {
                              return InkWell(
                                onTap: () {
                                  DateTime day = DateTime.now();
                                  DateTime firstDate = DateTime(
                                    day.subtract(const Duration(days: 180)).year,
                                    day.subtract(const Duration(days: 180)).month,
                                    day.subtract(const Duration(days: 180)).day,
                                  );
                                  // DateTime firstDate = DateTime(day.year, day.month, day.day);
                                  DateTime endDate = DateTime(day.year, day.month, day.day, 23, 59, 59, 999);
                                  // CT1745991290047
                                  customerPro.defaultSalesDate(firstDate,endDate);
                                  customerPro.fetchSalesForCustomer(customerData!.customerId,firstDate,endDate);
                                  callNext(SalesScreenForSalesman(customerId: customerData!.customerId,), context);
                                },
                                // callNext(const CustomerDetailsSales(), context);
        
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 10),
                                  decoration: BoxDecoration(
                                      color: whiteFFFF,
                                      borderRadius: BorderRadius.circular(14)),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text_Widget(
                                        text: 'Sales',
                                        fontSize: 14,
                                        fontweight: wt400,
                                      ),
                                      const Icon(
                                        Icons.arrow_forward_ios_sharp,
                                        size: 18,
                                        color: black454F,
                                      )
                                    ],
                                  ),
                                ),
                              );
                            }
                        ))
                  ],
                ),
                sizedBoxHT10,
                Consumer<CustomerDetailsProvider>(
                    builder: (context25,customerPro,child) {
                      return InkWell(
                        onTap: () {
                          DateTime day = DateTime.now();
                          DateTime firstDate = DateTime(day.year, day.month, day.day);
                          DateTime endDate = DateTime(day.year, day.month, day.day, 23, 59, 59, 999);
                          customerPro.fetchPhoneOrdersForCustomer(customerData!.customerId,firstDate,endDate);
                          customerPro.defaultPhoneOrderDate(day);
                          // customerPro.fetchPhoneOrdersForCustomer("CT1745991290047",firstDate,endDate);
                          callNext(PhoneOrderScreenForSalesman(customerId:customerData!.customerId,), context);
                          // callNext(const PhoneOrdersForCustomer(), context);
                        },
                        child: Container(
                          padding:
                          const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                          decoration: BoxDecoration(
                              color: whiteFFFF,
                              borderRadius: BorderRadius.circular(14)),
                          child: Row(
                            children: [
                              Container(
                                width: 40,
                                height: 40,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Color(0x1A0066FF),
                                ),
                                child: Center(
                                    child: Image.asset(
                                      'assets/images/phoneordericon.png',
                                      color: blue66FF,
                                      scale: 2.8,
                                    )),
                              ),
                              sizedBoxWT10,
                              Text_Widget(
                                text: 'Phone Order',
                                fontSize: 14,
                                fontweight: wt400,
                                color: black0000,
                              ),
                              const Spacer(),
                              const Icon(
                                Icons.arrow_forward_ios_sharp,
                                size: 18,
                                color: black454F,
                              )
                            ],
                          ),
                        ),
                      );
                    }
                ),
                sizedBoxHT10,
                Consumer<ServiceAgreementProviderForSalesMan>(
                    builder: (context55,serviceProvider, child) {
                      return InkWell(
                        onTap: () {
                          serviceProvider.fetchServiceAgreementsForCustomer(customerData!.customerId,"NEW");
                          callNext(ServiceAgreementsScreenCustomerDetails(customerId:customerData!.customerId,), context);
                          // callNext(ServiceAgreenemtSM(), context);
                        },
                        child: Container(
                          padding:
                          const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                          decoration: BoxDecoration(
                              color: whiteFFFF,
                              borderRadius: BorderRadius.circular(14)),
                          child: Row(
                            children: [
                              Container(
                                width: 40,
                                height: 40,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: greenFCE6,
                                ),
                                child: Center(
                                    child: Image.asset(
                                      'assets/icons/serviceAgreements_Icon.png',
                                      color: greenE100,
                                      scale: 2.2,
                                    )),
                              ),
                              sizedBoxWT10,
                              Text_Widget(
                                text: 'Service Agreements',
                                fontSize: 14,
                                fontweight: wt400,
                                color: black0000,
                              ),
                              const Spacer(),
                              const Icon(
                                Icons.arrow_forward_ios_sharp,
                                size: 18,
                                color: black454F,
                              )
                            ],
                          ),
                        ),
                      );
                    }
                ),
        
                sizedBoxHT10,
                Consumer<CustomerDetailsProvider>(
                    builder: (context25,customerPro,child) {
                      return InkWell(
                        onTap: () {
                          customerPro.loadInHandProductData(customerData!.customerId);
                          callNext(const InHandProductForSalesman(), context);
                        },
                        child: Container(
                          padding:
                          const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                          decoration: BoxDecoration(
                              color: whiteFFFF,
                              borderRadius: BorderRadius.circular(14)),
                          child: Row(
                            children: [
                              const CircleAvatar(
                                backgroundColor: violet00DA,
                                child: ImageIcon(
                                    AssetImage(
                                      'assets/icons/inHandIcon.png',
                                    ),
                                    color: violet100DA,
                                    size: 20),
                              ),
                              sizedBoxWT10,
                              Text_Widget(
                                text: "In Hand Products",
                                fontSize: font14,
                              ),
                              const Spacer(),
                              IconButton(
                                onPressed: () {
                                },
                                icon: Icon(
                                  Icons.navigate_next_outlined,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }
                ),
                // sizedBoxHT10,
                // GestureDetector(
                //   onTap: () {
                //     showShiftCustomerDialog(context);
                //   },
                //   child: Container(
                //     padding:
                //     const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                //     decoration: BoxDecoration(
                //         color: whiteFFFF,
                //         borderRadius: BorderRadius.circular(14)),
                //     child: Row(
                //       children: [
                //         Container(
                //           width: 40,
                //           height: 40,
                //           decoration: const BoxDecoration(
                //             shape: BoxShape.circle,
                //             color: Color(0x1A00C6E1),
                //           ),
                //           child: Center(
                //               child: Image.asset(
                //                 'assets/icons/shiftCustomer_Icon.png',
                //                 color: blueC6E1,
                //                 scale: 2.8,
                //               )),
                //         ),
                //         sizedBoxWT10,
                //         Text_Widget(
                //           text: 'Shift Customer',
                //           fontSize: 14,
                //           fontweight: wt400,
                //           color: black0000,
                //         ),
                //         const Spacer(),
                //         const Icon(
                //           Icons.arrow_forward_ios_sharp,
                //           size: 18,
                //           color: black454F,
                //         )
                //       ],
                //     ),
                //   ),
                // ),
                // sizedBoxHT10,
                // GestureDetector(
                //   onTap: () {
                //     showDeactivateCustomerDialog(context);
                //   },
                //   child: Container(
                //     padding:
                //     const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                //     decoration: BoxDecoration(
                //         color: whiteFFFF,
                //         borderRadius: BorderRadius.circular(14)),
                //     child: Row(
                //       children: [
                //         Container(
                //           width: 40,
                //           height: 40,
                //           decoration: const BoxDecoration(
                //             shape: BoxShape.circle,
                //             color: Color(0x1AE70000),
                //           ),
                //           child: Center(
                //               child: Image.asset(
                //                 'assets/icons/deactivateCustomer_Icon.png',
                //                 color: red70000,
                //                 scale: 2.8,
                //               )),
                //         ),
                //         sizedBoxWT10,
                //         Text_Widget(
                //           text: 'Deactivate Customer',
                //           fontSize: 14,
                //           fontweight: wt400,
                //           color: black0000,
                //         ),
                //         const Spacer(),
                //         const Icon(
                //           Icons.arrow_forward_ios_sharp,
                //           size: 18,
                //           color: black454F,
                //         )
                //       ],
                //     ),
                //   ),
                // ),
                // sizedBoxHT10,
                // GestureDetector(
                //   onTap: () {
                //     showMarkVacationDialog(context);
                //   },
                //   child: Container(
                //     padding:
                //     const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                //     decoration: BoxDecoration(
                //         color: whiteFFFF,
                //         borderRadius: BorderRadius.circular(14)),
                //     child: Row(
                //       children: [
                //         Container(
                //           width: 40,
                //           height: 40,
                //           decoration: const BoxDecoration(
                //             shape: BoxShape.circle,
                //             color: Color(0x1ADBD300),
                //           ),
                //           child: Center(
                //               child: Image.asset(
                //                 'assets/icons/markVacation_Img.png',
                //                 color: yellowD300,
                //                 scale: 2.8,
                //               )),
                //         ),
                //         sizedBoxWT10,
                //         Text_Widget(
                //           text: 'Mark Vacation',
                //           fontSize: 14,
                //           fontweight: wt400,
                //           color: black0000,
                //         ),
                //         const Spacer(),
                //         const Icon(
                //           Icons.arrow_forward_ios_sharp,
                //           size: 18,
                //           color: black454F,
                //         )
                //       ],
                //     ),
                //   ),
                // ),
                sizedBoxHT10,
                Consumer<SalesManagerMainProvider>(
                    builder: (context23,provider,child) {
                      return provider.followUpList.isNotEmpty?Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: grey.withOpacity(0.1),
                              spreadRadius: 0.5,
                              blurRadius: 1,
                              offset: const Offset(0, 1),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text_Widget(
                              text: "Follow-Up History",
                              fontSize: font16,
                              fontweight: wt500,
                            ),
                            sizedBoxHT5,
                            ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: provider.followUpList.length,
                                itemBuilder: (BuildContext context45, int index) {
                                  var item = provider.followUpList[index];
        
                                  String nextFollowUpDate = DateFormat('dd-MM-yyyy').format(item.date);
        
        
                                  String addedDateTime = DateFormat('dd-MM-yyyy hh:mm a').format(item.addedDate);
        
                                  return Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 5),
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Text_Widget(text: "Next Follow Up : ", color: grey9B9B, fontSize: font12),
                                            Text_Widget(text: nextFollowUpDate, fontSize: font12),
                                          ],
                                        ),
                                        sizedBoxHT5,
                                        Row(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text_Widget(text: "Remark : ", color: grey9B9B, fontSize: font12),
                                            SizedBox(
                                                width: width*.65,
                                                child: Text_Widget(text: item.remarks, fontSize: font14)),
                                          ],
                                        ),
                                        sizedBoxHT5,
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          children: [
                                            Text_Widget(text: addedDateTime, color: grey9B9B, fontSize: font12),
                                          ],
                                        ),
                                        const SizedBox(height: 8),
                                      ],
                                    ),
                                  );
                                }
                            ),
        
                          ],
                        ),
                      ):const SizedBox.shrink();
                    }
                ),
                sizedBoxHT20,
              ],
            ),
          ),
        ),
      ),
    );
  }

  void showShiftCustomerDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: whiteF4F4,
          insetPadding: const EdgeInsets.symmetric(horizontal: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          content: Container(
            width: 400,
            padding: const EdgeInsets.symmetric(vertical: 1),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text_Widget(
                  text: 'Shift Location',
                  fontSize: font14,
                  fontweight: wt600,
                  color: black1111,
                ),
                TextFormField_Widget(
                  titleColor: grey5454,
                  title: "Customer ID/Mobile Number",
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter Mobile Number';
                    }
                    return null;
                  },
                ),
                TextFormField_Widget(
                  titleColor: grey5454,
                  title: "Building Name",
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter Building Name';
                    }
                    return null;
                  },
                ),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField_Widget(
                        titleColor: grey5454,
                        title: "Floor",
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter Floor Number';
                          }
                          return null;
                        },
                      ),
                    ),
                    sizedBoxWT10,
                    Expanded(
                      child: TextFormField_Widget(
                        titleColor: grey5454,
                        title: "Room Number",
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter Room Number';
                          }
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
                sizedBoxHT20,
                Row(
                  children: [
                    Expanded(
                        child: SecondaryButton_Widget(
                            text: 'Cancel',
                            onPressed: () {
                              Navigator.pop(context);
                            })),
                    sizedBoxWT10,
                    Expanded(
                      child: PrimaryButton_Widget(
                        text: "Submit",
                        onPressed: () {
                          Navigator.pop(context);
                        },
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
  }

  void showDeactivateCustomerDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: whiteF4F4,
          insetPadding: const EdgeInsets.symmetric(horizontal: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          content: Container(
            width: 400,
            padding: const EdgeInsets.symmetric(vertical: 1),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text_Widget(
                  text: 'Deactivate Customer',
                  fontSize: font14,
                  fontweight: wt600,
                  color: redB0004,
                ),
                sizedBoxHT5,
                Text_Widget(
                  text: 'Are you sure you want to deactivate the customer? If deactivated, the customer will not receive water supply',
                  fontSize: 11.8,
                  fontweight: wt500,
                  color: black1111,
                  textAlign: TextAlign.justify,
                ),
                // Text_Widget(
                //   text:
                //   'If deactivated, the customer will not receive water supply',
                //   fontSize: 11.8,
                //   fontweight: wt500,
                //   color: black1111,
                //   textAlign: TextAlign.start,
                // ),
                sizedBoxHT20,
                Row(
                  children: [
                    Expanded(
                        child: SecondaryButton_Widget(
                            text: 'Cancel',
                            onPressed: () {
                              Navigator.pop(context);
                            })),
                    sizedBoxWT10,
                    Expanded(
                      child: PrimaryButton_Widget(
                        text: "Deactivate",
                        backgroundColor: redB0004,
                        textColor: whiteFFFF,
                        onPressed: () {
                          Navigator.pop(context);
                        },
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
  }

  void showMarkVacationDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: whiteF4F4,
          insetPadding: const EdgeInsets.symmetric(horizontal: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          content: Container(
            width: 400,
            padding: const EdgeInsets.symmetric(vertical: 1),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text_Widget(
                  text: 'Mark Vacation',
                  fontSize: font14,
                  fontweight: wt600,
                  color: black1111,
                ),
                sizedBoxHT20,
                Consumer<MainProvider>(builder: (context, value, child) {
                  return InkWell(
                    onTap: () {
                      value.pickDate(context, true);
                    },
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(14)),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text_Widget(
                            text: value.fromDateCustomer != null
                                ? "${value.fromDateCustomer!.day}/${value.fromDateCustomer!.month}/${value.fromDateCustomer!.year}"
                                : 'From Date',
                            fontSize: 14,
                            fontweight: wt400,
                            color: grey5454,
                          ),
                          const Icon(
                            Icons.calendar_month_outlined,
                            color: blue8ED0,
                          ),
                        ],
                      ),
                    ),
                  );
                }),
                sizedBoxHT10,
                Consumer<MainProvider>(builder: (context, value, child) {
                  return InkWell(
                    onTap: () {
                      value.pickDate(context, false);
                    },
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(14)),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text_Widget(
                            text: value.fromDateCustomer != null
                                ? "${value.fromDateCustomer!.day}/${value.fromDateCustomer!.month}/${value.fromDateCustomer!.year}"
                                : 'To Date',
                            fontSize: 14,
                            fontweight: wt400,
                            color: grey5454,
                          ),
                          const Icon(
                            Icons.calendar_month_outlined,
                            color: blue8ED0,
                          ),
                        ],
                      ),
                    ),
                  );
                }),
                sizedBoxHT20,
                Row(
                  children: [
                    Expanded(
                        child: SecondaryButton_Widget(
                            text: 'Cancel',
                            onPressed: () {
                              Navigator.pop(context);
                            })),
                    sizedBoxWT10,
                    Expanded(
                      child: PrimaryButton_Widget(
                        text: "Submit",
                        onPressed: () {
                          Navigator.pop(context);
                        },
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
  }
}




