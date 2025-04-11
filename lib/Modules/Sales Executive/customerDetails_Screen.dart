import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Sales%20Executive/activity_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/customers_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/phoneOrder_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/sales_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/serviceAgreements_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/Dialogs/showMarkVacationDialog.dart';
import 'package:riviere/Modules/Sales%20Executive/Dialogs/showShiftLocationDialog.dart';

import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../../Constants/my_functions.dart';
import '../../Providers/MainProvider.dart';
import '../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../Widgets/buttonWidgets/iconTextButton_Widget.dart';
import '../../Widgets/textWidget/texts_Widget.dart';
import '../Salesman/views/customerScreen/views/customerDetailsScreen/in_hand_product_for_salesman.dart';
import 'Dialogs/deactivateCustomersDialog.dart';
import 'inhand_products_for_executive.dart';
import 'models/EnquiryModel.dart';
import 'models/customerDetailsModel.dart';

class CustomerDetailsScreen extends StatelessWidget {
  CustomerDetailsModel? data;
   CustomerDetailsScreen({super.key,this.data});
int selectedindex =0;
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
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
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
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
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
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
                        const SizedBox(width: 10,),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text_Widget(
                              text: data!.customerName,
                              fontSize: font14,
                              fontweight: wt500,
                            ),
                            Text_Widget(
                              text: data!.customerPhone,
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
                                      text: data!.classification,
                                      fontSize: font10,
                                      color: blue3F9D,
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ],
                        ),
                         // IconTextButton_Widget(
                         //  image: 'assets/icons/edit_Icon.png',
                         //  label: 'Edit',
                         //  onPressed: () {},
                         //  backgroundColor: blue8ED0,
                         //  iconColor: whiteFFFF,
                         //  width: 70,
                         //  height: 30,
                         //  borderRadius: 4,
                         // )
                      ],
                    ),
                    Row(
                      children: [
                        Expanded(
                          flex: 1,
                          child: Container(
                            margin: const EdgeInsets.only(top: 16),
                            padding: const EdgeInsets.symmetric(
                                vertical: 11, horizontal: 5),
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
                          flex: 1,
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
                                  text: data!.weeklyConsumption.toString(),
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
                    Text_Widget(
                        text: "Building Name",
                        color: grey9B9B,
                        fontSize: font12),
                    sizedBoxHT5,

                    Text_Widget(
                        text:data!.buildingName, fontSize: font14),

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
                              Text_Widget(text: data!.region, fontSize: font14),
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
                              Text_Widget(text:data!.route, fontSize: font14),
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
                              Text_Widget(text: data!.floor, fontSize: font14),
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
                              Text_Widget(text: data!.roomNumber, fontSize: font14),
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
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                                        text: "${data!.customerPrice} AED", fontSize: font14),
                                  ],
                                ),
                              ),
                              SizedBox(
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
                                        text:data!.customerPhone, fontSize: font14),
                                  ],
                                ),
                              )
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                                        text: data!.serviceDay, fontSize: font14),
                                  ],
                                ),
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
                                        // text: "12/12/2024",
                                        text: "12/12/2024",
                                        fontSize: font14),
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
                          Text_Widget(text: data!.whatsappNumber, fontSize: font14),
                          sizedBoxHT10,
                          Text_Widget(
                              text: "Email ID",
                              color: grey9B9B,
                              fontSize: font12),
                          sizedBoxHT5,
                          Text_Widget(
                              text:data!.email.isNotEmpty?data!.email:"NIL", fontSize: font14),
                          sizedBoxHT10,
                          Text_Widget(
                              text: "Location",
                              color: grey9B9B,
                              fontSize: font12),
                          sizedBoxHT5,
                          Text_Widget(text:data!.location, fontSize: font14),
                          sizedBoxHT10,
                          Text_Widget(
                              text: "Street Name",
                              color: grey9B9B,
                              fontSize: font12),
                          sizedBoxHT5,
                          Text_Widget(text: data!.streetName, fontSize: font14),
                          sizedBoxHT10,
                          Text_Widget(
                              text: "Main Road",
                              color: grey9B9B,
                              fontSize: font12),
                          sizedBoxHT5,
                          Text_Widget(text:data!.mainRoad, fontSize: font14),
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
                                        text: data!.addedByName,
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
                              text: data!.previousSupplier, fontSize: font14),
                          sizedBoxHT10,
                          Text_Widget(
                              text: "Remarks",
                              color: grey9B9B,
                              fontSize: font12),
                          sizedBoxHT5,
                          Text_Widget(
                              text: data!.remarks,
                              fontSize: font14),
                        ],
                      ),

                    Align(
                      alignment: Alignment.center,
                      child: InkWell(
                          onTap: () {
                            value.toggle(); // Toggle function from provider
                          },
                          child: Container(
                            margin: const EdgeInsets.symmetric(vertical: 8),
                            height:height/20,
                            width:width/1,
                            decoration: BoxDecoration(
                              color: whiteF7F7,
                              borderRadius: BorderRadius.circular(10)
                            ),
                            
                            child: Center(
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
                                  Text_Widget(
                                    text: value.isExpanded ? "View Less" : "View More",
                                    fontSize: 16,
                                    color: blue3F9D,
                                    fontweight: wt500,
                                    // textAlign: TextAlign.center,
                                  ),
                                ],
                              ),
                            ),
                          )

                          // Container(
                          //     margin: EdgeInsets.symmetric(vertical: 8),
                          //     padding: const EdgeInsets.all(5),
                          //     width: width / 1.2,
                          //     alignment: Alignment.center,
                          //     decoration: BoxDecoration(
                          //       borderRadius: BorderRadius.circular(8),
                          //       color: greyF4F5,
                          //     ),
                          //     child: Row(
                          //       mainAxisAlignment: MainAxisAlignment.center,
                          //       children: [
                          //         value.isExpanded
                          //             ? Image.asset(
                          //                 'assets/icons/compactModeIcon.png',
                          //                 scale: 3,
                          //                 color: blue3F9D,
                          //               )
                          //             : Image.asset(
                          //                 'assets/icons/ExpandModeIcon.png',
                          //                 scale: 3,
                          //                 color: blue3F9D,
                          //               ),
                          //         sizedBoxWT5,
                          //         Text_Widget(
                          //           text: value.isExpanded ? 'Compact' : 'Expand',
                          //           fontSize: font16,
                          //           color: blue3F9D,
                          //         ),
                          //       ],
                          //     )),
                          ),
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
            InkWell(
              // onTap: () => Navigator.push(
              //     context,
              //     MaterialPageRoute(
              //       builder: (context) => PhoneOrderScreen(),
              //     )),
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
                      text: "Shift Customer",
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
            // InkWell(
            //   onTap: () {
            //     showDeactivateCustomersDialog(context);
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
            ///mark vacations
            InkWell(
              onTap: () {
                showMarkVacationDialog(context);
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
                      backgroundColor: yellowFBE6,
                      child: ImageIcon(
                          AssetImage('assets/icons/markVacation_Img.png'),
                          color: yellowD300,
                          size: 20),
                    ),
                    sizedBoxWT10,
                    Text_Widget(
                      text: "Mark Vacation",
                      fontSize: font14,
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: () => showMarkVacationDialog(context),
                      icon: Icon(
                        Icons.navigate_next_outlined,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            ///service agreement
            InkWell(
              onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ServiceAgreementsScreen(),
                  )),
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
                      backgroundColor: greenFCE6,
                      child: ImageIcon(
                          AssetImage('assets/icons/serviceAgreements_Icon.png'),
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
                              builder: (context) => ServiceAgreementsScreen()),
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
              onTap: () {
                callNext(const InhandProductsForExecutive(), context);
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
                      backgroundColor:violet00DA,
                      child: ImageIcon(
                          AssetImage('assets/icons/inHandIcon.png',),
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
            sizedBoxHT10,
          ],
        ),
      ),
    );
  }
}
