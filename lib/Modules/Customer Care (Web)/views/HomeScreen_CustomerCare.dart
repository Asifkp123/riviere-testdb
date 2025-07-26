import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/CustomerCareWebMainProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/activityLogsProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/pendingTasksProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Container/Information_TransparentContainer.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Container/Offers_TransparentContainer.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Container/waterCombinations_TransparentContainer.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/showDialogs/ExistingCustomer_showDialog.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/showDialogs/addNewCustomer.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/utils/SearchCustomerWidget.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/AdvancedSearch.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/ExistingCustomer_Details.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/PendingTasksForCustomerCare/pendingTasksHomeFor_CustomerCare.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/active_customers_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/callLoggs/call_loggs.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/loginScreen_CustomerCare.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/serviceAgrementScreen/service_agremen_screen.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Store/storeOperator/showAddStoreOperatorDialog.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/views/Inventory%20Transfer/inventory_warehouse_storemanager_web.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../Providers/MainProvider.dart';
import '../../../Providers/ServiceAgrementProvider.dart';
import '../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../Salesman/controllers/customerDetailScreenController.dart';
import '../Controllers/authProviderForCustomerCare.dart';
import '../Controllers/callback_alert_provider.dart';
import '../Controllers/home_screen_provider.dart';
import '../modalClass/customerSearch.dart';
import 'activities_custom_tab_care_web.dart';

class HomeScreen_CustomerCare extends StatefulWidget {
     HomeScreen_CustomerCare({super.key});

  @override
  State<HomeScreen_CustomerCare> createState() => _HomeScreen_CustomerCareState();
}

