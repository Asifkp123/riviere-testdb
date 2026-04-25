import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Sales%20Executive/Dialogs/showMarkVacationDialog.dart';
import 'package:riviere/Modules/Sales%20Executive/inhand_products_for_executive.dart';
import 'package:riviere/Modules/Sales%20Executive/serviceAgreements_Screen.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesExecutiveScreenController.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/serviceAgreement_Screen.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/serviceAgrementSE.dart';
import 'package:riviere/Modules/Salesman/models/SalesManPhoneOrderModel.dart';
import 'package:riviere/Modules/Salesman/widgets/service_agreement_subscreen.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Providers/MainProvider.dart';
import '../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../../Widgets/buttonWidgets/iconTextButton_Widget.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Constants/my_functions.dart';
import '../../../Sales Executive/Dialogs/deactivateCustomersDialog.dart';
import '../../../Sales Executive/Dialogs/showShiftLocationDialog.dart';
import '../../../Sales Executive/activity_Screen.dart';
import '../../../Sales Executive/controller/serviceAgreementControllerForSE.dart';
import '../../../Sales Executive/models/EnquiryModel.dart';
import '../../../Sales Executive/models/customerDetailsModel.dart';
import '../../../Sales Executive/phoneOrder_Screen.dart';
import '../../../Sales Executive/sales_Screen.dart';
import '../../../Salesman/controllers/customerDetailScreenController.dart';
import '../../../Salesman/controllers/serviceAgreementController.dart';
import '../../../Salesman/views/customerScreen/views/PhoneOrderFroCustomer/ServiceAgreementForCustomerDetails/ServiceAgreementForCustomerDetails.dart';
import '../../../Salesman/views/customerScreen/views/customerDetailsScreen/phoneOrdersScreen_ForSalesman.dart';
import '../../../Salesman/views/customerScreen/views/customerDetailsScreen/salesScreen_ForSalesman.dart';
import '../../controllers/salesExecutiveScreenController.dart';
import '../../modalClass/SalesManagerPhoneOrderModel.dart';
import '../Customers/views/Customer HomeScreen/Customer Details/Phone Orders/phoneOrders_Customers.dart';

