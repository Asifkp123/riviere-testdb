import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Sales%20Executive/models/customerDetailsModel.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/phoneOrderScreen/view/service_agreement_subscreen.dart';
import 'package:riviere/Modules/SalesManager/views/Customers/views/Customer%20HomeScreen/Customer%20Details/Phone%20Orders/phoneOrders_Customers.dart';
import 'package:riviere/Modules/SalesManager/views/Customers/views/Customer%20HomeScreen/addCustomer.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Views/serviceAgreementSM.dart';
import 'package:riviere/Modules/Salesman/Dialogs/serviceRequest_ForSM.dart';
import 'package:riviere/Modules/Salesman/Dialogs/markVacation.dart';
import 'package:riviere/Modules/Salesman/Dialogs/shiftCustomerLocation.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/views/customerDetailsScreen/activityScreen_ForSalesman.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/views/customerDetailsScreen/in_handProfuctsforSM.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/views/customerDetailsScreen/phoneOrdersScreen_ForSalesman.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/views/customerDetailsScreen/salesScreen_ForSalesman.dart';
import 'package:riviere/Modules/Salesman/views/serviceAgreementScreen/serviceAgreementScreen.dart';
import 'package:riviere/Modules/Salesman/views/serviceAgreementScreen/views/Service%20Agreement%20For%20PhoneOrder.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../Salesman/controllers/customerDetailScreenController.dart';
import '../../../../../Salesman/controllers/serviceAgreementController.dart';
import '../../../../../Salesman/views/customerScreen/views/PhoneOrderFroCustomer/ServiceAgreementForCustomerDetails/ServiceAgreementForCustomerDetails.dart';
import '../../../../../Salesman/views/customerScreen/views/customerDetailsScreen/in_hand_product_for_salesman.dart';

