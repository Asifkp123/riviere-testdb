import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Modules/Driver/views/salesmanAssigned/ServiceAgreementDriver/ServiceAgrementDriver.dart';
import 'package:riviere/Modules/SalesManager/views/Customers/views/Customer%20HomeScreen/Customer%20Details/CustomerDetails_Sales.dart';
import 'package:riviere/Modules/SalesManager/views/drivers/views/inhandProduct_For_Driver.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';

import '../../../../../../../Constants/SizedBox.dart';
import '../../../../../../../Constants/fontWeights.dart';
import '../../../../../../../Constants/myColors.dart';
import '../../../../../../../Constants/my_functions.dart';
import '../../../../../../../Widgets/TextFormField_Widget.dart';
import '../../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../../Salesman/controllers/customerDetailScreenController.dart';
import '../../../../../../Salesman/controllers/serviceAgreementController.dart';
import '../../../../../../Salesman/views/customerScreen/views/PhoneOrderFroCustomer/ServiceAgreementForCustomerDetails/ServiceAgreementForCustomerDetails.dart';
import '../../../../../../Salesman/views/customerScreen/views/customerDetailsScreen/salesScreen_ForSalesman.dart';
import '../../../../drivers/views/serviceAgreement/serviceAgreementDriver.dart';
import '../addCustomer.dart';
import 'CustomerDetails_Activity.dart';
import 'Phone Orders/phoneOrders_Customers.dart';

class ActiveCustomerDetails extends StatelessWidget {
  final String customerName;
  final String customerMobileNumber;
  final String customerBuildingName;
  final String customerRoute;
  final String customerFloor;
  final String customerRoomNumber;
  final String customerWhatsAppNumber;
  final String customerEmail;
  final String customerStreetName;
  final String customerMainRoade;
  final String customerLocation;
  final String customerId;
  final String customerRegion;
  final String serviceDay;
  final String addedBy;
   const ActiveCustomerDetails({super.key,
   required this.customerName,
   required this.customerMobileNumber,
   required this.customerBuildingName,
   required this.customerRoute,
   required this.customerFloor,
   required this.customerRoomNumber,
   required this.customerWhatsAppNumber,
   required this.customerEmail,
   required this.customerStreetName,
   required this.customerMainRoade,
   required this.customerLocation,
   required this.customerId,
   required this.customerRegion,
   required this.serviceDay,
   required this.addedBy,
   });

