import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../Constants/my_functions.dart';
import '../../../Customer Care (Web)/modalClass/activityModel.dart';
import '../../../Sales Executive/models/EnquiryModel.dart';
import '../../controllers/Route_Controllers.dart';
import '../../modelsScreen/percentage_Model.dart';

class NewBuildingCustomerDetailScreen extends StatelessWidget {
  final CustomerModel enquiry;
  String addedRegion;
  NewBuildingCustomerDetailScreen({
    super.key,required this.enquiry,required this.addedRegion
  });

  String getNextDeliveryDate(List<dynamic> deliveryDays) {
    DateTime today = DateTime.now();
  
    Map<String, int> weekDays = {
      "Monday": DateTime.monday,
      "Tuesday": DateTime.tuesday,
      "Wednesday": DateTime.wednesday,
      "Thursday": DateTime.thursday,
      "Friday": DateTime.friday,
      "Saturday": DateTime.saturday,
      "Sunday": DateTime.sunday,
    };
  
    List<int> deliveryWeekDays =
        deliveryDays.map((day) => weekDays[day]!).toList();
  
    // Start from tomorrow
    DateTime nextDate = today.add(const Duration(days: 1));
  
    for (int i = 0; i < 7; i++) {
      if (deliveryWeekDays.contains(nextDate.weekday)) {
        String day = nextDate.day.toString().padLeft(2, '0');
        String month = nextDate.month.toString().padLeft(2, '0');
        String year = nextDate.year.toString();
  
        return "$day/$month/$year";
      }
      nextDate = nextDate.add(const Duration(days: 1));
    }
  
    return "";
  }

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
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Consumer<MainProvider>(builder: (context, value, child) {
                return InkWell(
                  onTap: () {
                    value.toggle(); // Toggle function from provider
                  },
                  child: AnimatedContainer(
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
                            sizedBoxWT5,
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text_Widget(
                                  text: enquiry.customerName,
                                  fontSize: font14,
                                  fontweight: wt500,
                                ),
                                Text_Widget(
                                  text: enquiry.customerPhone,
                                  fontSize: font14,
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 5),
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
                                          text:enquiry.customerCategory,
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
                              child: Consumer<RouteProvider>(
                                  builder: (context1,value1,child) {
                                    return Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        InkWell(
                                          onTap: () {
                                            print('map Button clicked');
                                            print('map Button clicked');
                                            final double latitude = enquiry.latitude?? 0.0;
                                            final double longitude = enquiry.longitude?? 0.0;
        
                                            launchMaps(latitude, longitude);
                                          },
                                          child: Image.asset(
                                            'assets/mapButton.png',
                                            scale: 2.5,
                                          ),
                                        ),
                                        sizedBoxWT20,
                                        InkWell(
                                          onTap: () {
                                            whatsappLaunch(number:enquiry.whatsappNumber, message: '');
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
                                            launchUrl(Uri.parse("tel://${enquiry.customerPhone}"));
                                            print('call Button clicked');
                                          },
                                          child: Image.asset(
                                            'assets/callButton.png',
                                            scale: 2.3,
                                          ),
                                        ),
                                      ],
                                    );
                                  }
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
                            text: enquiry.buildingName, fontSize: font14),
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
                                  Text_Widget(text: enquiry.region, fontSize: font14),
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
                                  Text_Widget(text: enquiry.routeNumber, fontSize: font14),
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
                                  Text_Widget(text: enquiry.floor, fontSize: font14),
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
                                  Text_Widget(text: enquiry.roomNumber, fontSize: font14),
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
                                              text: "Bottle Price",
                                              color: grey9B9B,
                                              fontSize: font12),
                                          sizedBoxHT5,
                                          Text_Widget(
                                              text: "6.5 AED", fontSize: font14),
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
                                              text: "Customer ID",
                                              color: grey9B9B,
                                              fontSize: font12),
                                          sizedBoxHT5,
                                          Text_Widget(
                                              text: enquiry.customerId, fontSize: font14),
                                        ],
                                      ),
                                    ),
                                  )
                                ],
                              ),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    flex: 3,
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
                                              text: enquiry.deliveryDay.join(','), fontSize: font14),
                                        ],
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 15),
                                  Expanded(
                                    flex: 2,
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
                                              text: getNextDeliveryDate(enquiry.deliveryDay), fontSize: font14),
                                        ],
                                      ),
                                  ),
                                ],
                              ),
                              sizedBoxHT10,
                              Text_Widget(
                                  text: "WhatsApp Number",
                                  color: grey9B9B,
                                  fontSize: font12),
                              sizedBoxHT5,
                              Text_Widget(text: enquiry.whatsappNumber, fontSize: font14),
                              sizedBoxHT10,
                              Text_Widget(
                                  text: "Email ID",
                                  color: grey9B9B,
                                  fontSize: font12),
                              sizedBoxHT5,
                              Text_Widget(
                                  text: enquiry.emailId, fontSize: font14),
                              sizedBoxHT10,
                              Text_Widget(
                                  text: "Location",
                                  color: grey9B9B,
                                  fontSize: font12),
                              sizedBoxHT5,
                              Text_Widget(
                                  text: enquiry.location, fontSize: font14),
                              sizedBoxHT10,
                              Text_Widget(
                                  text: "Street Name",
                                  color: grey9B9B,
                                  fontSize: font12),
                              sizedBoxHT5,
                              Text_Widget(text:enquiry.streetName, fontSize: font14),
                              sizedBoxHT10,
                              Text_Widget(
                                  text: "Main Road",
                                  color: grey9B9B,
                                  fontSize: font12),
                              sizedBoxHT5,
                              Text_Widget(text: enquiry.mainRoad, fontSize: font14),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                                            text: enquiry.addedByName,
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
                                            text: enquiry.addedByName,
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
        
                        Align(
                          alignment: Alignment.centerRight,
                          child: InkWell(
                              onTap: () {
                                value.toggle(); // Toggle function from provider
                              },
                              child: Text_Widget(
                                text:
                                value.isExpanded ? "Show Less" : "Show More",
                                fontSize: 16,
                                color: blue3F9D,
                                fontweight: wt500,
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
                  ),
                );
              }),
              // Container(
              //   padding: const EdgeInsets.only(
              //     left: 16.0,
              //   ),
              //   margin: EdgeInsets.symmetric(
              //     horizontal: 15,
              //   ),
              //   height: height / 18.7,
              //   decoration: BoxDecoration(
              //     borderRadius: BorderRadius.circular(14),
              //     color: whiteFFFF,
              //   ),
              //   child: Row(
              //     //mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              //     children: [
              //       Row(
              //         children: [
              //           Image.asset(
              //             'assets/notfolloup.png',
              //             scale: 2,
              //           ),
              //           const SizedBox(width: 10),
              //           Text_Widget(
              //             text: 'Follow-Up Not Required',
              //             fontSize: font12,
              //           )
              //         ],
              //       ),
              //       const Spacer(),
              //       EnableSwitch_Widget1(),
              //     ],
              //   ),
              // ),
              sizedBoxHT15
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
              // InkWell(
              //   onTap: () => Navigator.push(
              //       context,
              //       MaterialPageRoute(
              //         builder: (context) => PhoneOrderScreen(),
              //       )),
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
              //           backgroundColor: blueF0FF,
              //           child: ImageIcon(AssetImage('assets/icons/order.png'),
              //               color: blue66FF, size: 23),
              //         ),
              //         sizedBoxWT10,
              //         Text_Widget(
              //           text: "Phone Order",
              //           fontSize: font14,
              //         ),
              //         const Spacer(),
              //         IconButton(
              //           onPressed: () {
              //             Navigator.push(
              //               context,
              //               MaterialPageRoute(
              //                   builder: (context) => PhoneOrderScreen()),
              //             );
              //           },
              //           icon: Icon(
              //             Icons.navigate_next_outlined,
              //           ),
              //         ),
              //       ],
              //     ),
              //   ),
              // ),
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
              //           text: "Shift Customer",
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
              // InkWell(
              //   onTap: () {
              //     showMarkVacationDialog(context);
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
              //           backgroundColor: yellowFBE6,
              //           child: ImageIcon(
              //               AssetImage('assets/icons/markVacation_Img.png'),
              //               color: yellowD300,
              //               size: 20),
              //         ),
              //         sizedBoxWT10,
              //         Text_Widget(
              //           text: "Mark Vacation",
              //           fontSize: font14,
              //         ),
              //         const Spacer(),
              //         IconButton(
              //           onPressed: () => showMarkVacationDialog(context),
              //           icon: Icon(
              //             Icons.navigate_next_outlined,
              //           ),
              //         ),
              //       ],
              //     ),
              //   ),
              // ),
              // InkWell(
              //   onTap: () => Navigator.push(
              //       context,
              //       MaterialPageRoute(
              //         builder: (context) => ServiceAgreementsScreen(),
              //       )),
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
              //           backgroundColor: greenFCE6,
              //           child: ImageIcon(
              //               AssetImage('assets/icons/serviceAgreements_Icon.png'),
              //               color: greenE100,
              //               size: 20),
              //         ),
              //         sizedBoxWT10,
              //         Text_Widget(
              //           text: "Service Agreements",
              //           fontSize: font14,
              //         ),
              //         const Spacer(),
              //         IconButton(
              //           onPressed: () {
              //             Navigator.push(
              //               context,
              //               MaterialPageRoute(
              //                   builder: (context) => ServiceAgreementsScreen()),
              //             );
              //           },
              //           icon: Icon(
              //             Icons.navigate_next_outlined,
              //           ),
              //         ),
              //       ],
              //     ),
              //   ),
              // )
            ],
          ),
        ),
      ),
      // bottomNavigationBar: Padding(
      //   padding: const EdgeInsets.all(16),
      //   child: PrimaryButton_Widget(
      //       text: 'Continue',
      //       width: width / 1.1,
      //       onPressed: () {
      //         Navigator.push(
      //             context,
      //             MaterialPageRoute(
      //               builder: (context) => salesDetailsScreen(),
      //             ));
      //       }),
      // ),
    );
  }
}