class CustomerDetailScreenForSalesExecutive extends StatelessWidget {
  EnquiryModel? customerData;
  String? customerRegion;
   CustomerDetailScreenForSalesExecutive({super.key, this.customerData, this.customerRegion});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    final cDPro = Provider.of<CustomerDetailsProvider>(context, listen: false);
    var container = Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.only(left: 15, top: 9, bottom: 9),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: whiteFFFF,
      ),
      child: Row(
        children: [
          const CircleAvatar(
            backgroundColor: yellowFBE6,
            child: ImageIcon(AssetImage('assets/icons/markVacation_Img.png'),
                color: yellowD300, size: 20),
          ),
          sizedBoxWT10,
          Text_Widget(
            text: "Mark Vacation",
            fontSize: font14,
          ),
          const Spacer(),
          IconButton(
            onPressed: () {
              showMarkVacationDialog(context);
            },
            icon: Icon(
              Icons.navigate_next_outlined,
            ),
          ),
        ],
      ),
    );
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Customer Details',
        onBackPressed: () {
          Navigator.pop(context);
        },
        height: height / 12.7,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Consumer<MainProvider>(builder: (context, value, child) {

                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  margin: const EdgeInsets.all(16),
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
                      sizedBoxHT10,
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            children: [
                              sizedBoxHT10,
                              CircleAvatar(
                                radius: 22,
                                backgroundColor: whiteFFFF,
                                backgroundImage:
                                    AssetImage('assets/icons/person2_Icon.png'),
                              ),
                            ],
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 15),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text_Widget(
                                  text:customerData?.customerName??"test",
                                  fontSize: font14,
                                  fontweight: wt500,
                                ),
                                Text_Widget(
                                  text: customerData?.customerPhone??"test",
                                  fontSize: font14,
                                ),
                                Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: blueF3FF,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Row(
                                    children: [
                                      const Icon(
                                        Icons.person_2_outlined,
                                        color: blue3F9D,
                                        size: 12,
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(left: 2),
                                        child: Text_Widget(
                                          text: customerData?.customerCategory??"test",
                                          fontSize: font10,
                                          color: blue3F9D,
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          // IconTextButton_Widget(
                          //   image: 'assets/icons/edit_Icon.png',
                          //   label: 'Edit',
                          //   onPressed: () {},
                          //   backgroundColor: blue8ED0,
                          //   iconColor: whiteFFFF,
                          //   width: 70,
                          //   height: 30,
                          //   borderRadius: 4,
                          // ),
                        ],
                      ),

                      Row(
                        children: [
                          Expanded(
                            flex: 3,
                            child: Container(
                              margin: const EdgeInsets.only(top: 16),
                              padding: const EdgeInsets.symmetric(
                                  vertical: 8, horizontal: 10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                color: greyF4F5,
                              ),
                              child: Column(
                                children: [
                                  Text_Widget(
                                      text: 'Customer Status', fontSize: font10),
                                  sizedBoxHT3,
                                  Text_Widget(
                                    text: 'Active',
                                    fontSize: font16,
                                    fontweight: wt700,
                                    color: greenCB00,
                                  )
                                ],
                              ),
                            ),
                          ),
                          sizedBoxWT5,
                          Expanded(
                              flex: 5,
                              child: Container(
                                margin: const EdgeInsets.only(top: 16),
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 6, vertical: 7),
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
                      Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text_Widget(
                                  text: "Bottle Prize",
                                  color: grey9B9B,
                                  fontSize: font12),
                              sizedBoxHT5,
                              Text_Widget(
                                text: (customerData?.customerPrice != null ? '${customerData!.customerPrice} AED' : "test"),
                                fontSize: font14,
                              )

                            ],
                          ),
                          Consumer<SalesExecutiveScreenProvider>(
                              builder: (context1, value1, child) {
                            return Expanded(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  InkWell(
                                    onTap: () {
                                      // launchMaps(customerData?.latitude,customerData?.longitude);
                                      print('map Button clicked');
                                    },
                                    child: Image.asset(
                                      'assets/mapButton.png',
                                      scale: 2.4,
                                    ),
                                  ),
                                  sizedBoxWT20,
                                  InkWell(
                                    onTap: () {
                                      whatsappLaunch(number: customerData?.customerPhone, message: '');
                                      print('whatapp Button clicked');
                                    },
                                    child: Image.asset(
                                      'assets/whatsAppButton.png',
                                      scale: 2.5,
                                    ),
                                  ),
                                  sizedBoxWT20,
                                  InkWell(
                                    onTap: () {
                                      launchUrl(Uri.parse("tel://${customerData?.customerPhone}"));
                                      print('call Button clicked');
                                    },
                                    child: Image.asset(
                                      'assets/callButton.png',
                                      scale: 2.4,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }),
                        ],
                      ),

                      sizedBoxHT10,
                      Text_Widget(
                          text: "Building Name",
                          color: grey9B9B,
                          fontSize: font12),
                      sizedBoxHT5,

                      Text_Widget(
                          text:  customerData?.buildingName??'test', fontSize: font14),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                sizedBoxHT10,
                                Text_Widget(
                                    text: "Region",
                                    color: grey9B9B,
                                    fontSize: font12),
                                sizedBoxHT5,
                                Text_Widget(text: customerRegion.toString(), fontSize: font14),
                              ],
                            ),
                          ),
                          SizedBox(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                sizedBoxHT10,
                                Text_Widget(
                                    text: "Route",
                                    color: grey9B9B,
                                    fontSize: font12),
                                sizedBoxHT5,
                                Text_Widget(text: customerData?.route??'test', fontSize: font14),
                              ],
                            ),
                          ),
                          SizedBox(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                sizedBoxHT10,
                                Text_Widget(
                                    text: "Floor",
                                    color: grey9B9B,
                                    fontSize: font12),
                                sizedBoxHT5,
                                Text_Widget(text:  customerData?.floor??'test', fontSize: font14),
                              ],
                            ),
                          ),
                          SizedBox(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                sizedBoxHT10,
                                Text_Widget(
                                    text: "Room Number",
                                    color: grey9B9B,
                                    fontSize: font12),
                                sizedBoxHT5,
                                Text_Widget(text:  customerData?.roomNumber??'test', fontSize: font14),
                              ],
                            ),
                          )
                        ],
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
                                            text:  customerData?.customerId??'test', fontSize: font14),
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
                                            text: customerData?.serviceDay.join(',')??'test', fontSize: font14),
                                      ],
                                    ),
                                  ),
                                ),
                                // Expanded(
                                //   child: SizedBox(
                                //     child: Column(
                                //       crossAxisAlignment:
                                //           CrossAxisAlignment.start,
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
                            Text_Widget(text:  customerData?.whatsappNumber??'test', fontSize: font14),
                            sizedBoxHT10,
                            Text_Widget(
                                text: "Email ID",
                                color: grey9B9B,
                                fontSize: font12),
                            sizedBoxHT5,
                            Text_Widget(
                                text: customerData?.email??'test', fontSize: font14),
                            sizedBoxHT10,
                            Text_Widget(
                                text: "Location",
                                color: grey9B9B,
                                fontSize: font12),
                            sizedBoxHT5,
                            Text_Widget(text: customerData?.location??'test', fontSize: font14),
                            sizedBoxHT10,
                            Text_Widget(
                                text: "Street Name",
                                color: grey9B9B,
                                fontSize: font12),
                            sizedBoxHT5,
                            Text_Widget(text: customerData?.street??'test', fontSize: font14),
                            sizedBoxHT10,
                            Text_Widget(
                                text: "Main Road",
                                color: grey9B9B,
                                fontSize: font12),
                            sizedBoxHT5,
                            Text_Widget(text:customerData?.road??'test', fontSize: font14),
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
                                      customerData?.addedType =="salesman"?
                                      Text_Widget(
                                          text: customerData?.salesman??'test',
                                          fontSize: font14): Text_Widget(
                                          text: 'N/A',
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
                                      customerData?.addedType =="sales executive"?
                                      Text_Widget(
                                          text: customerData?.salesman??'test',
                                          fontSize: font14): Text_Widget(
                                          text: 'N/A',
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
                                text: "Proffered deliver time 8 AM- 12 PM",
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
                );
              }),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Expanded(
                      child: Consumer<CustomerDetailsProvider>(
                          builder: (context25,customerPro,child) {
                          return InkWell(
                            onTap: () {
                              customerPro.fetchCustomerActivities(customerData?.customerId??"");
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => ActivityScreen()),
                              );
                            },
                            child: Container(
                              padding: const EdgeInsets.only(left: 15),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                color: whiteFFFF,
                              ),
                              child: Row(
                                children: [
                                  Text_Widget(
                                    text: "Activity",
                                    fontSize: font14,
                                  ),
                                  const Spacer(),
                                  IconButton(
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) => ActivityScreen()),
                                      );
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
                    ),
                    sizedBoxWT5,
                    Expanded(
                      child:Consumer<CustomerDetailsProvider>(
                          builder: (context25,customerPro,child) {
                          return InkWell(

                              onTap: () {
                              DateTime day = DateTime.now();
                              DateTime firstDate = DateTime(day.year, day.month, day.day);
                              DateTime endDate = DateTime(day.year, day.month, day.day, 23, 59, 59, 999);
                              // CT1745991290047
                              customerPro.defaultSalesDate(firstDate,endDate);
                              customerPro.salesFromDate='';
                              customerPro.salesToDate='';
                              customerPro.fetchSalesForCustomer(customerData?.customerId??"",firstDate,endDate);
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => SalesScreenForSalesman(customerId: customerData?.customerId??"",),
                              ));
                            },
                            child: Container(
                              padding: const EdgeInsets.only(left: 15),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                color: whiteFFFF,
                              ),
                              child: Row(
                                children: [
                                  Text_Widget(
                                    text: "Sales",
                                    fontSize: font14,
                                  ),
                                  const Spacer(),
                                  IconButton(
                                    onPressed: () {
                                      // Navigator.push(
                                      //   context,
                                      //   MaterialPageRoute(
                                      //       builder: (context) => SalesScreen()),
                                      // );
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
                    ),
                  ],
                ),
              ),
              Consumer<ServiceAgreementProviderForSalesMan>(
                  builder: (context55,serviceProvider, child) {
                    return InkWell(
                      onTap: () {
                        serviceProvider.fetchServiceAgreementsForCustomer(customerData?.customerId??"","NEW");
                        //for service agreement screen
                        callNext(ServiceAgreementsScreenCustomerDetails(customerId: customerData?.customerId??"",), context);
                        // callNext(ServiceAgreementDriver(), context);
                      },
                  child: Container(
                    margin:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    padding: const EdgeInsets.only(left: 15, top: 9, bottom: 9),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: whiteFFFF,
                    ),
                    child: Row(
                      children: [
                        const CircleAvatar(
                          backgroundColor: greenFCE6,
                          child: ImageIcon(
                              AssetImage(
                                  'assets/icons/serviceAgreements_Icon.png'),
                              color: greenE100,
                              size: 20),
                        ),
                        sizedBoxWT10,
                        Text_Widget(
                          text: "Service Agreements",
                          fontSize: font14,
                        ),
                        const Spacer(),
                        IconButton(
                          onPressed: () {
                            // Navigator.push(
                            //   context,
                            //   MaterialPageRoute(
                            //       builder: (context) =>
                            //           ServiceAgreementsScreen()),
                            // );
                          },
                          icon: Icon(
                            Icons.navigate_next_outlined,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
              Consumer<CustomerDetailsProvider>(
                builder: (context22,value22,child) {
                  return Consumer<MainProvider>(builder: (context, value, child) {
                    return InkWell(
                      onTap: () {
                        value22.loadInHandProductData(customerData?.customerId??"");
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => InhandProductsForExecutive()),
                        );
                      },
                      child: Container(
                        margin:
                            const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        padding: const EdgeInsets.only(left: 15, top: 9, bottom: 9),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: whiteFFFF,
                        ),
                        child: Row(
                          children: [
                            const CircleAvatar(
                              backgroundColor: violet00DA,
                              child: ImageIcon(
                                  AssetImage('assets/icons/inHandIcon.png'),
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
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) =>
                                          InhandProductsForExecutive()),
                                );
                              },
                              icon: Icon(
                                Icons.navigate_next_outlined,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  });
                }
              ),
              Consumer<CustomerDetailsProvider>(
                  builder: (context25,customerPro,child) {
                    return InkWell(
                      onTap: () {

                        DateTime day = DateTime.now();
                        DateTime firstDate = DateTime(day.year, day.month, day.day);
                        DateTime endDate = DateTime(day.year, day.month, day.day, 23, 59, 59, 999);
                        customerPro.fetchPhoneOrdersForCustomer(customerData!.customerId,firstDate,endDate);
                        customerPro.defaultPhoneOrderDate(day);
                        callNext(PhoneOrderScreenForSalesman(customerId:customerData!.customerId,), context);
                      },
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      padding: const EdgeInsets.only(left: 15, top: 9, bottom: 9),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: whiteFFFF,
                      ),
                      child: Row(
                        children: [
                          const CircleAvatar(
                            backgroundColor: blueF0FF,
                            child: ImageIcon(AssetImage('assets/icons/order.png'),
                                color: blue66FF, size: 23),
                          ),
                          sizedBoxWT10,
                          Text_Widget(
                            text: "Phone Order",
                            fontSize: font14,
                          ),
                          const Spacer(),
                          IconButton(
                            onPressed: () {
                              // Navigator.push(
                              //   context,
                              //   MaterialPageRoute(
                              //       builder: (context) => PhoneOrderScreen()),
                              // );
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
              // InkWell(
              //   onTap: () => showServiceRequestDialog(context),
              //   child: Container(
              //     margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              //     padding: const EdgeInsets.only(left: 15, top: 9, bottom: 9),
              //     decoration: BoxDecoration(
              //       borderRadius: BorderRadius.circular(8),
              //       color: whiteFFFF,
              //     ),
              //     child: Row(
              //       children: [
              //         const CircleAvatar(
              //           backgroundColor: Color(0xFFFFF5EC),
              //           child: ImageIcon(
              //               AssetImage('assets/icons/power-service.png'),
              //               color: red70000,
              //               size: 20),
              //         ),
              //         sizedBoxWT10,
              //         Text_Widget(
              //           text: "Service",
              //           fontSize: font14,
              //         ),
              //         const Spacer(),
              //         IconButton(
              //           onPressed: () => showServiceRequestDialog(context),
              //           icon: Icon(
              //             Icons.navigate_next_outlined,
              //           ),
              //         ),
              //       ],
              //     ),
              //   ),
              // ),

              ///shift location
              // InkWell(
              //   onTap: () {
              //     showShiftLocationDialog(context);
              //   },
              //   child: Container(
              //     margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              //     padding: const EdgeInsets.only(left: 15, top: 9, bottom: 9),
              //     decoration: BoxDecoration(
              //       borderRadius: BorderRadius.circular(8),
              //       color: whiteFFFF,
              //     ),
              //     child: Row(
              //       children: [
              //         const CircleAvatar(
              //           backgroundColor: blueFAFC,
              //           child: ImageIcon(
              //               AssetImage('assets/icons/shiftCustomer_Icon.png'),
              //               color: blueC6E1,
              //               size: 20),
              //         ),
              //         sizedBoxWT10,
              //         Text_Widget(
              //           text: "Shift Location",
              //           fontSize: font14,
              //         ),
              //         const Spacer(),
              //         IconButton(
              //           onPressed: () {
              //             showShiftLocationDialog(context);
              //           },
              //           icon: Icon(
              //             Icons.navigate_next_outlined,
              //           ),
              //         ),
              //       ],
              //     ),
              //   ),
              // ),
              // Deactivate Customer
              // InkWell(
              //   onTap: () => showDeactivateCustomersDialog(context),
              //   child: Container(
              //     margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              //     padding: const EdgeInsets.only(left: 15, top: 9, bottom: 9),
              //     decoration: BoxDecoration(
              //       borderRadius: BorderRadius.circular(8),
              //       color: whiteFFFF,
              //     ),
              //     child: Row(
              //       children: [
              //         const CircleAvatar(
              //           backgroundColor: redDE6E6,
              //           child: ImageIcon(
              //               AssetImage(
              //                   'assets/icons/deactivateCustomer_Icon.png'),
              //               color: red70000,
              //               size: 20),
              //         ),
              //         sizedBoxWT10,
              //         Text_Widget(
              //           text: "Deactivate Customer",
              //           fontSize: font14,
              //         ),
              //         const Spacer(),
              //         IconButton(
              //           onPressed: () => showDeactivateCustomersDialog(context),
              //           icon: Icon(
              //             Icons.navigate_next_outlined,
              //           ),
              //         ),
              //       ],
              //     ),
              //   ),
              // ),
              // InkWell(
              //     onTap: () {
              //       showMarkVacationDialog(context);
              //     },
              //     child: container),
              sizedBoxHT10
            ],
          ),
        ),
      ),
    );
  }
}



// for salesExecutive info page down side 3 tab screen info ............

class CustomerDetailScreenForSalesExecutive3TabInfo extends StatelessWidget {
  final CustomerDetailsModel customer;
  CustomerDetailScreenForSalesExecutive3TabInfo({super.key,
    required this.customer,
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    var container = Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.only(left: 15, top: 9, bottom: 9),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: whiteFFFF,
      ),
      child: Row(
        children: [
          const CircleAvatar(
            backgroundColor: yellowFBE6,
            child: ImageIcon(AssetImage('assets/icons/markVacation_Img.png'),
                color: yellowD300, size: 20),
          ),
          sizedBoxWT10,
          Text_Widget(
            text: "Mark Vacation",
            fontSize: font14,
          ),
          const Spacer(),
          IconButton(
            onPressed: () {
              showMarkVacationDialog(context);
            },
            icon: Icon(
              Icons.navigate_next_outlined,
            ),
          ),
        ],
      ),
    );
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Customer Details',
        onBackPressed: () {
          Navigator.pop(context);
        },
        height: height / 12.7,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Consumer<MainProvider>(builder: (context, value, child) {
              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                margin: const EdgeInsets.all(16),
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
                    sizedBoxHT10,
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          children: [
                            sizedBoxHT10,
                            const CircleAvatar(
                              radius: 22,
                              backgroundColor: whiteFFFF,
                              backgroundImage:
                              AssetImage('assets/icons/person2_Icon.png'),
                            ),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text_Widget(
                                text:customer.customerName,
                                fontSize: font14,
                                fontweight: wt500,
                              ),
                              Text_Widget(
                                text: customer.customerPhone,
                                fontSize: font14,
                              ),
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: blueF3FF,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Row(
                                  children: [
                                    const Icon(
                                      Icons.person_2_outlined,
                                      color: blue3F9D,
                                      size: 12,
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(left: 2),
                                      child: Text_Widget(
                                        text: customer.classification,
                                        fontSize: font10,
                                        color: blue3F9D,
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        // IconTextButton_Widget(
                        //   image: 'assets/icons/edit_Icon.png',
                        //   label: 'Edit',
                        //   onPressed: () {},
                        //   backgroundColor: blue8ED0,
                        //   iconColor: whiteFFFF,
                        //   width: 70,
                        //   height: 30,
                        //   borderRadius: 4,
                        // ),
                      ],
                    ),

                    Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Container(
                            margin: const EdgeInsets.only(top: 16),
                            padding: const EdgeInsets.symmetric(
                                vertical: 8, horizontal: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: greyF4F5,
                            ),
                            child: Column(
                              children: [
                                Text_Widget(
                                    text: 'Customer Status', fontSize: font10),
                                sizedBoxHT3,
                                Text_Widget(
                                  text: 'Active',
                                  fontSize: font16,
                                  fontweight: wt700,
                                  color: greenCB00,
                                )
                              ],
                            ),
                          ),
                        ),
                        sizedBoxWT5,
                        Expanded(
                            flex: 5,
                            child: Container(
                              margin: const EdgeInsets.only(top: 16),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 6, vertical: 7),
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
                    Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text_Widget(
                                text: "Bottle Prize",
                                color: grey9B9B,
                                fontSize: font12),
                            sizedBoxHT5,
                            Text_Widget(text:customer.customerPrice.toString(), fontSize: font14),
                          ],
                        ),
                        Consumer<SalesExecutiveScreenProvider>(
                            builder: (context1, value1, child) {
                              return Expanded(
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
                                        scale: 2.4,
                                      ),
                                    ),
                                    sizedBoxWT20,
                                    InkWell(
                                      onTap: () {
                                        value1.launchWhatsApp();
                                        print('whatapp Button clicked');
                                      },
                                      child: Image.asset(
                                        'assets/whatsAppButton.png',
                                        scale: 2.5,
                                      ),
                                    ),
                                    sizedBoxWT20,
                                    InkWell(
                                      onTap: () {
                                        value1.launchPhoneDialer();
                                        print('call Button clicked');
                                      },
                                      child: Image.asset(
                                        'assets/callButton.png',
                                        scale: 2.4,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }),
                      ],
                    ),

                    sizedBoxHT10,
                    Text_Widget(
                        text: "Building Name",
                        color: grey9B9B,
                        fontSize: font12),
                    sizedBoxHT5,

                    Text_Widget(
                        text:customer.buildingName, fontSize: font14),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              sizedBoxHT10,
                              Text_Widget(
                                  text: "Region",
                                  color: grey9B9B,
                                  fontSize: font12),
                              sizedBoxHT5,
                              Text_Widget(text: customer.region, fontSize: font14),
                            ],
                          ),
                        ),
                        SizedBox(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              sizedBoxHT10,
                              Text_Widget(
                                  text: "Route",
                                  color: grey9B9B,
                                  fontSize: font12),
                              sizedBoxHT5,
                              Text_Widget(text:customer.route, fontSize: font14),
                            ],
                          ),
                        ),
                        SizedBox(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              sizedBoxHT10,
                              Text_Widget(
                                  text: "Floor",
                                  color: grey9B9B,
                                  fontSize: font12),
                              sizedBoxHT5,
                              Text_Widget(text: customer.floor, fontSize: font14),
                            ],
                          ),
                        ),
                        SizedBox(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              sizedBoxHT10,
                              Text_Widget(
                                  text: "Room Number",
                                  color: grey9B9B,
                                  fontSize: font12),
                              sizedBoxHT5,
                              Text_Widget(text: customer.roomNumber, fontSize: font14),
                            ],
                          ),
                        )
                      ],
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
                                          text: customer.enquiryId, fontSize: font14),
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
                                          text: customer.serviceDay.join(','), fontSize: font14),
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
                                          text: "12/12/2024", fontSize: font14),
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
                          Text_Widget(text: customer.whatsappNumber, fontSize: font14),
                          sizedBoxHT10,
                          Text_Widget(
                              text: "Email ID",
                              color: grey9B9B,
                              fontSize: font12),
                          sizedBoxHT5,
                          Text_Widget(
                              text: customer.email, fontSize: font14),
                          sizedBoxHT10,
                          Text_Widget(
                              text: "Location",
                              color: grey9B9B,
                              fontSize: font12),
                          sizedBoxHT5,
                          Text_Widget(text: customer.location, fontSize: font14),
                          sizedBoxHT10,
                          Text_Widget(
                              text: "Street Name",
                              color: grey9B9B,
                              fontSize: font12),
                          sizedBoxHT5,
                          Text_Widget(text: customer.streetName, fontSize: font14),
                          sizedBoxHT10,
                          Text_Widget(
                              text: "Main Road",
                              color: grey9B9B,
                              fontSize: font12),
                          sizedBoxHT5,
                          Text_Widget(text: customer.mainRoad, fontSize: font14),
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
                                        text: "Salesman Name",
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
                                        text: customer.addedByName,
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
                              text: customer.previousSupplier, fontSize: font14),
                          sizedBoxHT10,
                          Text_Widget(
                              text: "Remarks",
                              color: grey9B9B,
                              fontSize: font12),
                          sizedBoxHT5,
                          Text_Widget(
                              text: customer.remarks,
                              fontSize: font14),
                        ],
                      ),

                    // InkWell(
                    //   onTap: () {
                    //     value.toggle(); // Toggle function from provider
                    //   },
                    //   child: Container(
                    //       margin: EdgeInsets.symmetric(vertical: 8),
                    //       padding: const EdgeInsets.all(5),
                    //       width: width / 1.2,
                    //       alignment: Alignment.center,
                    //       decoration: BoxDecoration(
                    //         borderRadius: BorderRadius.circular(8),
                    //         color: greyF4F5,
                    //       ),
                    //       child: Row(
                    //         mainAxisAlignment: MainAxisAlignment.center,
                    //         children: [
                    //           Text_Widget(
                    //             text: value.isExpanded
                    //                 ? 'View Less'
                    //                 : 'View More',
                    //             fontSize: font16,
                    //             color: blue3F9D,
                    //           ),
                    //         ],
                    //       )),
                    // ),
                  ],
                ),
              );
            }),

         Visibility(
           visible: false,
           child: Column(
             children: [
               Padding(
                 padding: const EdgeInsets.symmetric(horizontal: 16),
                 child: Row(
                   children: [
                     Expanded(
                       child: InkWell(
                         onTap: () {
                           Navigator.push(
                             context,
                             MaterialPageRoute(
                                 builder: (context) => ActivityScreen()),
                           );
                         },
                         child: Container(
                           padding: const EdgeInsets.only(left: 15),
                           decoration: BoxDecoration(
                             borderRadius: BorderRadius.circular(14),
                             color: whiteFFFF,
                           ),
                           child: Row(
                             children: [
                               Text_Widget(
                                 text: "Activity",
                                 fontSize: font14,
                               ),
                               const Spacer(),
                               IconButton(
                                 onPressed: () {
                                   Navigator.push(
                                     context,
                                     MaterialPageRoute(
                                         builder: (context) => ActivityScreen()),
                                   );
                                 },
                                 icon: Icon(
                                   Icons.navigate_next_outlined,
                                 ),
                               ),
                             ],
                           ),
                         ),
                       ),
                     ),
                     sizedBoxWT5,
                     Expanded(
                       child: InkWell(
                         onTap: () {
                           Navigator.push(
                             context,
                             MaterialPageRoute(
                                 builder: (context) => SalesScreen()),
                           );
                         },
                         child: Container(
                           padding: const EdgeInsets.only(left: 15),
                           decoration: BoxDecoration(
                             borderRadius: BorderRadius.circular(14),
                             color: whiteFFFF,
                           ),
                           child: Row(
                             children: [
                               Text_Widget(
                                 text: "Sales",
                                 fontSize: font14,
                               ),
                               const Spacer(),
                               IconButton(
                                 onPressed: () {
                                   Navigator.push(
                                     context,
                                     MaterialPageRoute(
                                         builder: (context) => SalesScreen()),
                                   );
                                 },
                                 icon: Icon(
                                   Icons.navigate_next_outlined,
                                 ),
                               ),
                             ],
                           ),
                         ),
                       ),
                     ),
                   ],
                 ),
               ),
               Consumer<ServiceAgreementProviderForSE>(
                   builder: (context55,serviceProvider, child) {
                     return InkWell(
                       onTap: () {
                         serviceProvider.fetchServiceAgreementsForCustomer(customer.customerId,"NEW");
                         Navigator.push(
                           context,
                           MaterialPageRoute(
                               builder: (context) => ServiceAgreementsScreen(customerId: customer.customerId,)),
                           // builder: (context) => ServiceAgreementSE()),
                         );
                       },
                       child: Container(
                         margin:
                         const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                         padding: const EdgeInsets.only(left: 15, top: 9, bottom: 9),
                         decoration: BoxDecoration(
                           borderRadius: BorderRadius.circular(8),
                           color: whiteFFFF,
                         ),
                         child: Row(
                           children: [
                             const CircleAvatar(
                               backgroundColor: greenFCE6,
                               child: ImageIcon(
                                   AssetImage(
                                       'assets/icons/serviceAgreements_Icon.png'),
                                   color: greenE100,
                                   size: 20),
                             ),
                             sizedBoxWT10,
                             Text_Widget(
                               text: "Service Agreements",
                               fontSize: font14,
                             ),
                             const Spacer(),
                             IconButton(
                               onPressed: () {
                                 Navigator.push(
                                   context,
                                   MaterialPageRoute(
                                       builder: (context) =>
                                           ServiceAgreementsScreen(customerId: customer.customerId,)),
                                 );
                               },
                               icon: Icon(
                                 Icons.navigate_next_outlined,
                               ),
                             ),
                           ],
                         ),
                       ),
                     );
                   }),
               Consumer<MainProvider>(builder: (context, value, child) {
                 return InkWell(
                   onTap: () {
                     // value.updateServiceItem('Extra');
                     Navigator.push(
                       context,
                       MaterialPageRoute(
                           builder: (context) => InhandProductsForExecutive()),
                     );
                   },
                   child: Container(
                     margin:
                     const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                     padding: const EdgeInsets.only(left: 15, top: 9, bottom: 9),
                     decoration: BoxDecoration(
                       borderRadius: BorderRadius.circular(8),
                       color: whiteFFFF,
                     ),
                     child: Row(
                       children: [
                         const CircleAvatar(
                           backgroundColor: violet00DA,
                           child: ImageIcon(
                               AssetImage('assets/icons/inHandIcon.png'),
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
                             Navigator.push(
                               context,
                               MaterialPageRoute(
                                   builder: (context) =>
                                       InhandProductsForExecutive()),
                             );
                           },
                           icon: Icon(
                             Icons.navigate_next_outlined,
                           ),
                         ),
                       ],
                     ),
                   ),
                 );
               }),
               InkWell(
                 onTap: () {
                   // Navigator.push(
                   //   context,
                   //   MaterialPageRoute(builder: (context) => PhoneOrderScreen()),
                   // );
                 },
                 child: Container(
                   margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                   padding: const EdgeInsets.only(left: 15, top: 9, bottom: 9),
                   decoration: BoxDecoration(
                     borderRadius: BorderRadius.circular(8),
                     color: whiteFFFF,
                   ),
                   child: Row(
                     children: [
                       const CircleAvatar(
                         backgroundColor: blueF0FF,
                         child: ImageIcon(AssetImage('assets/icons/order.png'),
                             color: blue66FF, size: 23),
                       ),
                       sizedBoxWT10,
                       Text_Widget(
                         text: "Phone Order",
                         fontSize: font14,
                       ),
                       const Spacer(),
                       IconButton(
                         onPressed: () {
                           // Navigator.push(
                           //   context,
                           //   MaterialPageRoute(
                           //       builder: (context) => PhoneOrderScreen()),
                           // );
                         },
                         icon: Icon(
                           Icons.navigate_next_outlined,
                         ),
                       ),
                     ],
                   ),
                 ),
               ),
               InkWell(
                 onTap: () => showServiceRequestDialog(context),
                 child: Container(
                   margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                   padding: const EdgeInsets.only(left: 15, top: 9, bottom: 9),
                   decoration: BoxDecoration(
                     borderRadius: BorderRadius.circular(8),
                     color: whiteFFFF,
                   ),
                   child: Row(
                     children: [
                       const CircleAvatar(
                         backgroundColor: Color(0xFFFFF5EC),
                         child: ImageIcon(
                             AssetImage('assets/icons/power-service.png'),
                             color: red70000,
                             size: 20),
                       ),
                       sizedBoxWT10,
                       Text_Widget(
                         text: "Service",
                         fontSize: font14,
                       ),
                       const Spacer(),
                       IconButton(
                         onPressed: () => showServiceRequestDialog(context),
                         icon: Icon(
                           Icons.navigate_next_outlined,
                         ),
                       ),
                     ],
                   ),
                 ),
               ),

               ///shift location
               InkWell(
                 onTap: () {
                   showShiftLocationDialog(context);
                 },
                 child: Container(
                   margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                   padding: const EdgeInsets.only(left: 15, top: 9, bottom: 9),
                   decoration: BoxDecoration(
                     borderRadius: BorderRadius.circular(8),
                     color: whiteFFFF,
                   ),
                   child: Row(
                     children: [
                       const CircleAvatar(
                         backgroundColor: blueFAFC,
                         child: ImageIcon(
                             AssetImage('assets/icons/shiftCustomer_Icon.png'),
                             color: blueC6E1,
                             size: 20),
                       ),
                       sizedBoxWT10,
                       Text_Widget(
                         text: "Shift Location",
                         fontSize: font14,
                       ),
                       const Spacer(),
                       IconButton(
                         onPressed: () {
                           showShiftLocationDialog(context);
                         },
                         icon: Icon(
                           Icons.navigate_next_outlined,
                         ),
                       ),
                     ],
                   ),
                 ),
               ),
               // Deactivate Customer
               // InkWell(
               //   onTap: () => showDeactivateCustomersDialog(context),
               //   child: Container(
               //     margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
               //     padding: const EdgeInsets.only(left: 15, top: 9, bottom: 9),
               //     decoration: BoxDecoration(
               //       borderRadius: BorderRadius.circular(8),
               //       color: whiteFFFF,
               //     ),
               //     child: Row(
               //       children: [
               //         const CircleAvatar(
               //           backgroundColor: redDE6E6,
               //           child: ImageIcon(
               //               AssetImage(
               //                   'assets/icons/deactivateCustomer_Icon.png'),
               //               color: red70000,
               //               size: 20),
               //         ),
               //         sizedBoxWT10,
               //         Text_Widget(
               //           text: "Deactivate Customer",
               //           fontSize: font14,
               //         ),
               //         const Spacer(),
               //         IconButton(
               //           onPressed: () => showDeactivateCustomersDialog(context),
               //           icon: Icon(
               //             Icons.navigate_next_outlined,
               //           ),
               //         ),
               //       ],
               //     ),
               //   ),
               // ),
               InkWell(
                   onTap: () {
                     showMarkVacationDialog(context);
                   },
                   child: container),
             ],
           ),
         ),
            sizedBoxHT10
          ],
        ),
      ),
    );
  }
}