class _HomeScreen_CustomerCareState extends State<HomeScreen_CustomerCare> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final dbProvider = Provider.of<PendingTasksProvider>(context, listen: false);
      dbProvider.getPendingTasksHeaderCount();

      // Start listening for assigned tasks
      final alertProvider = Provider.of<CallbackAlertProvider>(context, listen: false);
      final homeProvider = Provider.of<HomeScreenProviderForCC>(context, listen: false);
      print(homeProvider.agentId);
      print("c");
      alertProvider.callbackAssignedListenAlert(homeProvider.agentId, context);
    });
  }

  @override
  void dispose() {
    // Stop the Firestore listener when leaving the page
    final alertProvider = Provider.of<CallbackAlertProvider>(context, listen: false);
    alertProvider.disposeListener();
    super.dispose();
  }

  Widget build(BuildContext context) {
    final servicePro = Provider.of<ServiceAgreementProvider>(context);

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
              image: const DecorationImage(
                  image: AssetImage("assets/WaterDrop.gif"), fit: BoxFit.cover,opacity: 0.2),
              color: Colors.white.withAlpha(5),
            ),
            child: Consumer5<CustomerCareWebMainProvider,PendingTasksProvider,ActivityLogsProvider,CustomerDetailsProvider,SalesExecutiveProvider>(
              builder: (context1,carePro,pendingTaskPro,activityLogPro,custDetailPro,salesExePro,value) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // 1st container
                    Container(
                      height: height / 9,
                      width: width / 1,
                      color: whiteFFFF,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Consumer<HomeScreenProviderForCC>(
                            builder: (context,val,child) {
                            return Row(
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
                                          text: val. agentName.length > 20 ? "${val.agentName.substring(0, 20)}..." : val.agentName,
                                          // text: "Muhammed Naushad Para...",
                                          fontSize: font11,
                                          fontweight: wt600,
                                          color: blue3F9D,
                                        ),
                                        Text_Widget(
                                          text: val.agentPhone,
                                          fontSize: font11,
                                          fontweight: wt600,
                                          color: blue3F9D,
                                        )
                                      ],
                                    ),
                                    InkWell(
                                      onTap: () {
                                        showProfileDialog(context, val.agentName, val.agentPhone);

                                      },
                                      child: CircleAvatar(
                                        backgroundColor: whiteFFFF,
                                        child: Image.asset(
                                          "assets/person.png",
                                          scale: 2,
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              ],
                            );
                          }
                        ),
                      ),
                    ),
                    // 2nd container
                    Container(
                      width: width / 1,
                      height: height / 10,
                      decoration: BoxDecoration(
                          borderRadius: const BorderRadius.only(
                              bottomLeft: Radius.circular(30),
                              bottomRight: Radius.circular(30)),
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
                          fontSize: font20,
                          fontweight: wt600,
                          color: whiteFFFF,
                        ),
                      ),
                    ),
                    //3rd Container
                    Align(
                      alignment:Alignment.center,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.only(left: 45, right: 45, top: 120),
                            child:
                            // Row(
                            //   children: [
                            //     Column(
                            //       children: [
                            //         Container(
                            //           height: height / 12,
                            //           width: width / 2.25,
                            //           decoration: BoxDecoration(
                            //               color: whiteFFFF,
                            //               borderRadius: BorderRadius.circular(12)),
                            //           child: Padding(
                            //             padding: const EdgeInsets.symmetric(
                            //                 horizontal: 10),
                            //             child: Row(
                            //               mainAxisAlignment:
                            //                   MainAxisAlignment.spaceBetween,
                            //               children: [
                            //                 // Text_Widget(
                            //                 //   text: "Mobile Number or CustomerID",
                            //                 //   fontSize: font10,
                            //                 //   fontweight: wt400,
                            //                 //   color: grey5454,
                            //                 // ),
                            //                 // Consumer<CustomerDetailsProvider>(
                            //                 //     builder: (context2,customerPro,child) {
                            //                 //     return InkWell(
                            //                 //       onTap: () async {
                            //                 //         if (carePro.searchController.text.isNotEmpty) {
                            //                 //           carePro.tempCustomerMessageController.clear();
                            //                 //           carePro.messageController.clear();
                            //                 //           carePro.notifyListeners();
                            //                 //
                            //                 //
                            //                 //           var customers = await carePro.fetchCustomerDetailsNewStructure(carePro.searchController.text, context);
                            //                 //           if (customers != null && customers.isNotEmpty) { // Ensure customers is not null and not empty
                            //                 //             String? region = customers.first['REGION']?.toString() ?? '-'; // Convert to String
                            //                 //             String? cusID = customers.first['CUSTOMER_ID']?.toString() ?? '-'; // Convert to String
                            //                 //
                            //                 //             // Ensure all parameters to setCustomerID are Strings
                            //                 //             carePro.setCustomerID(
                            //                 //               cusID,
                            //                 //               context,
                            //                 //               (carePro.customers.isNotEmpty ? carePro.customers.first['REGION']?.toString() ?? '-' : '-'),
                            //                 //               (carePro.customers.isNotEmpty ? carePro.customers.first['ROUTE_ID']?.toString() ?? '-' : '-'),
                            //                 //               (carePro.customers.isNotEmpty ? carePro.customers.first['ROUTE_NUMBER']?.toString() ?? '-' : '-'),
                            //                 //             );
                            //                 //
                            //                 //             print("customer id ... ${activityLogPro.selectedCustomerID}");
                            //                 //             carePro.fetchConsumptionHistory(activityLogPro.selectedCustomerID);
                            //                 //             carePro.getGreetingMessage();
                            //                 //             carePro.getAllProducts(region);
                            //                 //             activityLogPro.applyInitalActivityLogs("");
                            //                 //             activityLogPro.fetchLastThreeActivityLogs(activityLogPro.selectedCustomerID);
                            //                 //             activityLogPro.getUserName();
                            //                 //             await customerPro.loadInHandProductData(activityLogPro.selectedCustomerID);
                            //                 //
                            //                 //             callNext(
                            //                 //               ExistingCustomer_Details(
                            //                 //                 customer: activityLogPro.selectedCustomerID,
                            //                 //                 region: activityLogPro.selectedCustomerRegion,
                            //                 //                 customers: customers,
                            //                 //               ),
                            //                 //               context,
                            //                 //             );
                            //                 //           }
                            //                 //         }
                            //                 //       },
                            //                 //       child: carePro.isLoadingCustomerData?
                            //                 //       CircularProgressIndicator(color: Colors.black,)
                            //                 //           : Container(
                            //                 //         width: width / 12,
                            //                 //         height: height / 22,
                            //                 //         margin: EdgeInsets.only(right: 5),
                            //                 //         decoration: BoxDecoration(
                            //                 //             color: blue3F9D,
                            //                 //             borderRadius:
                            //                 //                 BorderRadius.circular(15)),
                            //                 //         child: Row(
                            //                 //           mainAxisAlignment:
                            //                 //               MainAxisAlignment.center,
                            //                 //           children: [
                            //                 //             Text_Widget(
                            //                 //               text: "Search",
                            //                 //               fontSize: font12,
                            //                 //               fontweight: wt500,
                            //                 //               color: whiteFFFF,
                            //                 //
                            //                 //             ),
                            //                 //             sizedBoxWT3,
                            //                 //             const Icon(
                            //                 //               Icons.search,
                            //                 //               color: whiteFFFF,
                            //                 //               size: 15,
                            //                 //             )
                            //                 //           ],
                            //                 //         ),
                            //                 //       ),
                            //                 //     );
                            //                 //   }
                            //                 // ),
                            //                 SearchCustomerWidget()
                            //               ],
                            //             ),
                            //           ),
                            //         ),
                            //         sizedBoxHT10,
                            //         Row(
                            //           children: [
                            //             InkWell(
                            //               onTap: () async {
                            //                 carePro.fetchActivityRegions();
                            //                 carePro.fetchInitalActivities("TICKET");
                            //                 carePro.fetchTicketCounts();
                            //                 carePro.fetchAllActivitiesTicketRaisedCount();
                            //                 carePro. selectedTabIndex = 0;
                            //                 carePro.isActivityFilterActive = false;
                            //                 callNext(const ActivitiesCustomTabCareWeb(), context);
                            //               },
                            //               child: Container(
                            //                 width: width / 7.1,
                            //                 height: height / 16,
                            //                 decoration: BoxDecoration(
                            //                     color: whiteFFFF,
                            //                     borderRadius:
                            //                         BorderRadius.circular(8),
                            //                     boxShadow: [
                            //                       BoxShadow(
                            //                         color: Colors.grey.withOpacity(0.5),
                            //                         spreadRadius: -4,
                            //                         blurRadius: 13,
                            //                         offset: const Offset(0, 5),
                            //                       ),
                            //                     ]),
                            //                 // color: whiteFFFF,
                            //                 child: Row(
                            //                   mainAxisAlignment:
                            //                       MainAxisAlignment.center,
                            //                   children: [
                            //                     Image.asset(
                            //                       "assets/icons/activities.png",
                            //                       scale: 5.5,
                            //                     ),
                            //                     sizedBoxWT5,
                            //                     Text_Widget(
                            //                       text: "Activities",
                            //                       fontSize: font11,
                            //                       fontweight: wt600,
                            //                       color: black0000,
                            //                     )
                            //                   ],
                            //                 ),
                            //               ),
                            //             ),
                            //             sizedBoxWT10,
                            //             Consumer2<MainProvider,PendingTasksProvider>(
                            //                 builder: (context1,mainPro,pendingTaskPro,child) {
                            //                 return InkWell(
                            //                   onTap: () {
                            //                     ///asif
                            //                     mainPro.setSelectedCategory('Call Back');
                            //                     pendingTaskPro. getPendingTasksHeaderCount();
                            //                     pendingTaskPro.fetchInitalPendingTasks("CALL_BACK",context);
                            //                     mainPro.setSecondFilter("Tickets Raised",0);
                            //                     pendingTaskPro.setCallBackAsselectedCallTypeNotifier();
                            //                     mainPro.selectFirstIndex(0,"Call Back");
                            //                     pendingTaskPro.isPendingTskFilterActive = false;
                            //                     print( pendingTaskPro.isPendingTskFilterActive);
                            //                     print("fhbghjbfvhj");
                            //                     callNext(const PendingTasksHomeForCustomerCare(), context);
                            //                   },
                            //                   child: Stack(
                            //                     clipBehavior: Clip.none,
                            //                     children: [
                            //                       Container(
                            //                         width: width / 7.1,
                            //                         height: height / 16,
                            //                         decoration: BoxDecoration(
                            //                           color: whiteFFFF,
                            //                           borderRadius: BorderRadius.circular(8),
                            //                           boxShadow: [
                            //                             BoxShadow(
                            //                               color: Colors.grey.withOpacity(0.5),
                            //                               spreadRadius: -4,
                            //                               blurRadius: 13,
                            //                               offset: const Offset(0, 5),
                            //                             ),
                            //                           ],
                            //                         ),
                            //                         child: Row(
                            //                           mainAxisAlignment: MainAxisAlignment.center,
                            //                           children: [
                            //                             Image.asset(
                            //                               "assets/icons/pendingTaskBlue.png",
                            //                               scale: 5.5,
                            //                             ),
                            //                             sizedBoxWT5,
                            //                             Text_Widget(
                            //                               text: "Pending Task",
                            //                               fontSize: font11,
                            //                               fontweight: wt600,
                            //                               color: black0000,
                            //                             ),
                            //                           ],
                            //                         ),
                            //                       ),
                            //
                            //                       // Positioned badge
                            //                       if (pendingTaskPro.totalallCount > 0)
                            //                         Positioned(
                            //                           top: 0,
                            //                           right: 1,
                            //                           child: Container(
                            //                             padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            //                             constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
                            //                             decoration: const BoxDecoration(
                            //                               color: Colors.red,
                            //                               borderRadius: BorderRadius.only(
                            //                                 topRight: Radius.circular(10),
                            //                                 bottomLeft: Radius.circular(10),),),
                            //                             child: Text(
                            //                               '${pendingTaskPro.totalallCount}',
                            //                               style: const TextStyle(
                            //                                 color: Colors.white,
                            //                                 fontSize: 10,
                            //                                 fontWeight: FontWeight.bold,
                            //                               ),
                            //                               textAlign: TextAlign.center,
                            //                             ),
                            //                           ),
                            //                         ),
                            //                     ],
                            //                   )
                            //
                            //                 );
                            //               }
                            //             ),
                            //             sizedBoxWT10,
                            //             Consumer<CustomerCareWebMainProvider>(
                            //               builder: (context1, val,child) {
                            //                 return InkWell(
                            //                   onTap: () {
                            //                     val.resetFilters();
                            //                     val.clearDateFilters();
                            //                     val.resetActiveCusFilter();
                            //                     val.refreshCustomers();
                            //                     val.isActiveCustomerFilterBool= false;
                            //                     // val.fetchInitialCustomers();
                            //                     callNext(
                            //                         ActiveCustomersScreen(), context);
                            //                   },
                            //                   child: Container(
                            //                     width: width / 7.1,
                            //                     height: height / 16,
                            //                     decoration: BoxDecoration(
                            //                         color: whiteFFFF,
                            //                         borderRadius:
                            //                             BorderRadius.circular(8),
                            //                         boxShadow: [
                            //                           BoxShadow(
                            //                             color:
                            //                                 Colors.grey.withOpacity(0.5),
                            //                             spreadRadius: -4,
                            //                             blurRadius: 13,
                            //                             offset: const Offset(0, 5),
                            //                           ),
                            //                         ]),
                            //                     // color: whiteFFFF,
                            //                     child: Row(
                            //                       mainAxisAlignment:
                            //                           MainAxisAlignment.center,
                            //                       children: [
                            //                         Image.asset(
                            //                           "assets/icons/activeCustomers.png",
                            //                           scale: 5.5,
                            //                         ),
                            //                         sizedBoxWT5,
                            //                         Text_Widget(
                            //                           text: "Active Customers",
                            //                           fontSize: font11,
                            //                           fontweight: wt600,
                            //                           color: black0000,
                            //                         )
                            //                       ],
                            //                     ),
                            //                   ),
                            //                 );
                            //               }
                            //             ),
                            //           ],
                            //         ),
                            //         sizedBoxHT15,
                            //         Row(
                            //           children: [
                            //             InkWell(
                            //               onTap: () {
                            //                 callNext( CallLoggs(fromWhere: 'home',), context);
                            //               },
                            //               child: Container(
                            //                 width: width / 4.6,
                            //                 height: height / 16,
                            //                 decoration: BoxDecoration(
                            //                     color: whiteFFFF,
                            //                     borderRadius:
                            //                         BorderRadius.circular(8),
                            //                     boxShadow: [
                            //                       BoxShadow(
                            //                         color:
                            //                             Colors.grey.withOpacity(0.5),
                            //                         spreadRadius: -4,
                            //                         blurRadius: 13,
                            //                         offset: const Offset(0, 5),
                            //                       ),
                            //                     ]),
                            //                 // color: whiteFFFF,
                            //                 child: Row(
                            //                   mainAxisAlignment:
                            //                       MainAxisAlignment.center,
                            //                   children: [
                            //                     Image.asset(
                            //                       "assets/icons/call_log.png",
                            //                       scale: 5.5,
                            //                     ),
                            //                     sizedBoxWT5,
                            //                     Text_Widget(
                            //                       text: "Call Logs",
                            //                       fontSize: font11,
                            //                       fontweight: wt600,
                            //                       color: black0000,
                            //                     )
                            //                   ],
                            //                 ),
                            //               ),
                            //             ),
                            //             sizedBoxWT10,
                            //             InkWell(
                            //               onTap: () {
                            //                 carePro.getOffersForCC();
                            //                 showGeneralDialog(
                            //                   barrierLabel: "Label",
                            //                   barrierDismissible: true,
                            //                   barrierColor:
                            //                       Colors.black.withOpacity(0.5),
                            //                   transitionDuration:
                            //                       const Duration(milliseconds: 700),
                            //                   context: context,
                            //                   pageBuilder: (context, anim1, anim2) {
                            //                     return const Align(
                            //                       alignment: Alignment.bottomCenter,
                            //                       child:
                            //                           Offers_TransparentContainer(),
                            //                     );
                            //                   },
                            //                   transitionBuilder:
                            //                       (context, anim1, anim2, child) {
                            //                     return SlideTransition(
                            //                       position: Tween(
                            //                               begin: const Offset(0, 1),
                            //                               end: const Offset(0, 0))
                            //                           .animate(anim1),
                            //                       child: child,
                            //                     );
                            //                   },
                            //                 );
                            //
                            //                 // showDialog(
                            //                 //   context: context,
                            //                 //   builder: (context) {
                            //                 //     return Information_TransparentContainer();
                            //                 //   },
                            //                 // );
                            //               },
                            //               child: Container(
                            //                 width: width / 4.6,
                            //                 height: height / 16,
                            //                 decoration: BoxDecoration(
                            //                     color: whiteFFFF,
                            //                     borderRadius:
                            //                         BorderRadius.circular(8),
                            //                     boxShadow: [
                            //                       BoxShadow(
                            //                         color:
                            //                             Colors.grey.withOpacity(0.5),
                            //                         spreadRadius: -4,
                            //                         blurRadius: 13,
                            //                         offset: const Offset(0, 5),
                            //                       ),
                            //                     ]),
                            //                 // color: whiteFFFF,
                            //                 child: Row(
                            //                   mainAxisAlignment:
                            //                       MainAxisAlignment.center,
                            //                   children: [
                            //                     Image.asset(
                            //                       "assets/icons/offers.png",
                            //                       scale: 5.5,
                            //                     ),
                            //                     sizedBoxWT5,
                            //                     Text_Widget(
                            //                       text: "Offers",
                            //                       fontSize: font11,
                            //                       fontweight: wt600,
                            //                       color: black0000,
                            //                     )
                            //                   ],
                            //                 ),
                            //               ),
                            //             ),
                            //           ],
                            //         )
                            //       ],
                            //     ),
                            //     sizedBoxWT10,
                            //     // next column
                            //     Column(
                            //       children: [
                            //         InkWell(
                            //           onTap: () {
                            //             carePro.loadMoreCount=10;
                            //             clearProValues(context);
                            //             carePro.setDeliveryDayName(null, -1); // Reset to null to show hint
                            //             carePro.toggleRegion('', ''); // Reset to empty strings
                            //             // _customerFormData.emiratesController.clear(); // Clear the controller
                            //             // _customerMessageController.clear();
                            //             callNext(const AdvancedSearch(), context);
                            //           },
                            //           child: Container(
                            //             height: height / 12,
                            //             width: width / 2.25,
                            //             decoration: BoxDecoration(
                            //                 color: blueF3FF,
                            //                 borderRadius: BorderRadius.circular(12)),
                            //             child: Padding(
                            //               padding: const EdgeInsets.symmetric(
                            //                   horizontal: 10),
                            //               child: Row(
                            //                 mainAxisAlignment:
                            //                     MainAxisAlignment.center,
                            //                 children: [
                            //                   Image.asset(
                            //                     "assets/icons/AdvancedSearch.png",
                            //                     scale: 5.5,
                            //                   ),
                            //                   sizedBoxWT8,
                            //                   Text_Widget(
                            //                     text: "Advanced Search",
                            //                     fontSize: font12,
                            //                     fontweight: wt600,
                            //                     color: blue3F9D,
                            //                   ),
                            //                 ],
                            //               ),
                            //             ),
                            //           ),
                            //         ),
                            //         sizedBoxHT10,
                            //         Row(
                            //           mainAxisAlignment: MainAxisAlignment.start,
                            //           children: [
                            //             // InkWell(
                            //             //   onTap: () {
                            //             //     showDialog(
                            //             //       context: context,
                            //             //       builder: (context) {
                            //             //         return ExistingCustomer_showDialog(region: '',);
                            //             //       },
                            //             //     );
                            //             //   },
                            //             //   child: Container(
                            //             //     width: width / 7.1,
                            //             //     height: height / 16,
                            //             //     decoration: BoxDecoration(
                            //             //         color: whiteFFFF,
                            //             //         borderRadius:
                            //             //             BorderRadius.circular(8),
                            //             //         boxShadow: [
                            //             //           BoxShadow(
                            //             //             color:
                            //             //                 Colors.grey.withOpacity(0.5),
                            //             //             spreadRadius: -4,
                            //             //             blurRadius: 13,
                            //             //             offset: Offset(0, 5),
                            //             //           ),
                            //             //         ]),
                            //             //     // color: whiteFFFF,
                            //             //     child: Row(
                            //             //       mainAxisAlignment:
                            //             //           MainAxisAlignment.center,
                            //             //       children: [
                            //             //         Icon(
                            //             //           Icons.person_2_outlined,
                            //             //           color: blue3F9D,
                            //             //           size: 20,
                            //             //         ),
                            //             //         sizedBoxWT5,
                            //             //         Text_Widget(
                            //             //           text: "Existing Customer",
                            //             //           fontSize: font11,
                            //             //           fontweight: wt600,
                            //             //           color: black0000,
                            //             //         )
                            //             //       ],
                            //             //     ),
                            //             //   ),
                            //             // ),
                            //             // sizedBoxWT10,
                            //             Consumer<SalesExecutiveProvider>(
                            //               builder: (context26, salesProvider, child) {
                            //                 return InkWell(
                            //                   onTap: () async {
                            //                     await carePro.getRegionsForAddNewCustomer();
                            //                     if(carePro.regionList.isNotEmpty) {
                            //
                            //                       salesProvider.fetchPetBottlesAndAccessories(carePro.regionList[0].regionName);
                            //                     }
                            //                     carePro.fetchAllProducts();
                            //                     carePro.fetchCoupons();
                            //                     carePro.changeTab(0, context);
                            //                     carePro.cleardata();
                            //                     carePro.jobrollSelectionFalse();
                            //                     // carePro.selectedCustomerType = '';
                            //                     // CustomerCareWebMainProvider pro = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
                            //                     carePro.fetchRoutes(context,carePro.regionList.first.regionName);
                            //                     carePro. fetchFiveGallonBottlePrice(carePro.regionList.first.regionName);
                            //                     carePro. fetchBottlePriceCalculation("0");
                            //
                            //
                            //                     callNext(const AddNewCustomerScreen(), context);
                            //                   },
                            //                   child: Container(
                            //                     width: width / 7.1,
                            //                     height: height / 16,
                            //                     decoration: BoxDecoration(
                            //                         color: whiteFFFF,
                            //                         borderRadius:
                            //                             BorderRadius.circular(8),
                            //                         boxShadow: [
                            //                           BoxShadow(
                            //                             color:
                            //                                 Colors.grey.withOpacity(0.5),
                            //                             spreadRadius: -4,
                            //                             blurRadius: 13,
                            //                             offset: const Offset(0, 5),
                            //                           ),
                            //                         ]),
                            //                     // color: whiteFFFF,
                            //                     child: Row(
                            //                       mainAxisAlignment:
                            //                           MainAxisAlignment.center,
                            //                       children: [
                            //                         Image.asset(
                            //                           "assets/icons/NewCustomer.png",
                            //                           scale: 5.5,
                            //                         ),
                            //                         sizedBoxWT5,
                            //                         Text_Widget(
                            //                           text: "Add Customer",
                            //                           fontSize: font11,
                            //                           fontweight: wt600,
                            //                           color: black0000,
                            //                         )
                            //                       ],
                            //                     ),
                            //                   ),
                            //                 );
                            //               }
                            //             ),
                            //             sizedBoxWT10,
                            //             InkWell(
                            //               onTap: () {
                            //                 servicePro.fetchInitalPendingTasks("NEW",'home',context);
                            //                 servicePro.resetPendingFilters();
                            //                 servicePro.fetchActivityRegions();
                            //                 servicePro.initializeTabOptions(context, 'home');
                            //                 servicePro.isAgreementFilterBool = false;
                            //                 callNext( ServiceAgremenScreen(fromWhere: 'home',), context);
                            //               },
                            //               child: Container(
                            //                 width: width / 7.1,
                            //                 height: height / 16,
                            //                 decoration: BoxDecoration(
                            //                     color: whiteFFFF,
                            //                     borderRadius:
                            //                         BorderRadius.circular(8),
                            //                     boxShadow: [
                            //                       BoxShadow(
                            //                         color:
                            //                             Colors.grey.withOpacity(0.5),
                            //                         spreadRadius: -4,
                            //                         blurRadius: 13,
                            //                         offset: const Offset(0, 5),
                            //                       ),
                            //                     ]),
                            //                 // color: whiteFFFF,
                            //                 child: Row(
                            //                   mainAxisAlignment:
                            //                       MainAxisAlignment.center,
                            //                   children: [
                            //                     Image.asset(
                            //                       "assets/icons/agreement.png",
                            //                       scale: 5.5,
                            //                     ),
                            //                     sizedBoxWT5,
                            //                     Text_Widget(
                            //                       text: "Agreements",
                            //                       fontSize: font11,
                            //                       fontweight: wt600,
                            //                       color: black0000,
                            //                     )
                            //                   ],
                            //                 ),
                            //               ),
                            //             ),
                            //           ],
                            //         ),
                            //         sizedBoxHT15,
                            //         Row(
                            //           children: [
                            //             Consumer<CustomerCareWebMainProvider>(
                            //               builder: (context,custCarePro,_) {
                            //                 return InkWell(
                            //                   onTap: () async{
                            //                     await custCarePro.fetchNotifications();
                            //                     showGeneralDialog(
                            //                       barrierLabel: "Label",
                            //                       barrierDismissible: true,
                            //                       barrierColor:
                            //                           Colors.black.withOpacity(0.5),
                            //                       transitionDuration:
                            //                           const Duration(milliseconds: 700),
                            //                       context: context,
                            //                       pageBuilder: (context, anim1, anim2) {
                            //                         return const Align(
                            //                           alignment: Alignment.bottomCenter,
                            //                           child:
                            //                               Information_TransparentContainer(),
                            //                         );
                            //                       },
                            //                       transitionBuilder:
                            //                           (context, anim1, anim2, child) {
                            //                         return SlideTransition(
                            //                           position: Tween(
                            //                                   begin: const Offset(0, 1),
                            //                                   end: const Offset(0, 0))
                            //                               .animate(anim1),
                            //                           child: child,
                            //                         );
                            //                       },
                            //                     );
                            //                     // showDialog(
                            //                     //   context: context,
                            //                     //   builder: (context) {
                            //                     //     return Information_TransparentContainer();
                            //                     //   },
                            //                     // );
                            //                   },
                            //                   child: Container(
                            //                     width: width / 4.6,
                            //                     height: height / 16,
                            //                     decoration: BoxDecoration(
                            //                         color: whiteFFFF,
                            //                         borderRadius:
                            //                             BorderRadius.circular(8),
                            //                         boxShadow: [
                            //                           BoxShadow(
                            //                             color:
                            //                                 Colors.grey.withOpacity(0.5),
                            //                             spreadRadius: -4,
                            //                             blurRadius: 13,
                            //                             offset: const Offset(0, 5),
                            //                           ),
                            //                         ]),
                            //                     // color: whiteFFFF,
                            //                     child: Row(
                            //                       mainAxisAlignment:
                            //                           MainAxisAlignment.center,
                            //                       children: [
                            //                         const Icon(
                            //                           Icons.info,
                            //                           color: blue3F9D,
                            //                           size: 20,
                            //                         ),
                            //                         sizedBoxWT5,
                            //                         Text_Widget(
                            //                           text: "Notification",
                            //                           fontSize: font11,
                            //                           fontweight: wt600,
                            //                           color: black0000,
                            //                         )
                            //                       ],
                            //                     ),
                            //                   ),
                            //                 );
                            //               }
                            //             ),
                            //             sizedBoxWT10,
                            //             InkWell(
                            //               onTap: () {
                            //                 showGeneralDialog(
                            //                   barrierLabel: "Label",
                            //                   barrierDismissible: true,
                            //                   barrierColor:
                            //                       Colors.black.withOpacity(0.5),
                            //                   transitionDuration:
                            //                       const Duration(milliseconds: 700),
                            //                   context: context,
                            //                   pageBuilder: (context, anim1, anim2) {
                            //                     return const Align(
                            //                       alignment: Alignment.bottomCenter,
                            //                       child:
                            //                           waterCombinations_TransparentContainer(),
                            //                     );
                            //                   },
                            //                   transitionBuilder:
                            //                       (context, anim1, anim2, child) {
                            //                     return SlideTransition(
                            //                       position: Tween(
                            //                               begin: const Offset(0, 1),
                            //                               end: const Offset(0, 0))
                            //                           .animate(anim1),
                            //                       child: child,
                            //                     );
                            //                   },
                            //                 );
                            //
                            //                 // showDialog(
                            //                 //   context: context,
                            //                 //   builder: (context) {
                            //                 //     return Information_TransparentContainer();
                            //                 //   },
                            //                 // );
                            //               },
                            //               child: Container(
                            //                 width: width / 4.6,
                            //                 height: height / 16,
                            //                 decoration: BoxDecoration(
                            //                     color: whiteFFFF,
                            //                     borderRadius:
                            //                         BorderRadius.circular(8),
                            //                     boxShadow: [
                            //                       BoxShadow(
                            //                         color:
                            //                             Colors.grey.withOpacity(0.5),
                            //                         spreadRadius: -4,
                            //                         blurRadius: 13,
                            //                         offset: const Offset(0, 5),
                            //                       ),
                            //                     ]),
                            //                 // color: whiteFFFF,
                            //                 child: Row(
                            //                   mainAxisAlignment:
                            //                       MainAxisAlignment.center,
                            //                   children: [
                            //                     const Icon(
                            //                       Icons.water_drop,
                            //                       color: blue3F9D,
                            //                       size: 20,
                            //                     ),
                            //                     sizedBoxWT5,
                            //                     Text_Widget(
                            //                       text: "Water Combinations",
                            //                       fontSize: font11,
                            //                       fontweight: wt600,
                            //                       color: black0000,
                            //                     )
                            //                   ],
                            //                 ),
                            //               ),
                            //             ),
                            //           ],
                            //         ),
                            //       ],
                            //     ),
                            //   ],
                            // ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      height: height / 12,
                                      width: width / 2.27,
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
                                            // Consumer<CustomerDetailsProvider>(
                                            //     builder: (context2,customerPro,child) {
                                            //     return InkWell(
                                            //       onTap: () async {
                                            //         if (carePro.searchController.text.isNotEmpty) {
                                            //           carePro.tempCustomerMessageController.clear();
                                            //           carePro.messageController.clear();
                                            //           carePro.notifyListeners();
                                            //
                                            //
                                            //           var customers = await carePro.fetchCustomerDetailsNewStructure(carePro.searchController.text, context);
                                            //           if (customers != null && customers.isNotEmpty) { // Ensure customers is not null and not empty
                                            //             String? region = customers.first['REGION']?.toString() ?? '-'; // Convert to String
                                            //             String? cusID = customers.first['CUSTOMER_ID']?.toString() ?? '-'; // Convert to String
                                            //
                                            //             // Ensure all parameters to setCustomerID are Strings
                                            //             carePro.setCustomerID(
                                            //               cusID,
                                            //               context,
                                            //               (carePro.customers.isNotEmpty ? carePro.customers.first['REGION']?.toString() ?? '-' : '-'),
                                            //               (carePro.customers.isNotEmpty ? carePro.customers.first['ROUTE_ID']?.toString() ?? '-' : '-'),
                                            //               (carePro.customers.isNotEmpty ? carePro.customers.first['ROUTE_NUMBER']?.toString() ?? '-' : '-'),
                                            //             );
                                            //
                                            //             print("customer id ... ${activityLogPro.selectedCustomerID}");
                                            //             carePro.fetchConsumptionHistory(activityLogPro.selectedCustomerID);
                                            //             carePro.getGreetingMessage();
                                            //             carePro.getAllProducts(region);
                                            //             activityLogPro.applyInitalActivityLogs("");
                                            //             activityLogPro.fetchLastThreeActivityLogs(activityLogPro.selectedCustomerID);
                                            //             activityLogPro.getUserName();
                                            //             await customerPro.loadInHandProductData(activityLogPro.selectedCustomerID);
                                            //
                                            //             callNext(
                                            //               ExistingCustomer_Details(
                                            //                 customer: activityLogPro.selectedCustomerID,
                                            //                 region: activityLogPro.selectedCustomerRegion,
                                            //                 customers: customers,
                                            //               ),
                                            //               context,
                                            //             );
                                            //           }
                                            //         }
                                            //       },
                                            //       child: carePro.isLoadingCustomerData?
                                            //       CircularProgressIndicator(color: Colors.black,)
                                            //           : Container(
                                            //         width: width / 12,
                                            //         height: height / 22,
                                            //         margin: EdgeInsets.only(right: 5),
                                            //         decoration: BoxDecoration(
                                            //             color: blue3F9D,
                                            //             borderRadius:
                                            //                 BorderRadius.circular(15)),
                                            //         child: Row(
                                            //           mainAxisAlignment:
                                            //               MainAxisAlignment.center,
                                            //           children: [
                                            //             Text_Widget(
                                            //               text: "Search",
                                            //               fontSize: font12,
                                            //               fontweight: wt500,
                                            //               color: whiteFFFF,
                                            //
                                            //             ),
                                            //             sizedBoxWT3,
                                            //             const Icon(
                                            //               Icons.search,
                                            //               color: whiteFFFF,
                                            //               size: 15,
                                            //             )
                                            //           ],
                                            //         ),
                                            //       ),
                                            //     );
                                            //   }
                                            // ),
                                            SearchCustomerWidget()
                                          ],
                                        ),
                                      ),
                                    ),
                                    sizedBoxWT10,
                                    InkWell(
                                      onTap: () {
                                        carePro.loadMoreCount=10;
                                        clearProValues(context);
                                        carePro.setDeliveryDayName(null, -1); // Reset to null to show hint
                                        carePro.toggleRegion('', ''); // Reset to empty strings
                                        // _customerFormData.emiratesController.clear(); // Clear the controller
                                        // _customerMessageController.clear();
                                        callNext(const AdvancedSearch(), context);
                                      },
                                      child: Container(
                                        height: height / 12,
                                        width: width / 2.27,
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
                                  ],
                                ),
                                sizedBoxHT16,
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    InkWell(
                                      onTap: () async {
                                        carePro.fetchActivityRegions();
                                        carePro.fetchInitalActivities("TICKET");
                                        carePro.fetchTicketCounts();
                                        carePro.fetchAllActivitiesTicketRaisedCount();
                                        carePro. selectedTabIndex = 0;
                                        carePro.isActivityFilterActive = false;
                                        callNext(const ActivitiesCustomTabCareWeb(), context);
                                      },
                                      child: Container(
                                        width: width / 5.8,
                                        height: height / 16,
                                        decoration: BoxDecoration(
                                            color: whiteFFFF,
                                            borderRadius:
                                            BorderRadius.circular(8),
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.grey.withOpacity(0.5),
                                                spreadRadius: -4,
                                                blurRadius: 13,
                                                offset: const Offset(0, 5),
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
                                              text: "Activities",
                                              fontSize: font11,
                                              fontweight: wt600,
                                              color: black0000,
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                    sizedBoxWT10,
                                    Consumer2<MainProvider,PendingTasksProvider>(
                                        builder: (context1,mainPro,pendingTaskPro,child) {
                                          return InkWell(
                                              onTap: () {

                                                mainPro.setSelectedCategory('Call Back');
                                                pendingTaskPro. getPendingTasksHeaderCount();
                                                pendingTaskPro.fetchInitalPendingTasks("CALL_BACK",context);
                                                mainPro.setSecondFilter("Tickets Raised",0);
                                                pendingTaskPro.setCallBackAsselectedCallTypeNotifier();
                                                mainPro.selectFirstIndex(0,"Call Back");
                                                pendingTaskPro.isPendingTskFilterActive = false;
                                                // print( pendingTaskPro.isPendingTskFilterActive);
                                                // print("fhbghjbfvhj");
                                                callNext(const PendingTasksHomeForCustomerCare(), context);
                                              },
                                              child: Stack(
                                                clipBehavior: Clip.none,
                                                children: [
                                                  Container(
                                                    width: width / 5.8,
                                                    height: height / 16,
                                                    decoration: BoxDecoration(
                                                      color: whiteFFFF,
                                                      borderRadius: BorderRadius.circular(8),
                                                      boxShadow: [
                                                        BoxShadow(
                                                          color: Colors.grey.withOpacity(0.5),
                                                          spreadRadius: -4,
                                                          blurRadius: 13,
                                                          offset: const Offset(0, 5),
                                                        ),
                                                      ],
                                                    ),
                                                    child: Row(
                                                      mainAxisAlignment: MainAxisAlignment.center,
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
                                                        ),
                                                      ],
                                                    ),
                                                  ),

                                                  // Positioned badge
                                                  if (pendingTaskPro.totalallCount > 0)
                                                    Positioned(
                                                      top: 0,
                                                      right: 1,
                                                      child: Container(
                                                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                                        constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
                                                        decoration: const BoxDecoration(
                                                          color: Colors.red,
                                                          borderRadius: BorderRadius.only(
                                                            topRight: Radius.circular(10),
                                                            bottomLeft: Radius.circular(10),),),
                                                        child: Text(
                                                          '${pendingTaskPro.totalallCount}',
                                                          style: const TextStyle(
                                                            color: Colors.white,
                                                            fontSize: 10,
                                                            fontWeight: FontWeight.bold,
                                                          ),
                                                          textAlign: TextAlign.center,
                                                        ),
                                                      ),
                                                    ),
                                                ],
                                              )

                                          );
                                        }
                                    ),
                                    sizedBoxWT10,
                                    Consumer<CustomerCareWebMainProvider>(
                                        builder: (context1, val,child) {
                                          return InkWell(
                                            onTap: () {
                                              val.resetFilters();
                                              val.clearDateFilters();
                                              val.resetActiveCusFilter();
                                              val.refreshCustomers();
                                              val.isActiveCustomerFilterBool= false;
                                              // val.fetchInitialCustomers();
                                              callNext(
                                                  ActiveCustomersScreen(), context);
                                            },
                                            child: Container(
                                              width: width / 5.8,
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
                                                      offset: const Offset(0, 5),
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
                                                    text: "Customers",
                                                    fontSize: font11,
                                                    fontweight: wt600,
                                                    color: black0000,
                                                  )
                                                ],
                                              ),
                                            ),
                                          );
                                        }
                                    ),
                                    sizedBoxWT10,
                                    Consumer<SalesExecutiveProvider>(
                                        builder: (context26, salesProvider, child) {
                                          return InkWell(
                                            onTap: () async {
                                              await carePro.getRegionsForAddNewCustomer();
                                              if(carePro.regionList.isNotEmpty) {

                                                salesProvider.fetchPetBottlesAndAccessories(carePro.regionList[0].regionName);
                                              }
                                              carePro.fetchAllProducts();
                                              carePro.fetchCoupons();
                                              carePro.changeTab(0, context);
                                              carePro.cleardata();
                                              carePro.jobrollSelectionFalse();
                                              // carePro.selectedCustomerType = '';
                                              // CustomerCareWebMainProvider pro = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
                                              carePro.fetchRoutes(context,carePro.regionList.first.regionName);
                                              carePro. fetchFiveGallonBottlePrice(carePro.regionList.first.regionName);
                                              carePro. fetchBottlePriceCalculation("0");


                                              callNext(const AddNewCustomerScreen(), context);
                                            },
                                            child: Container(
                                              width: width / 5.8,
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
                                                      offset: const Offset(0, 5),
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
                                                    text: "Add Customer",
                                                    fontSize: font11,
                                                    fontweight: wt600,
                                                    color: black0000,
                                                  )
                                                ],
                                              ),
                                            ),
                                          );
                                        }
                                    ),
                                    sizedBoxWT10,
                                    InkWell(
                                      onTap: () {
                                        servicePro.fetchInitalPendingTasks("NEW",'home',context);
                                        servicePro.resetPendingFilters();
                                        servicePro.fetchActivityRegions();
                                        servicePro.initializeTabOptions(context, 'home');
                                        servicePro.isAgreementFilterBool = false;
                                        callNext( ServiceAgremenScreen(fromWhere: 'home',), context);
                                      },
                                      child: Container(
                                        width: width / 5.8,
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
                                                offset: const Offset(0, 5),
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
                                sizedBoxHT25,
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    InkWell(
                                      onTap: () {
                                        callNext( CallLoggs(fromWhere: 'home',), context);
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
                                                offset: const Offset(0, 5),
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
                                          const Duration(milliseconds: 700),
                                          context: context,
                                          pageBuilder: (context, anim1, anim2) {
                                            return const Align(
                                              alignment: Alignment.bottomCenter,
                                              child:
                                              Offers_TransparentContainer(),
                                            );
                                          },
                                          transitionBuilder:
                                              (context, anim1, anim2, child) {
                                            return SlideTransition(
                                              position: Tween(
                                                  begin: const Offset(0, 1),
                                                  end: const Offset(0, 0))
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
                                                offset: const Offset(0, 5),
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
                                    sizedBoxWT10,
                                    Consumer<CustomerCareWebMainProvider>(
                                        builder: (context,custCarePro,_) {
                                          return InkWell(
                                            onTap: () async{
                                              await custCarePro.fetchNotifications();
                                              showGeneralDialog(
                                                barrierLabel: "Label",
                                                barrierDismissible: true,
                                                barrierColor:
                                                Colors.black.withOpacity(0.5),
                                                transitionDuration:
                                                const Duration(milliseconds: 700),
                                                context: context,
                                                pageBuilder: (context, anim1, anim2) {
                                                  return const Align(
                                                    alignment: Alignment.bottomCenter,
                                                    child:
                                                    Information_TransparentContainer(),
                                                  );
                                                },
                                                transitionBuilder:
                                                    (context, anim1, anim2, child) {
                                                  return SlideTransition(
                                                    position: Tween(
                                                        begin: const Offset(0, 1),
                                                        end: const Offset(0, 0))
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
                                                      offset: const Offset(0, 5),
                                                    ),
                                                  ]),
                                              // color: whiteFFFF,
                                              child: Row(
                                                mainAxisAlignment:
                                                MainAxisAlignment.center,
                                                children: [
                                                  const Icon(
                                                    Icons.info,
                                                    color: blue3F9D,
                                                    size: 20,
                                                  ),
                                                  sizedBoxWT5,
                                                  Text_Widget(
                                                    text: "Notification",
                                                    fontSize: font11,
                                                    fontweight: wt600,
                                                    color: black0000,
                                                  )
                                                ],
                                              ),
                                            ),
                                          );
                                        }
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
                                          const Duration(milliseconds: 700),
                                          context: context,
                                          pageBuilder: (context, anim1, anim2) {
                                            return const Align(
                                              alignment: Alignment.bottomCenter,
                                              child:
                                              waterCombinations_TransparentContainer(),
                                            );
                                          },
                                          transitionBuilder:
                                              (context, anim1, anim2, child) {
                                            return SlideTransition(
                                              position: Tween(
                                                  begin: const Offset(0, 1),
                                                  end: const Offset(0, 0))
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
                                                offset: const Offset(0, 5),
                                              ),
                                            ]),
                                        // color: whiteFFFF,
                                        child: Row(
                                          mainAxisAlignment:
                                          MainAxisAlignment.center,
                                          children: [
                                            const Icon(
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
                            )
                          ),
                          SizedBox(height: 67,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: carePro.recentSearches.asMap().entries.map((entry) {
                              int index = entry.key;
                              CustomerSearch customer = entry.value;

                              return InkWell(
                                onTap: () async {

                                  handleSearch(context, customer.customerPhone, carePro, activityLogPro, custDetailPro, salesExePro);
                                },
                                child: Padding(
                                  padding: const EdgeInsets.only(right: 20, top: 20),
                                  child: Stack(
                                    children: [
                                      Container(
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
                                              offset: const Offset(0, 5),
                                            ),
                                          ],
                                        ),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          children: [
                                            const Padding(
                                              padding: EdgeInsets.all(8.0),
                                              child: CircleAvatar(
                                                backgroundColor: blue3F9D,
                                                child: Icon(
                                                  Icons.person_2_outlined,
                                                  color: whiteFFFF,
                                                  size: 20,
                                                ),
                                                radius: 15,
                                              ),
                                            ),
                                            sizedBoxWT5,
                                            Column(
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text_Widget(
                                                  text: customer.custId,
                                                  fontSize: font12,
                                                  fontweight: wt500,
                                                  color: blue3F9D,
                                                ),
                                                Text_Widget(
                                                  text: customer.customerName,
                                                  fontSize: font10,
                                                  fontweight: wt500,
                                                  color: blue3F9D,
                                                ),
                                              ],
                                            )
                                          ],
                                        ),
                                      ),
                                      Positioned(
                                        right: 8,
                                        top: 8,
                                        child: GestureDetector(
                                          onTap: () {
                                            carePro.removeRecentSearch(index);
                                          },
                                          child: const Icon(
                                            Icons.cancel,
                                            color: blue8ED0,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }).toList(),
                          )


                        ],
                      ),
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

  void showProfileDialog(BuildContext context, String name, String phone) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        backgroundColor: Colors.white,
        child: Stack(
          children: [
            Container(
              width: 300,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 10),
                  Text_Widget(
                    text: name,
                    fontSize: 20,
                    fontweight: wt600,
                    color: black3333,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 10),
                  Text_Widget(
                    text: phone,
                    fontSize: 16,
                    color: grey6666,
                    fontweight: FontWeight.w500,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 30),
                  SecondaryButton_Widget(
                    text: "Logout",
                    onPressed: () async {
                      AuthProviderForCustomerCare log = Provider.of<AuthProviderForCustomerCare>(context, listen: false);

                      // Clear SharedPreferences
                      SharedPreferences prefs = await SharedPreferences.getInstance();
                      await prefs.clear();

                      log.usernameController.clear();
                      log.passwordController.clear();

                      // Navigate back to login screen
                      pushAndRemoveUntil(const LoginScreen_CustomerCare(), context);
                    },

                    borderColor: whiteFFFF,
                    textColor: red3B30,
                  ),
                ],
              ),
            ),
            Positioned(
              top: 10,
              right: 10,
              child: IconButton(
                icon: const Icon(Icons.close, color: Colors.black87),
                onPressed: () => Navigator.pop(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
Future<void> handleSearch(
    BuildContext context,
    String searchText,
    CustomerCareWebMainProvider carePro,
    ActivityLogsProvider activityLogPro,
    CustomerDetailsProvider customerPro,
    SalesExecutiveProvider salesProvider,
    ) async {
  print("handleSearch called with input: $searchText");
  if (searchText.isNotEmpty) {
    print("Starting search process");
    carePro.tempCustomerMessageController.clear();
    carePro.messageController.clear();
    carePro.notifyListeners();

    try {
      var customers = await carePro.fetchCustomerDetailsNewStructure(searchText, context);
      print(customers);
      // print("Customers fetched: $customers");
      if (customers != null && customers.isNotEmpty) {
        String? region = customers.first['REGION']?.toString() ?? '-';
        String? cusID = customers.first['CUSTOMER_ID']?.toString() ?? '-';
        String? routID = customers.first['ROUTE_ID']?.toString() ?? '-';
        String? routNumber = customers.first['ROUTE_NUMBER']?.toString() ?? '-';
        String? customerPrice = customers.first['CUSTOMER_PRICE']?.toString() ?? '-';
        // String? cusID = customers.first['CUSTOMER_ID']?.toString() ?? '-';


        await  carePro.setCustomerID(
          cusID,
          context,
          (region.isNotEmpty ? region ?? '-' : '-'),
          (routID.isNotEmpty ? routID ?? '-' : '-'),
          (routNumber.isNotEmpty ?routNumber ?? '-' : '-'),
          (customerPrice.isNotEmpty ?customerPrice ?? '-' : '-'),
        );

        print("Customer ID set: ${activityLogPro.selectedCustomerID}");
        carePro.fetchConsumptionHistory(activityLogPro.selectedCustomerID);
        carePro.getGreetingMessage();
        carePro.getAllProducts(region,customerPrice);
        activityLogPro.applyInitalActivityLogs("");
        activityLogPro.fetchLastThreeActivityLogs(activityLogPro.selectedCustomerID);
        activityLogPro.getUserName();
        salesProvider.fetchPetBottlesAndAccessories(carePro.regionList[0].regionName);

        await customerPro.loadInHandProductData(activityLogPro.selectedCustomerID);
        print("Navigating to ExistingCustomer_Details");
        print(activityLogPro.selectedCustomerRegion);
        callNext(
          ExistingCustomer_Details(
            customer: activityLogPro.selectedCustomerID,
            region: activityLogPro.selectedCustomerRegion,
            customers: customers,
          ),
          context,
        );
      } else {
        print("No customers found or fetch failed");
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            backgroundColor: Colors.red,
            content: Text('No customers found for the provided data.'),
            duration: Duration(seconds: 3),
          ),
        );
      }
    } catch (error) {
      print("Error in handleSearch: $error");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text('Error: $error'),
          duration: const Duration(seconds: 3),
        ),
      );
    }
  } else {
    print("Search input is empty");
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        backgroundColor: Colors.red,
        content: Text('Please enter a valid phone number or customer ID.'),
        duration: Duration(seconds: 3),
      ),
    );
  }
  // Re-request focus after search

}