  @override
  Widget build(BuildContext context) {
    var width=MediaQuery.of(context).size.width;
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
                      builder: (context,value,child) {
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
                                      text: customerName,
                                      fontSize: 14,
                                      fontweight: wt600,
                                    ),
                                    Text_Widget(
                                      text: customerMobileNumber,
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
                              text: customerBuildingName,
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
                                      text: customerRegion,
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
                                      text: customerRoute,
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
                                      text: customerFloor,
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
                                      text: customerRoomNumber,
                                      fontSize: 14,
                                      fontweight: wt400,
                                      color: black1111,
                                    ),
                                  ],
                                )
                              ],
                            ),
                            // sizedBoxHT15,
                            // Text_Widget(
                            //   text: 'Five Gallon Bottle Prize',
                            //   fontSize: 12,
                            //   fontweight: wt400,
                            //   color: grey9B9B,
                            // ),
                            // sizedBoxHT5,
                            // Text_Widget(
                            //   text: '6.5 AED',
                            //   fontSize: 14,
                            //   fontweight: wt400,
                            //   color: black1111,
                            // ),
                            if (value.isDriverExpanded)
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
                                                  text: customerId, fontSize: font14),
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
                                                  text: serviceDay, fontSize: font14),
                                            ],
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        child: SizedBox(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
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
                                  Text_Widget(text: customerWhatsAppNumber, fontSize: font14),
                                  sizedBoxHT10,
                                  Text_Widget(
                                      text: "Email ID",
                                      color: grey9B9B,
                                      fontSize: font12),
                                  sizedBoxHT5,
                                  Text_Widget(
                                      text: customerEmail, fontSize: font14),
                                  sizedBoxHT10,
                                  Text_Widget(
                                      text: "Location",
                                      color: grey9B9B,
                                      fontSize: font12),
                                  sizedBoxHT5,
                                  Text_Widget(text: customerLocation, fontSize: font14),
                                  sizedBoxHT10,
                                  Text_Widget(
                                      text: "Street Name",
                                      color: grey9B9B,
                                      fontSize: font12),
                                  sizedBoxHT5,
                                  Text_Widget(text: customerStreetName, fontSize: font14),
                                  sizedBoxHT10,
                                  Text_Widget(
                                      text: "Main Road",
                                      color: grey9B9B,
                                      fontSize: font12),
                                  sizedBoxHT5,
                                  Text_Widget(text: customerMainRoade, fontSize: font14),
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
                                                text: addedBy,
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
                                value.toggleDriver(); // Toggle function from provider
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
                                        text: value.isDriverExpanded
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
                      }
                    ),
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
                      child: Consumer<CustomerDetailsProvider>(
                          builder: (context25,customerPro,child) {
                          return InkWell(
                                              onTap: () {
                                                print("testttt");
                                                customerPro.fetchCustomerActivities(customerId);
                          callNext( CustomerDetailsActivity(from: "55555",customerId: customerId,), context);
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
                                                customerPro.fetchSalesForCustomer(customerId,firstDate,endDate);
                                                callNext(SalesScreenForSalesman(customerId: customerId,), context);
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
                      serviceProvider.fetchServiceAgreementsForCustomer(customerId,"NEW");
                      //for service agreement screen
                      callNext(ServiceAgreementsScreenCustomerDetails(customerId: customerId,), context);
                      // callNext(ServiceAgreementDriver(), context);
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
              ///in hand product
              InkWell(
                onTap: () {
                  callNext(InhandProductForDriver(), context)  ;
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
                              color:  violet100DA,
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
              ///phone order
              Consumer<CustomerDetailsProvider>(
                  builder: (context25,customerPro,child) {
                  return InkWell(
                    onTap: () {
                      DateTime day = DateTime.now();
                      DateTime firstDate = DateTime(day.year, day.month, day.day);
                      DateTime endDate = DateTime(day.year, day.month, day.day, 23, 59, 59, 999);
                      customerPro.phoneOrderFromDate='';
                      customerPro.phoneOrderToDate='';
                      customerPro.fetchPhoneOrdersForCustomerDetailsById(customerId,);
                      callNext( PhoneOrdersForCustomer(customerId: customerId,), context);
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
              // sizedBoxHT10,
              // ///shift customer
              // GestureDetector(
              //   onTap: () {
              //     showShiftCustomerDialog(context);
              //   },
              //   child: Container(
              //     padding:
              //         const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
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
              //             'assets/icons/shiftCustomer_Icon.png',
              //             color: blueC6E1,
              //             scale: 2.8,
              //           )),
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
              // ///Deactive customer
              // GestureDetector(
              //   onTap: () {
              //     showDeactivateCustomerDialog(context);
              //   },
              //   child: Container(
              //     padding:
              //         const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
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
              // sizedBoxHT10,
              // ///mark vacation
              // GestureDetector(
              //   onTap: () {
              //     showMarkVacationDialog(context);
              //   },
              //   child: Container(
              //     padding:
              //         const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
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
              //             'assets/icons/markVacation_Img.png',
              //             color: yellowD300,
              //             scale: 2.8,
              //           )),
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
              sizedBoxHT20,
            ],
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
                //       'If deactivated, the customer will not receive water supply',
                //   fontSize: 11.8,
                //   fontweight: wt500,
                //   color: black1111,
                //   textAlign: TextAlign.justify,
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
