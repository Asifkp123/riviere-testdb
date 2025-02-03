import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Driver/Provider/Driver_provider.dart';
import 'package:riviere/Modules/Sales%20Executive/Dialogs/showMarkVacationDialog.dart';
import 'package:riviere/Modules/Sales%20Executive/serviceAgreements_Screen.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/views/EditCustomerProfileScreen/editCustomerDetails.dart';
import 'package:riviere/Widgets/textWidget/dropDownButton_Widget.dart';

import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Providers/MainProvider.dart';
import '../../../../../../Widgets/TextFormField_Widget.dart';
import '../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../../Widgets/buttonWidgets/iconTextButton_Widget.dart';
import '../../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../../../Widgets/customizedFormField2.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../Driver/views/salesmanAssigned/ServiceAgreementDriver/ServiceAgrementDriver.dart';
import '../../../../../Sales Executive/Dialogs/deactivateCustomersDialog.dart';
import '../../../../../Sales Executive/Dialogs/showShiftLocationDialog.dart';
import '../../../../../Sales Executive/activity_Screen.dart';
import '../../../../../Sales Executive/phoneOrder_Screen.dart';
import '../../../../../Sales Executive/sales_Screen.dart';
import '../PhoneOrderFroCustomer/PhoneOrderCustomer.dart';
import 'in_hand_product_for_salesman.dart';