class CustomerDetails_salesmanSalesManager extends StatelessWidget {
  final CustomerDetailsModel? customerData;
  String addedById;
  String addedByName;
  String addedByPhone;
   CustomerDetails_salesmanSalesManager({super.key, this.customerData,required this.addedById,required this.addedByName,required this.addedByPhone});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: const Appbar_Widget(
        title: "Customer Details",
        fontSize: 16,
        fontWeight: FontWeight.w500,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: SingleChildScrollView(
          child: Column(
            children: [
              sizedBoxHT10,
              Container(
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: Consumer<MainProvider>(
                        builder: (context, value, child) {
                      return Column(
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
                                    text: 'Muhammed Al Waris P',
                                    fontSize: 14,
                                    fontweight: wt600,
                                  ),
                                  Text_Widget(
                                    text: '+0548392361',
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
                                  flex: 3,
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
                                  flex: 5,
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
                                          text: 'Weekly Average Consumption',
                                          fontSize: 10,
                                          fontweight: wt400,
                                        ),
                                        sizedBoxHT5,
                                        Text_Widget(
                                          text: '14',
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
                            text: 'Shadhiya STC Building',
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
                                    text: 'Dubai',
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
                                    text: '105',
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
                                    text: '12',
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
                                    text: '313',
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
                          if (value.isSMExpanded)
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: SizedBox(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            sizedBoxHT10,
                                            Text_Widget(
                                                text: "Customer ID",
                                                color: grey9B9B,
                                                fontSize: font12),
                                            sizedBoxHT5,
                                            Text_Widget(
                                                text: "12313",
                                                fontSize: font14),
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
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            sizedBoxHT10,
                                            Text_Widget(
                                                text: "Service Day",
                                                color: grey9B9B,
                                                fontSize: font12),
                                            sizedBoxHT5,
                                            Text_Widget(
                                                text: "Monday",
                                                fontSize: font14),
                                          ],
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: SizedBox(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            sizedBoxHT10,
                                            Text_Widget(
                                                text: "Next Service Date",
                                                color: grey9B9B,
                                                fontSize: font12),
                                            sizedBoxHT5,
                                            Text_Widget(
                                                text: "12/12/2024",
                                                fontSize: font14),
                                          ],
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                                sizedBoxHT10,
                                Text_Widget(
                                    text: "WhatsApp Number",
                                    color: grey9B9B,
                                    fontSize: font12),
                                sizedBoxHT5,
                                Text_Widget(
                                    text: "+027741491", fontSize: font14),
                                sizedBoxHT10,
                                Text_Widget(
                                    text: "Email ID",
                                    color: grey9B9B,
                                    fontSize: font12),
                                sizedBoxHT5,
                                Text_Widget(
                                    text: "customer@gmail.com",
                                    fontSize: font14),
                                sizedBoxHT10,
                                Text_Widget(
                                    text: "Location",
                                    color: grey9B9B,
                                    fontSize: font12),
                                sizedBoxHT5,
                                Text_Widget(
                                    text: "Location Name", fontSize: font14),
                                sizedBoxHT10,
                                Text_Widget(
                                    text: "Street Name",
                                    color: grey9B9B,
                                    fontSize: font12),
                                sizedBoxHT5,
                                Text_Widget(
                                    text: "Street Name", fontSize: font14),
                                sizedBoxHT10,
                                Text_Widget(
                                    text: "Main Road",
                                    color: grey9B9B,
                                    fontSize: font12),
                                sizedBoxHT5,
                                Text_Widget(
                                    text: "Road Name", fontSize: font14),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    SizedBox(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          sizedBoxHT10,
                                          Text_Widget(
                                              text: "Salesman",
                                              color: grey9B9B,
                                              fontSize: font12),
                                          sizedBoxHT5,
                                          Text_Widget(
                                              text: "Salesman Name",
                                              fontSize: font14),
                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          sizedBoxHT10,
                                          Text_Widget(
                                              text: "Sales Executive",
                                              color: grey9B9B,
                                              fontSize: font12),
                                          sizedBoxHT5,
                                          Text_Widget(
                                              text: "Sales Executive Name",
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
                                    text: "Rainbow Water LLC",
                                    fontSize: font14),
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
                              value.toggleSM(); // Toggle function from provider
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
                                      text: value.isSMExpanded
                                          ? 'View Less'
                                          : 'View More',
                                      fontSize: font16,
                                      color: blue3F9D,
                                    ),
                                  ],
                                )),
                          ),
                        ],
                      );
                    }),
                  ),
                ),
              ),
              sizedBoxHT10,
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                decoration: BoxDecoration(
                    color: whiteFFFF, borderRadius: BorderRadius.circular(24)),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text_Widget(
                            text: 'New Agreement',
                            fontSize: 16,
                            fontweight: wt500,
                            color: blue3F9D,
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 10),
                            decoration: BoxDecoration(
                              color: whiteFFFF,
                              border: Border.all(
                                color: const Color(0xFF2C3F9D),
                                width: 0.3,
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              children: [
                                Image.asset(
                                  'assets/images/pdf_Img.png',
                                  scale: 2,
                                ),
                                sizedBoxWT5,
                                Text_Widget(
                                  text: 'Download PDF',
                                  fontSize: 14,
                                  fontweight: wt500,
                                  color: blue3F9D,
                                )
                              ],
                            ),
                          )
                        ],
                      ),
                      sizedBoxHT10,
                      Row(
                        children: [
                          Text_Widget(
                            text: 'New Agreement Upgraded',
                            fontSize: 14,
                            fontweight: wt400,
                          ),
                          sizedBoxWT5,
                          Image.asset(
                            'assets/icons/greencheck.png',
                            scale: 4,
                          )
                        ],
                      )
                    ],
                  ),
                ),
              ),
              sizedBoxHT10,
              Row(
                children: [
                  Expanded(
                      child: InkWell(
                    onTap: () {
                      callNext(ActivityScreenForSalesman(addedById: '', addedByName: '', addedByPhone: '',), context);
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
                  )),
                  sizedBoxWT10,
                  Expanded(
                      child: Consumer<CustomerDetailsProvider>(
                        builder: (context25,customerPro,child) {
                          return InkWell(
                         onTap: () {
                           DateTime day = DateTime.now();
                           DateTime firstDate = DateTime(day.year, day.month, day.day);
                           DateTime endDate = DateTime(day.year, day.month, day.day, 23, 59, 59, 999);
                           customerPro.fetchSalesForCustomer(customerData!.customerId??"",firstDate,endDate);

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

              ///Service agreements
              Consumer<ServiceAgreementProviderForSalesMan>(
              builder: (context55,serviceProvider, child) {
               return InkWell(
               onTap: () {
                 serviceProvider.fetchServiceAgreementsForCustomer('CT1745991290047',"NEW");
                  // callNext(ServiceAgreementsScreenCustomerDetails(customerData: customerData,), context);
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

              InkWell(
                onTap: () {
                  callNext(InHandProductsForSM(), context);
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
                          color: violet00DA,
                        ),
                        child: Center(
                            child: Image.asset(
                          'assets/icons/inHandIcon.png',
                          color: violet100DA,
                          scale: 5.2,
                        )),
                      ),
                      sizedBoxWT10,
                      Text_Widget(
                        text: 'In Hand Products',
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
              ),
              sizedBoxHT10,

              ///phone orders
               Consumer<CustomerDetailsProvider>(
                  builder: (context25,customerPro,child) {
                  return InkWell(
                    onTap: () {
                      DateTime day = DateTime.now();
                      DateTime firstDate = DateTime(day.year, day.month, day.day);
                      DateTime endDate = DateTime(day.year, day.month, day.day, 23, 59, 59, 999);
                      customerPro.fetchPhoneOrdersForCustomer(customerData!.customerId,firstDate,endDate);
                      callNext(PhoneOrderScreenForSalesman(customerId: customerData!.customerId,), context);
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

              ///Service
              InkWell(
                onTap: () {
                  showServiceRequestForSMDialog(context,customerData!.customerId,customerData!.customerName,
                      customerData!.customerPhone,customerData!.designation,customerData!.route,addedByName,customerData!);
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
                          color: Color(0xFFFFF5EC),
                        ),
                        child: Center(
                            child: Image.asset(
                          'assets/icons/power-service.png',
                          color: red70000,
                          scale: 4,
                        )),
                      ),
                      sizedBoxWT10,
                      Text_Widget(
                        text: 'Service',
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
              ),
              sizedBoxHT10,

              ///shift customer
              InkWell(
                onTap: () {
                  showShiftLocationForSMDialog(context);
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
                          color: Color(0x1A00C6E1),
                        ),
                        child: Center(
                            child: Image.asset(
                          'assets/icons/shiftCustomer_Icon.png',
                          color: blueC6E1,
                          scale: 2.8,
                        )),
                      ),
                      sizedBoxWT10,
                      Text_Widget(
                        text: 'Shift Customer',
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
              ),
              sizedBoxHT10,

              ///deactive customer
              // InkWell(
              //   onTap: () {
              //     showDeactivateCustomersForSMDialog(context);
              //   },
              //   child: Container(
              //     padding:
              //         const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              //     decoration: BoxDecoration(
              //         color: whiteFFFF, borderRadius: BorderRadius.circular(14)),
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
              //             'assets/icons/deactivateCustomer_Icon.png',
              //             color: red70000,
              //             scale: 2.8,
              //           )),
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
              sizedBoxHT10,

              ///mark vacations
              InkWell(
                onTap: () {
                  showMarkVacationForSMDialog(context, customerData!);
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
                          color: Color(0x1ADBD300),
                        ),
                        child: Center(
                            child: Image.asset(
                          'assets/icons/markVacation_Img.png',
                          color: yellowD300,
                          scale: 2.8,
                        )),
                      ),
                      sizedBoxWT10,
                      Text_Widget(
                        text: 'Mark Vacation',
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
              ),
              sizedBoxHT20,
            ],
          ),
        ),
      ),
    );
  }
}
