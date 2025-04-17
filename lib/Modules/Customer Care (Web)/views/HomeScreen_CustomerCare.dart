import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/CustomerCareWebMainProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/pendingTasksProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Container/Information_TransparentContainer.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Container/Offers_TransparentContainer.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Container/waterCombinations_TransparentContainer.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/showDialogs/ExistingCustomer_showDialog.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/showDialogs/addNewCustomer.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/AdvancedSearch.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/ExistingCustomer_Details.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/PendingTasksForCustomerCare/pendingTasksHomeFor_CustomerCare.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/active_customers_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/callLoggs/call_loggs.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/serviceAgrementScreen/service_agremen_screen.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'activities_custom_tab_care_web.dart';

class HomeScreen_CustomerCare extends StatelessWidget {
  const HomeScreen_CustomerCare({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;


    return Scaffold(
      // backgroundColor: whiteF7F7,
      body: Stack(
        children: [
          Container(
            height: height / 1,
            width: width / 1,
            decoration: BoxDecoration(
              image: DecorationImage(
                  image: AssetImage("assets/WaterDrop.gif"), fit: BoxFit.cover),
              color: red30000.withAlpha(5),
            ),
            child: Consumer2<CustomerCareWebMainProvider,PendingTasksProvider>(
              builder: (context,carePro,pendingTaskPro,value) {
                return Column(
                  children: [
                    // 1st container
                    Container(
                      height: height / 9,
                      width: width / 1,
                      color: whiteFFFF,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Image.asset(
                              "assets/riviere.png",
                              scale: 3,
                            ),
                            Row(
                              children: [
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text_Widget(
                                      text: "Muhammed Naushad Para...",
                                      fontSize: font11,
                                      fontweight: wt600,
                                      color: blue3F9D,
                                    ),
                                    Text_Widget(
                                      text: " +971 2-8765432",
                                      fontSize: font11,
                                      fontweight: wt600,
                                      color: blue3F9D,
                                    )
                                  ],
                                ),
                                CircleAvatar(
                                  backgroundColor: whiteFFFF,
                                  child: Image.asset(
                                    "assets/person.png",
                                    scale: 2,
                                  ),
                                )
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    // 2nd container
                    Container(
                      width: width / 1,
                      height: height / 10,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.only(
                              bottomLeft: Radius.circular(20),
                              bottomRight: Radius.circular(20)),
                          // color: blue3F9D,
                          color: const Color(0xFF122CB1),
                          image: new DecorationImage(
                            image: new AssetImage("assets/waterImageAppBar.png"),
                            fit: BoxFit.fill,
                          )),
                      child: Center(
                        child: Text_Widget(
                          text:
                              "Like water, great support should be clear, essential, and reach everyone who needs it.",
                          fontSize: font18,
                          fontweight: wt600,
                          color: whiteFFFF,
                        ),
                      ),
                    ),
                    //3rd Container
                    Column(
                      children: [
                        Container(
                          padding: EdgeInsets.only(left: 45, right: 45, top: 120),
                          child: Row(
                            children: [
                              Column(
                                children: [
                                  InkWell(
                                    // onTap: callNext(
                                    //     ExistingCustomer_Details(), context),
                                    child:
                                    Container(
                                      height: height / 12,
                                      width: width / 2.25,
                                      decoration: BoxDecoration(
                                          color: whiteFFFF,
                                          borderRadius: BorderRadius.circular(12)),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            // Text_Widget(
                                            //   text: "Mobile Number or CustomerID",
                                            //   fontSize: font10,
                                            //   fontweight: wt400,
                                            //   color: grey5454,
                                            // ),
                                            Expanded(
                                              child: TextFormField(
                                                controller: carePro.searchController,
                                                // focusNode: _focusNode,
                                                style: TextStyle(fontSize: font10, fontWeight: wt400, color: grey5454),
                                                decoration: InputDecoration(
                                                  hintText: carePro.isTyping ? "" : "Mobile Number or CustomerID",
                                                  hintStyle: TextStyle(fontSize: font10, fontWeight: wt400, color: grey5454),
                                                  border: InputBorder.none,
                                                ),
                                              ),
                                            ),
                                            InkWell(
                                              onTap: () async {
                                                if(carePro.searchController.text.isNotEmpty){
                                                  // carePro.transferData();
                                                var result =   await carePro.fetchCustomerDetails(carePro.searchController.text);
                                                if (result != null && carePro.customerDetails != null) {
                                                  String? region = result['REGION']; // Extract region from result
                                                  String? cusID = result['CUSTOMER_ID']; // Extract region from result
                                                  carePro.getAllProducts(region);
                                                  callNext(
                                                    ExistingCustomer_Details(
                                                      customer: cusID!,
                                                      region: region!, // Pass the extracted region
                                                    ),
                                                    context,
                                                  );
                                                }
                                                }

                                              },
                                              child: Container(
                                                width: width / 12,
                                                height: height / 20,
                                                decoration: BoxDecoration(
                                                    color: blue3F9D,
                                                    borderRadius:
                                                        BorderRadius.circular(15)),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    Text_Widget(
                                                      text: "Search",
                                                      fontSize: font10,
                                                      fontweight: wt500,
                                                      color: whiteFFFF,
                                                    ),
                                                    sizedBoxWT3,
                                                    Icon(
                                                      Icons.search,
                                                      color: whiteFFFF,
                                                      size: 15,
                                                    )
                                                  ],
                                                ),
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  sizedBoxHT10,
                                  Row(
                                    children: [
                                      InkWell(
                                        onTap: () {
                                          carePro.fetchInitalActivities("TICKET");
                                          callNext(ActivitiesCustomTabCareWeb(), context);
                                          print("Navigate to activities");
                                        },
                                        child: Container(
                                          width: width / 7.1,
                                          height: height / 16,
                                          decoration: BoxDecoration(
                                              color: whiteFFFF,
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              boxShadow: [
                                                BoxShadow(
                                                  color:
                                                      Colors.grey.withOpacity(0.5),
                                                  spreadRadius: -4,
                                                  blurRadius: 13,
                                                  offset: Offset(0, 5),
                                                ),
                                              ]),
                                          // color: whiteFFFF,
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Image.asset(
                                                "assets/icons/activities.png",
                                                scale: 5.5,
                                              ),
                                              sizedBoxWT5,
                                              Text_Widget(
                                                text: "Activiteis",
                                                fontSize: font11,
                                                fontweight: wt600,
                                                color: black0000,
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                      sizedBoxWT10,
                                      InkWell(
                                        onTap: () {
                                          ///asif
                                          pendingTaskPro.fetchInitalPendingTasks("CALL_BACK");

                                          callNext(
                                              const PendingTasksHomeForCustomerCare(),
                                              context);
                                        },
                                        child: Container(
                                          width: width / 7.1,
                                          height: height / 16,
                                          decoration: BoxDecoration(
                                              color: whiteFFFF,
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              boxShadow: [
                                                BoxShadow(
                                                  color:
                                                      Colors.grey.withOpacity(0.5),
                                                  spreadRadius: -4,
                                                  blurRadius: 13,
                                                  offset: Offset(0, 5),
                                                ),
                                              ]),
                                          // color: whiteFFFF,
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Image.asset(
                                                "assets/icons/pendingTaskBlue.png",
                                                scale: 5.5,
                                              ),
                                              sizedBoxWT5,
                                              Text_Widget(
                                                text: "Pending Task",
                                                fontSize: font11,
                                                fontweight: wt600,
                                                color: black0000,
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                      sizedBoxWT10,
                                      InkWell(
                                        onTap: () {
                                          callNext(
                                              ActiveCustomersScreen(), context);
                                        },
                                        child: Container(
                                          width: width / 7.1,
                                          height: height / 16,
                                          decoration: BoxDecoration(
                                              color: whiteFFFF,
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              boxShadow: [
                                                BoxShadow(
                                                  color:
                                                      Colors.grey.withOpacity(0.5),
                                                  spreadRadius: -4,
                                                  blurRadius: 13,
                                                  offset: Offset(0, 5),
                                                ),
                                              ]),
                                          // color: whiteFFFF,
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Image.asset(
                                                "assets/icons/activeCustomers.png",
                                                scale: 5.5,
                                              ),
                                              sizedBoxWT5,
                                              Text_Widget(
                                                text: "Active Customers",
                                                fontSize: font11,
                                                fontweight: wt600,
                                                color: black0000,
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  sizedBoxHT15,
                                  Row(
                                    children: [
                                      InkWell(
                                        onTap: () {
                                          callNext(CallLoggs(), context);
                                        },
                                        child: Container(
                                          width: width / 4.6,
                                          height: height / 16,
                                          decoration: BoxDecoration(
                                              color: whiteFFFF,
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              boxShadow: [
                                                BoxShadow(
                                                  color:
                                                      Colors.grey.withOpacity(0.5),
                                                  spreadRadius: -4,
                                                  blurRadius: 13,
                                                  offset: Offset(0, 5),
                                                ),
                                              ]),
                                          // color: whiteFFFF,
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Image.asset(
                                                "assets/icons/call_log.png",
                                                scale: 5.5,
                                              ),
                                              sizedBoxWT5,
                                              Text_Widget(
                                                text: "Call Logs",
                                                fontSize: font11,
                                                fontweight: wt600,
                                                color: black0000,
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                      sizedBoxWT10,
                                      InkWell(
                                        onTap: () {
                                          carePro.getOffersForCC();
                                          showGeneralDialog(
                                            barrierLabel: "Label",
                                            barrierDismissible: true,
                                            barrierColor:
                                                Colors.black.withOpacity(0.5),
                                            transitionDuration:
                                                Duration(milliseconds: 700),
                                            context: context,
                                            pageBuilder: (context, anim1, anim2) {
                                              return Align(
                                                alignment: Alignment.bottomCenter,
                                                child:
                                                    Offers_TransparentContainer(),
                                              );
                                            },
                                            transitionBuilder:
                                                (context, anim1, anim2, child) {
                                              return SlideTransition(
                                                position: Tween(
                                                        begin: Offset(0, 1),
                                                        end: Offset(0, 0))
                                                    .animate(anim1),
                                                child: child,
                                              );
                                            },
                                          );

                                          // showDialog(
                                          //   context: context,
                                          //   builder: (context) {
                                          //     return Information_TransparentContainer();
                                          //   },
                                          // );
                                        },
                                        child: Container(
                                          width: width / 4.6,
                                          height: height / 16,
                                          decoration: BoxDecoration(
                                              color: whiteFFFF,
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              boxShadow: [
                                                BoxShadow(
                                                  color:
                                                      Colors.grey.withOpacity(0.5),
                                                  spreadRadius: -4,
                                                  blurRadius: 13,
                                                  offset: Offset(0, 5),
                                                ),
                                              ]),
                                          // color: whiteFFFF,
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Image.asset(
                                                "assets/icons/offers.png",
                                                scale: 5.5,
                                              ),
                                              sizedBoxWT5,
                                              Text_Widget(
                                                text: "Offers",
                                                fontSize: font11,
                                                fontweight: wt600,
                                                color: black0000,
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  )
                                ],
                              ),
                              sizedBoxWT10,
                              // next column
                              Column(
                                children: [
                                  InkWell(
                                    onTap: () {
                                      callNext(AdvancedSearch(), context);
                                    },
                                    child: Container(
                                      height: height / 12,
                                      width: width / 2.25,
                                      decoration: BoxDecoration(
                                          color: blueF3FF,
                                          borderRadius: BorderRadius.circular(12)),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Image.asset(
                                              "assets/icons/AdvancedSearch.png",
                                              scale: 5.5,
                                            ),
                                            sizedBoxWT8,
                                            Text_Widget(
                                              text: "Advanced Search",
                                              fontSize: font12,
                                              fontweight: wt600,
                                              color: blue3F9D,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  sizedBoxHT10,
                                  Row(
                                    children: [
                                      InkWell(
                                        onTap: () {
                                          showDialog(
                                            context: context,
                                            builder: (context) {
                                              return ExistingCustomer_showDialog(region: '',);
                                            },
                                          );
                                        },
                                        child: Container(
                                          width: width / 7.1,
                                          height: height / 16,
                                          decoration: BoxDecoration(
                                              color: whiteFFFF,
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              boxShadow: [
                                                BoxShadow(
                                                  color:
                                                      Colors.grey.withOpacity(0.5),
                                                  spreadRadius: -4,
                                                  blurRadius: 13,
                                                  offset: Offset(0, 5),
                                                ),
                                              ]),
                                          // color: whiteFFFF,
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Icon(
                                                Icons.person_2_outlined,
                                                color: blue3F9D,
                                                size: 20,
                                              ),
                                              sizedBoxWT5,
                                              Text_Widget(
                                                text: "Existing Customer",
                                                fontSize: font11,
                                                fontweight: wt600,
                                                color: black0000,
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                      sizedBoxWT10,
                                      InkWell(
                                        onTap: () {
                                          carePro.getRegionsForAddNewCustomer();
                                          carePro.fetchAllProducts();
                                          carePro.fetchCoupons();();
                                          callNext(AddNewCustomerScreen(), context);
                                        },
                                        child: Container(
                                          width: width / 7.1,
                                          height: height / 16,
                                          decoration: BoxDecoration(
                                              color: whiteFFFF,
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              boxShadow: [
                                                BoxShadow(
                                                  color:
                                                      Colors.grey.withOpacity(0.5),
                                                  spreadRadius: -4,
                                                  blurRadius: 13,
                                                  offset: Offset(0, 5),
                                                ),
                                              ]),
                                          // color: whiteFFFF,
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Image.asset(
                                                "assets/icons/NewCustomer.png",
                                                scale: 5.5,
                                              ),
                                              sizedBoxWT5,
                                              Text_Widget(
                                                text: "New Customer",
                                                fontSize: font11,
                                                fontweight: wt600,
                                                color: black0000,
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                      sizedBoxWT10,
                                      InkWell(
                                        onTap: () {

                                          callNext(ServiceAgremenScreen(), context);
                                        },
                                        child: Container(
                                          width: width / 7.1,
                                          height: height / 16,
                                          decoration: BoxDecoration(
                                              color: whiteFFFF,
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              boxShadow: [
                                                BoxShadow(
                                                  color:
                                                      Colors.grey.withOpacity(0.5),
                                                  spreadRadius: -4,
                                                  blurRadius: 13,
                                                  offset: Offset(0, 5),
                                                ),
                                              ]),
                                          // color: whiteFFFF,
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Image.asset(
                                                "assets/icons/agreement.png",
                                                scale: 5.5,
                                              ),
                                              sizedBoxWT5,
                                              Text_Widget(
                                                text: "Agreements",
                                                fontSize: font11,
                                                fontweight: wt600,
                                                color: black0000,
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  sizedBoxHT15,
                                  Row(
                                    children: [
                                      InkWell(
                                        onTap: () {
                                          showGeneralDialog(
                                            barrierLabel: "Label",
                                            barrierDismissible: true,
                                            barrierColor:
                                                Colors.black.withOpacity(0.5),
                                            transitionDuration:
                                                Duration(milliseconds: 700),
                                            context: context,
                                            pageBuilder: (context, anim1, anim2) {
                                              return Align(
                                                alignment: Alignment.bottomCenter,
                                                child:
                                                    Information_TransparentContainer(),
                                              );
                                            },
                                            transitionBuilder:
                                                (context, anim1, anim2, child) {
                                              return SlideTransition(
                                                position: Tween(
                                                        begin: Offset(0, 1),
                                                        end: Offset(0, 0))
                                                    .animate(anim1),
                                                child: child,
                                              );
                                            },
                                          );

                                          // showDialog(
                                          //   context: context,
                                          //   builder: (context) {
                                          //     return Information_TransparentContainer();
                                          //   },
                                          // );
                                        },
                                        child: Container(
                                          width: width / 4.6,
                                          height: height / 16,
                                          decoration: BoxDecoration(
                                              color: whiteFFFF,
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              boxShadow: [
                                                BoxShadow(
                                                  color:
                                                      Colors.grey.withOpacity(0.5),
                                                  spreadRadius: -4,
                                                  blurRadius: 13,
                                                  offset: Offset(0, 5),
                                                ),
                                              ]),
                                          // color: whiteFFFF,
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Icon(
                                                Icons.info,
                                                color: blue3F9D,
                                                size: 20,
                                              ),
                                              sizedBoxWT5,
                                              Text_Widget(
                                                text: "Information",
                                                fontSize: font11,
                                                fontweight: wt600,
                                                color: black0000,
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                      sizedBoxWT10,
                                      InkWell(
                                        onTap: () {
                                          showGeneralDialog(
                                            barrierLabel: "Label",
                                            barrierDismissible: true,
                                            barrierColor:
                                                Colors.black.withOpacity(0.5),
                                            transitionDuration:
                                                Duration(milliseconds: 700),
                                            context: context,
                                            pageBuilder: (context, anim1, anim2) {
                                              return Align(
                                                alignment: Alignment.bottomCenter,
                                                child:
                                                    waterCombinations_TransparentContainer(),
                                              );
                                            },
                                            transitionBuilder:
                                                (context, anim1, anim2, child) {
                                              return SlideTransition(
                                                position: Tween(
                                                        begin: Offset(0, 1),
                                                        end: Offset(0, 0))
                                                    .animate(anim1),
                                                child: child,
                                              );
                                            },
                                          );

                                          // showDialog(
                                          //   context: context,
                                          //   builder: (context) {
                                          //     return Information_TransparentContainer();
                                          //   },
                                          // );
                                        },
                                        child: Container(
                                          width: width / 4.6,
                                          height: height / 16,
                                          decoration: BoxDecoration(
                                              color: whiteFFFF,
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              boxShadow: [
                                                BoxShadow(
                                                  color:
                                                      Colors.grey.withOpacity(0.5),
                                                  spreadRadius: -4,
                                                  blurRadius: 13,
                                                  offset: Offset(0, 5),
                                                ),
                                              ]),
                                          // color: whiteFFFF,
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Icon(
                                                Icons.water_drop,
                                                color: blue3F9D,
                                                size: 20,
                                              ),
                                              sizedBoxWT5,
                                              Text_Widget(
                                                text: "Water Combinations",
                                                fontSize: font11,
                                                fontweight: wt600,
                                                color: black0000,
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.only(top: 50),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Stack(
                                children: [
                                  Container(
                                    padding: EdgeInsets.only(right: 20, top: 20),
                                    child: Container(
                                      width: width / 4.6,
                                      height: height / 11,
                                      decoration: BoxDecoration(
                                          color: whiteFFFF,
                                          borderRadius: BorderRadius.circular(8),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.grey.withOpacity(0.5),
                                              spreadRadius: -4,
                                              blurRadius: 13,
                                              offset: Offset(0, 5),
                                            ),
                                          ]),
                                      // color: whiteFFFF,
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          CircleAvatar(
                                            backgroundColor: blue3F9D,
                                            child: Icon(
                                              Icons.person_2_outlined,
                                              color: whiteFFFF,
                                              size: 20,
                                            ),
                                            radius: 15,
                                          ),
                                          sizedBoxWT5,
                                          Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text_Widget(
                                                text: "10250",
                                                fontSize: font12,
                                                fontweight: wt500,
                                                color: blue3F9D,
                                              ),
                                              Text_Widget(
                                                text: "Muhammed Faris KK",
                                                fontSize: font10,
                                                fontweight: wt500,
                                                color: blue3F9D,
                                              ),
                                            ],
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                      right: 8,
                                      top: 8,
                                      child: Icon(
                                        Icons.cancel,
                                        color: blue8ED0,
                                      )),
                                ],
                              ),
                              // sizedBoxWT20,
                              Stack(
                                children: [
                                  Container(
                                    padding: EdgeInsets.only(right: 20, top: 20),
                                    child: Container(
                                      width: width / 4.6,
                                      height: height / 11,
                                      decoration: BoxDecoration(
                                          color: whiteFFFF,
                                          borderRadius: BorderRadius.circular(8),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.grey.withOpacity(0.5),
                                              spreadRadius: -4,
                                              blurRadius: 13,
                                              offset: Offset(0, 5),
                                            ),
                                          ]),
                                      // color: whiteFFFF,
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          const CircleAvatar(
                                            backgroundColor: blue3F9D,
                                            child: Icon(
                                              Icons.person_2_outlined,
                                              color: whiteFFFF,
                                              size: 20,
                                            ),
                                            radius: 15,
                                          ),
                                          sizedBoxWT5,
                                          Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text_Widget(
                                                text: "10341",
                                                fontSize: font12,
                                                fontweight: wt500,
                                                color: blue3F9D,
                                              ),
                                              Text_Widget(
                                                text: "Ozil Mahmood PP",
                                                fontSize: font10,
                                                fontweight: wt500,
                                                color: blue3F9D,
                                              ),
                                            ],
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                      right: 8,
                                      top: 8,
                                      child: Icon(
                                        Icons.cancel,
                                        color: blue8ED0,
                                      )),
                                ],
                              ),
                              // sizedBoxWT20,
                              Stack(
                                children: [
                                  Container(
                                    padding: EdgeInsets.only(right: 20, top: 20),
                                    child: Container(
                                      width: width / 4.6,
                                      height: height / 11,
                                      decoration: BoxDecoration(
                                          color: whiteFFFF,
                                          borderRadius: BorderRadius.circular(8),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.grey.withOpacity(0.5),
                                              spreadRadius: -4,
                                              blurRadius: 13,
                                              offset: Offset(0, 5),
                                            ),
                                          ]),
                                      // color: whiteFFFF,
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          CircleAvatar(
                                            backgroundColor: blue3F9D,
                                            child: Icon(
                                              Icons.person_2_outlined,
                                              color: whiteFFFF,
                                              size: 20,
                                            ),
                                            radius: 15,
                                          ),
                                          sizedBoxWT5,
                                          Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text_Widget(
                                                text: "11809",
                                                fontSize: font12,
                                                fontweight: wt500,
                                                color: blue3F9D,
                                              ),
                                              Text_Widget(
                                                text: "Zayan Faris KK",
                                                fontSize: font10,
                                                fontweight: wt500,
                                                color: blue3F9D,
                                              ),
                                            ],
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                      right: 8,
                                      top: 8,
                                      child: Icon(
                                        Icons.cancel,
                                        color: blue8ED0,
                                      )),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                );
              }
            ),
          ),
        ],
      ),
    );
  }
}