class CustomerDetailsScreenForSalesman extends StatelessWidget {
  CustomerDetailsScreenForSalesman({super.key, this.showEditButton = false});
  final bool? showEditButton;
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
            }
            //  => showMarkVacationDialog(context)
            ,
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
                        sizedBoxWT10,
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text_Widget(
                              text: 'Muhammed Al Waris P ',
                              fontSize: font14,
                              fontweight: wt500,
                            ),
                            Text_Widget(
                              text: '+0548392361',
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
                                      text: 'Residence Customer',
                                      fontSize: font10,
                                      color: blue3F9D,
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ],
                        ),
                        Spacer(),
                        showEditButton == true
                            ? IconTextButton_Widget(
                                image: 'assets/icons/edit_Icon.png',
                                label: 'Edit',
                                onPressed: () {
                                  callNext(
                                      EditCustomerProfileScreen(), context);
                                },
                                backgroundColor: blue8ED0,
                                iconColor: whiteFFFF,
                                width: 70,
                                height: 30,
                                borderRadius: 4,
                              )
                            : SizedBox(),
                      ],
                    ),

                    Row(
                      children: [
                        FittedBox(
                          child: Container(
                            margin: const EdgeInsets.only(top: 16),
                            padding: const EdgeInsets.symmetric(
                                vertical: 11, horizontal: 20),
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
                          child: Container(
                            margin: const EdgeInsets.only(top: 16),
                            padding: const EdgeInsets.symmetric(
                                vertical: 11, horizontal: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: greyF4F5,
                            ),
                            child: Column(
                              children: [
                                Text_Widget(
                                    text: 'Weekly Average Consumption',
                                    fontSize: font10),
                                sizedBoxHT3,
                                Text_Widget(
                                  text: '2',
                                  fontSize: font16,
                                  fontweight: wt700,
                                  color: blue8ED0,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    sizedBoxHT10,
                    Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text_Widget(
                                text: "Five Gallon Bottle Prize",
                                color: grey9B9B,
                                fontSize: font12),
                            sizedBoxHT5,
                            Text_Widget(text: "6.5 AED", fontSize: font14),
                          ],
                        ),
                        Expanded(
                          child: Consumer<DriverProvider>(
                              builder: (context1, value1, child) {
                            return Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                InkWell(
                                  onTap: () {
                                    value1.launchGoogleMaps();
                                  },
                                  child: Image.asset(
                                    'assets/mapButton.png',
                                    scale: 2.40,
                                  ),
                                ),
                                sizedBoxWT20,
                                InkWell(
                                  onTap: () {
                                    print('whatapp Button clicked');
                                    value1.launchWhatsApp();
                                  },
                                  child: Image.asset(
                                    'assets/whatsAppButton.png',
                                    scale: 2.5,
                                  ),
                                ),
                                sizedBoxWT20,
                                InkWell(
                                  onTap: () {
                                    print('call Button clicked');
                                    value1.launchPhoneDialer();
                                  },
                                  child: Image.asset(
                                    'assets/callButton.png',
                                    scale: 2.35,
                                  ),
                                ),
                              ],
                            );
                          }),
                        ),
                      ],
                    ),

                    sizedBoxHT10,
                    Text_Widget(
                        text: "Building Name",
                        color: grey9B9B,
                        fontSize: font12),
                    sizedBoxHT5,

                    Text_Widget(
                        text: "Shadhiya STC Building", fontSize: font14),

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
                              Text_Widget(text: "Dubai", fontSize: font14),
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
                              Text_Widget(text: "105", fontSize: font14),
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
                              Text_Widget(text: "12", fontSize: font14),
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
                              Text_Widget(text: "313", fontSize: font14),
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
                              SizedBox(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    sizedBoxHT10,
                                    Text_Widget(
                                        text: "Bottle Price",
                                        color: grey9B9B,
                                        fontSize: font12),
                                    sizedBoxHT5,
                                    Text_Widget(
                                        text: "6.5 AED", fontSize: font14),
                                  ],
                                ),
                              ),
                              SizedBox(
                                width: width / 3.88,
                              ),
                              SizedBox(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  // mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    sizedBoxHT10,
                                    Text_Widget(
                                        text: "Customer ID",
                                        color: grey9B9B,
                                        fontSize: font12),
                                    sizedBoxHT5,
                                    Text_Widget(
                                        text: "12313", fontSize: font14),
                                  ],
                                ),
                              )
                            ],
                          ),
                          Row(
                            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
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
                                        text: "Monday", fontSize: font14),
                                  ],
                                ),
                              ),
                              SizedBox(
                                width: width / 3.88,
                              ),
                              SizedBox(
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
                              )
                            ],
                          ),
                          sizedBoxHT10,
                          Text_Widget(
                              text: "WhatsApp Number",
                              color: grey9B9B,
                              fontSize: font12),
                          sizedBoxHT5,
                          Text_Widget(text: "+027741491", fontSize: font14),
                          sizedBoxHT10,
                          Text_Widget(
                              text: "Email ID",
                              color: grey9B9B,
                              fontSize: font12),
                          sizedBoxHT5,
                          Text_Widget(
                              text: "customer@gmail.com", fontSize: font14),
                          sizedBoxHT10,
                          Text_Widget(
                              text: "Location",
                              color: grey9B9B,
                              fontSize: font12),
                          sizedBoxHT5,
                          Text_Widget(text: "Location Name", fontSize: font14),
                          sizedBoxHT10,
                          Text_Widget(
                              text: "Street Name",
                              color: grey9B9B,
                              fontSize: font12),
                          sizedBoxHT5,
                          Text_Widget(text: "Street Name", fontSize: font14),
                          sizedBoxHT10,
                          Text_Widget(
                              text: "Main Road",
                              color: grey9B9B,
                              fontSize: font12),
                          sizedBoxHT5,
                          Text_Widget(text: "Road Name", fontSize: font14),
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
            // Padding(
            //   padding: const EdgeInsets.symmetric(horizontal: 16),
            //   child: Row(
            //     children: [
            //       Expanded(
            //         child: InkWell(
            //           onTap: () {
            //             Navigator.push(
            //               context,
            //               MaterialPageRoute(
            //                   builder: (context) => ActivityScreen()),
            //             );
            //           },
            //           child: Container(
            //             padding: const EdgeInsets.only(left: 15),
            //             decoration: BoxDecoration(
            //               borderRadius: BorderRadius.circular(14),
            //               color: whiteFFFF,
            //             ),
            //             child: Row(
            //               children: [
            //                 Text_Widget(
            //                   text: "Activity",
            //                   fontSize: font14,
            //                 ),
            //                 const Spacer(),
            //                 IconButton(
            //                   onPressed: () {
            //                     Navigator.push(
            //                       context,
            //                       MaterialPageRoute(
            //                           builder: (context) => ActivityScreen()),
            //                     );
            //                   },
            //                   icon: Icon(
            //                     Icons.navigate_next_outlined,
            //                   ),
            //                 ),
            //               ],
            //             ),
            //           ),
            //         ),
            //       ),
            //       sizedBoxWT5,
            //       Expanded(
            //         child: InkWell(
            //           onTap: () {
            //             Navigator.push(
            //               context,
            //               MaterialPageRoute(
            //                   builder: (context) => SalesScreen()),
            //             );
            //           },
            //           child: Container(
            //             padding: const EdgeInsets.only(left: 15),
            //             decoration: BoxDecoration(
            //               borderRadius: BorderRadius.circular(14),
            //               color: whiteFFFF,
            //             ),
            //             child: Row(
            //               children: [
            //                 Text_Widget(
            //                   text: "Sales",
            //                   fontSize: font14,
            //                 ),
            //                 const Spacer(),
            //                 IconButton(
            //                   onPressed: () {
            //                     Navigator.push(
            //                       context,
            //                       MaterialPageRoute(
            //                           builder: (context) => SalesScreen()),
            //                     );
            //                   },
            //                   icon: Icon(
            //                     Icons.navigate_next_outlined,
            //                   ),
            //                 ),
            //               ],
            //             ),
            //           ),
            //         ),
            //       ),
            //     ],
            //   ),
            // ),
            Consumer<MainProvider>(builder: (context, value, child) {
              return InkWell(
                onTap: () {
                  // value.updateServiceItem('Extra');
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => ServiceAgreementsScreenDriver()),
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
                                    ServiceAgreementsScreenDriver()),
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
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => PhoneOrderScreenCustomer()),
                );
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
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => PhoneOrderScreenCustomer()),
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
                      text: "Service Request",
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
            InkWell(
              onTap: () {
                callNext(const InHandProductForSalesman(), context);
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
            InkWell(
              onTap: () {
                showRegisterComplaintDialog(context);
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
                      backgroundColor: Color.fromARGB(26, 227, 0, 0),
                      child: ImageIcon(
                          AssetImage(
                            'assets/images/complaints.png',
                          ),
                          color: red30000,
                          size: 20),
                    ),
                    sizedBoxWT10,
                    Text_Widget(
                      text: "Register Complaint",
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
            sizedBoxHT10,
          ],
        ),
      ),
    );
  }

  void showRegisterComplaintDialog(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    List<String> selectedComplaints = [];

    int bottleCount = 0;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          insetPadding: const EdgeInsets.symmetric(horizontal: 15),
          backgroundColor: whiteF1F1,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
          child: StatefulBuilder(
            builder: (context, setState) {
              return Container(
                width: width,
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: const Text(
                          'Register Complaint',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: [
                          _buildSelectableComplaintType(
                              context, setState, selectedComplaints, 'Quality'),
                          _buildSelectableComplaintType(
                              context, setState, selectedComplaints, 'Service'),
                          _buildSelectableComplaintType(
                              context, setState, selectedComplaints, 'Leaking'),
                          _buildSelectableComplaintType(
                              context, setState, selectedComplaints, 'Cooler'),
                          _buildSelectableComplaintType(context, setState,
                              selectedComplaints, 'Replacement'),
                        ],
                      ),
                      sizedBoxHT10,
                      const DropDownButton_Widget(
                        items: ['Five Gallon Bottle', '350 ml'],
                        label: 'Five Gallon Bottle',
                      ),
                      sizedBoxHT10,
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 10),
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            Text_Widget(
                              text: 'Bottle Count',
                              fontSize: 14,
                              fontweight: wt400,
                              color: black1111,
                            ),
                            Spacer(),
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  if (bottleCount > 0) {
                                    bottleCount--;
                                  }
                                });
                              },
                              child: Container(
                                height: 30,
                                width: 30,
                                decoration: const BoxDecoration(
                                  color: blueF3FF,
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(Icons.remove, size: 20),
                              ),
                            ),
                            SizedBox(width: 8,),
                            Text_Widget(
                              text: '$bottleCount',
                              fontSize: 17,
                              fontweight: wt400,
                              color: black1111,
                            ),
                            SizedBox(width: 8,),
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  bottleCount++;
                                });
                              },
                              child: Container(
                                height: 30,
                                width: 30,
                                decoration: const BoxDecoration(
                                  color: blueF3FF,
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(Icons.add),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      Container(
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: TextField(
                          maxLines: 3,
                          decoration: InputDecoration(
                            hintText: "Brief the Complaint",
                            hintStyle: TextStyle(
                                color: grey5454,
                                fontWeight: wt400,
                                fontSize: 14),
                            border: OutlineInputBorder(
                              borderSide: BorderSide.none,
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                          ),
                        ),
                      ),
                      sizedBoxHT20,
                      Row(
                        children: [
                          Expanded(
                            child: SecondaryButton_Widget(
                                text: 'Cancel',
                                onPressed: () {
                                  back(context);
                                }),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: PrimaryButton_Widget(
                                text: 'Submit',
                                onPressed: () {
                                  back(context);
                                }),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildSelectableComplaintType(BuildContext context,
      StateSetter setState, List<String> selectedComplaints, String complaint) {
    bool isSelected = selectedComplaints.contains(complaint);

    return InkWell(
      onTap: () {
        setState(() {
          if (isSelected) {
            selectedComplaints.remove(complaint);
          } else {
            selectedComplaints.add(complaint);
          }
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: whiteFFFF,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text_Widget(
              text: complaint,
              fontSize: 14,
              fontweight: wt400,
              color: black1111,
            ),
            const SizedBox(width: 8),
            GestureDetector(
              onTap: () {
                setState(() {
                  if (isSelected) {
                    selectedComplaints.remove(complaint);
                  } else {
                    selectedComplaints.add(complaint);
                  }
                });
              },
              child: Container(
                width: 16,
                height: 16,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: blue3F9D,
                    width: 1,
                  ),
                  shape: BoxShape.circle,
                  color: isSelected ? blue3F9D : Colors.transparent,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
