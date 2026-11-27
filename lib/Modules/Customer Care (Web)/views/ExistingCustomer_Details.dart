import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/activityLogsProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/mapProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Container/ActivityLogs_Widget.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Container/ConsumptionHistory_Widget.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Container/ProductStatus_widget.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Container/ServiceAgreement_Widget.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/ThreeDropDown_Containers.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/appbarWidget/appbarWithblue.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/showDialogs/MarkVacation_showDialog.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/showDialogs/ShiftCustomer_showDialogue.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../add_customer.dart';
import '../../Salesman/controllers/customerDetailScreenController.dart';
import '../Controllers/CustomerCareWebMainProvider.dart';
import '../Widgets/otherCallForCustomerCare.dart';
import '../Widgets/raise_a_ticket_for_customer.dart';
import '../Widgets/serviceRequestForCustomerCare.dart';
import '../Widgets/showDialogs/returnProduct_showDialog.dart';
import '../Widgets/showDialogs/CancelDsrShowDialog.dart';
import 'AdvancedSearch.dart';
import 'PhoneOrderCustomerCareWeb/PhoneOrderPageCustomerCareWeb.dart';
import 'newConnectionScreen.dart';

class ExistingCustomer_Details extends StatelessWidget {
  String customer, region, from;
  final List<Map<String, dynamic>> customers;
  ExistingCustomer_Details(
      {super.key,
      required this.customer,
      required this.region,
      required this.customers,
      required this.from});

  @override
  Widget build(BuildContext context) {

    // print('whgfvqgvfwhvjhqgvd '+customers.toString());

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return WillPopScope(
      onWillPop: () async {
        return false;
      },
      child: Shortcuts(
        shortcuts: const <ShortcutActivator, Intent>{
          SingleActivator(LogicalKeyboardKey.f2): ActivateIntent(),
        },
        child: Actions(
          actions: <Type, Action<Intent>>{
            ActivateIntent: CallbackAction<ActivateIntent>(
              onInvoke: (intent) {
                print("F2 WORKING ✅");

                final careProRead = context.read<CustomerCareWebMainProvider>();
                careProRead.loadMoreCount = 10;
                clearProValues(context);
                careProRead.setDeliveryDayName(null, -1);
                careProRead.toggleRegion('', '');
                callNext(const AdvancedSearch(), context);

                return null;
              },
            ),
          },
          child: Focus(
            autofocus: true,
            child: Scaffold(
              backgroundColor: whiteF7F7,
              body: Consumer3<CustomerCareWebMainProvider, ActivityLogsProvider,
                      CustomerDetailsProvider>(
                  builder: (context2, value, value123, careDetailsPro, child) {
                return Column(
                  children: [
                    appbarWithblue(
                      from: from,
                    ),
                    Expanded(
                      child: SingleChildScrollView(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // 1st column
                            Padding(
                              padding: const EdgeInsets.only(left: 20),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  sizedBoxHT20,
                                  // customer list section
                                  Consumer3<
                                      CustomerCareWebMainProvider,
                                      ActivityLogsProvider,
                                      CustomerDetailsProvider>(
                                    builder: (context1, carePro, logsPro,
                                        careDetailsPro, child) {
                                      return SizedBox(
                                        width: width / 2.2,
                                        child: Wrap(
                                          spacing: 1,
                                          runSpacing: 10,
                                          children: carePro
                                                  .customerDataForNewStructireHome
                                                  .isEmpty
                                              ? [
                                                  Container(
                                                    width:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .width /
                                                            7,
                                                    height:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height /
                                                            17,
                                                    decoration: BoxDecoration(
                                                      color: const Color(
                                                          0xFF8ED0), // blue8ED0
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              5),
                                                    ),
                                                    child: const Center(
                                                        child: Text("No data")),
                                                  ),
                                                ]
                                              : carePro
                                                  .customerDataForNewStructireHome
                                                  .asMap()
                                                  .entries
                                                  .map((entry) {
                                                  int index = entry.key;
                                                  Map<String, dynamic>
                                                      customer = entry.value;
                                                  final bool isSelected =
                                                      carePro.selectedIndexForUserTabs ==
                                                          index;
                                                  final String customerStatus =
                                                      _resolveCustomerListStatus(
                                                          customer);
                                                  final Color statusColor =
                                                      _customerListStatusColor(
                                                          customerStatus);
                                                  // Handle CUSTOMER_PHONE as a List

                                                  print("displayPhone");
                                                  return GestureDetector(
                                                    onTap: () {
                                                      carePro.setCustomerID(
                                                        customer[
                                                            'CUSTOMER_STATUS'],
                                                        customer['CUSTOMER_ID'],
                                                        context,
                                                        customer['REGION'],
                                                        customer['ROUTE_ID'] ??
                                                            "",
                                                        customer[
                                                                'ROUTE_NUMBER'] ??
                                                            "",
                                                        customer[
                                                                'CUSTOMER_PRICE']
                                                            .toString(),
                                                        customer[
                                                                'DSR_BOTTLES'] ??
                                                            0,
                                                        customerCode: (customer[
                                                                    'CUSTOMER_CODE'] ??
                                                                '')
                                                            .toString(),
                                                      );
                                                      careDetailsPro
                                                          .loadInHandProductData(
                                                              logsPro
                                                                  .selectedCustomerID);
                                                      carePro.fetchLast3ConsumptionHistory(
                                                          logsPro
                                                              .selectedCustomerID);

                                                      carePro.fetchAllConsumptionHistory(
                                                          logsPro
                                                              .selectedCustomerID);
                                                      carePro
                                                          .getGreetingMessage();
                                                      carePro.getAllProducts(
                                                          region,
                                                          customer[
                                                                  'CUSTOMER_PRICE']
                                                              .toString());
                                                      // carePro.getCoupenProducts(region);

                                                      logsPro
                                                          .applyInitalActivityLogs(
                                                              "");
                                                      logsPro.fetchLastThreeActivityLogs(
                                                          logsPro
                                                              .selectedCustomerID);
                                                      logsPro.getUserName();

                                                      carePro
                                                          .setSelectedIndexNewStructure(
                                                              index);
                                                      logsPro.fetchLastThreeActivityLogs(
                                                          logsPro
                                                              .selectedCustomerID);
                                                      carePro.fetchCustomerDetailsForExistingCus(
                                                          logsPro
                                                              .selectedCustomerID,
                                                          collectionName:
                                                              carePro.selectedSearchType ==
                                                                      "CUSTOMER"
                                                                  ? "CUSTOMERS"
                                                                  : "ENQUIRIES");
                                                    },
                                                    child: Padding(
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                          horizontal: 10),
                                                      child: Container(
                                                        width: MediaQuery.of(
                                                                    context)
                                                                .size
                                                                .width /
                                                            5,
                                                        constraints:
                                                            BoxConstraints(
                                                          minHeight: MediaQuery
                                                                  .of(context)
                                                              .size
                                                              .height /
                                                              17,
                                                        ),
                                                        decoration:
                                                            BoxDecoration(
                                                          color: isSelected
                                                              ? blue8ED0
                                                              : Colors.white,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(5),
                                                        ),
                                                        child: Padding(
                                                          padding:
                                                              const EdgeInsets
                                                                  .symmetric(
                                                            horizontal: 10,
                                                            vertical: 5,
                                                          ),
                                                          child: Row(
                                                            children: [
                                                              CircleAvatar(
                                                                radius: 15,
                                                                backgroundColor:
                                                                    const Color(
                                                                        0xFF3F9D), // blue3F9D
                                                                child: Center(
                                                                  child: Icon(
                                                                    Icons
                                                                        .person_outline_outlined,
                                                                    color: isSelected
                                                                        ? Colors
                                                                            .white
                                                                        : Colors
                                                                            .black,
                                                                    size: 20,
                                                                  ),
                                                                ),
                                                              ),
                                                              const SizedBox(
                                                                  width: 10),
                                                              Expanded(
                                                                child: Column(
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .start,
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .center,
                                                                  children: [
                                                                    Text_Widget(
                                                                      text: customer[
                                                                              'CUSTOMER_NAME'] ??
                                                                          '',
                                                                      fontSize:
                                                                          10,
                                                                      fontweight:
                                                                          FontWeight
                                                                              .w400,
                                                                      color: isSelected
                                                                          ? Colors
                                                                              .white
                                                                          : Colors
                                                                              .black,
                                                                      maxLine:
                                                                          1,
                                                                      textOverflow:
                                                                          TextOverflow
                                                                              .ellipsis,
                                                                    ),
                                                                    Text_Widget(
                                                                      text:
                                                                          "${(customer['CUSTOMER_PHONE'] ?? '').toString()}, ${customer['REGION'] ?? ''}, ${customer['LOCATION'] ?? ''}",
                                                                      fontSize:
                                                                          8,
                                                                      fontweight:
                                                                          FontWeight
                                                                              .w500,
                                                                      color: isSelected
                                                                          ? Colors
                                                                              .white
                                                                          : Colors
                                                                              .black,
                                                                      maxLine:
                                                                          1,
                                                                      textOverflow:
                                                                          TextOverflow
                                                                              .ellipsis,
                                                                    ),
                                                                    const SizedBox(
                                                                        height:
                                                                            2),
                                                                    Container(
                                                                      padding: const EdgeInsets
                                                                          .symmetric(
                                                                        horizontal:
                                                                            6,
                                                                        vertical:
                                                                            1,
                                                                      ),
                                                                      decoration:
                                                                          BoxDecoration(
                                                                        color: isSelected
                                                                            ? Colors.white
                                                                            : statusColor.withOpacity(0.12),
                                                                        borderRadius:
                                                                            BorderRadius.circular(4),
                                                                      ),
                                                                      child:
                                                                          Text_Widget(
                                                                        text:
                                                                            customerStatus,
                                                                        fontSize:
                                                                            font11,
                                                                        fontweight:
                                                                            wt700,
                                                                        color:
                                                                            statusColor,
                                                                        maxLine:
                                                                            1,
                                                                        textOverflow:
                                                                            TextOverflow.ellipsis,
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  );
                                                }).toList(),
                                        ),
                                      );
                                    },
                                  ),
                                  sizedBoxHT25,
                                  Consumer<CustomerCareWebMainProvider>(
                                      builder: (context1, value1, child) {
                                    return Text_Widget(
                                      text: value1.getGreetingMessage(),
                                      fontSize: font10,
                                      fontweight: wt700,
                                      color: orange7100,
                                    );
                                  }),
                                  from != "CC-Manager"
                                      ? Column(children: [
                                          Consumer<ActivityLogsProvider>(
                                              builder:
                                                  (context2, value000, child) {
                                            return Text_Widget(
                                              text:
                                                  "Thank you for calling Riviere water, my name is ${value000.agentName} , How may I assist you?",
                                              fontSize: font12,
                                              fontweight: wt400,
                                              color: black1111,
                                            );
                                          }),
                                          sizedBoxHT15,
                                          Container(
                                            // margin:  EdgeInsets.only(top: 5,left: 16,right: 16),
                                            height: height / 7,
                                            width: width / 2.35,
                                            decoration: BoxDecoration(
                                              color: whiteFFFF,
                                              // color: Colors.amber,
                                              borderRadius:
                                                  BorderRadius.circular(14),
                                            ),
                                            child: Padding(
                                              padding: const EdgeInsets.only(
                                                left: 15,
                                                top: 10,
                                              ),
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                children: [
                                                  Text_Widget(
                                                    text: "Customer Message",
                                                    fontSize: font10,
                                                    fontweight: wt600,
                                                    color: blue3F9D,
                                                  ),
                                                  TextField(
                                                    keyboardType:
                                                        TextInputType.text,
                                                    controller: value
                                                        .tempCustomerMessageController,
                                                    decoration: InputDecoration(
                                                      border:
                                                          const OutlineInputBorder(
                                                        borderSide:
                                                            BorderSide.none,
                                                      ),
                                                      // labelText: "Customer Message",
                                                      hintText: "Type here...",
                                                      contentPadding:
                                                          EdgeInsets.zero,
                                                      hintStyle: TextStyle(
                                                        color: grey9B9B,
                                                        fontSize: font10,
                                                        fontWeight: wt400,
                                                      ),
                                                    ),
                                                    onChanged: (text) {
                                                      value.notifyListeners();
                                                    },
                                                  ),
                                                  Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.end,
                                                    children: [
                                                      Consumer<
                                                              CustomerCareWebMainProvider>(
                                                          builder: (context1,
                                                              provider, child) {
                                                        return InkWell(
                                                          onTap: () async {
                                                            if (value
                                                                .tempCustomerMessageController
                                                                .text
                                                                .isNotEmpty) {
                                                              await provider
                                                                  .fetchAgentsData(
                                                                      '',
                                                                      context);
                                                              // print("hereeeeeee "+customer);
                                                              provider
                                                                  .searchControllerForCallback
                                                                  .clear();
                                                              provider
                                                                  .clearSelectedAgentsList();
                                                              // value.addCustomerMessage();

                                                              markStorageDialog(
                                                                  context,
                                                                  customer);
                                                            } else {
                                                              ScaffoldMessenger
                                                                      .of(context)
                                                                  .showSnackBar(
                                                                const SnackBar(
                                                                  content: Text(
                                                                      " Please enter customer message "),
                                                                  backgroundColor:
                                                                      Colors
                                                                          .red,
                                                                ),
                                                              );
                                                            }
                                                          },
                                                          child: Container(
                                                            // margin: const EdgeInsets.only(left: 420, top: 1),
                                                            // width: width / 17,
                                                            width: 100,
                                                            height: height / 27,
                                                            decoration:
                                                                BoxDecoration(
                                                              border:
                                                                  Border.all(
                                                                      color:
                                                                          grey),
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          20),
                                                              // color: blue3F9D,
                                                              color:
                                                                  Colors.white,
                                                            ),
                                                            child: Center(
                                                                child:
                                                                    Text_Widget(
                                                              text: "Call Back",
                                                              fontSize: font10,
                                                              fontweight: wt500,
                                                              // color: whiteFFFF,
                                                              color: black0000,
                                                            )),
                                                          ),
                                                        );
                                                      }),
                                                      const SizedBox(
                                                        width: 5,
                                                      ),
                                                      Consumer<
                                                              CustomerCareWebMainProvider>(
                                                          builder: (context244,
                                                              ccMainPro,
                                                              child) {
                                                        return value
                                                                .tempCustomerMessageController
                                                                .text
                                                                .isNotEmpty
                                                            ? InkWell(
                                                                onTap:
                                                                    () async {
                                                                  print(
                                                                      "button pressedd iuhkknjn");
                                                                  await ccMainPro
                                                                      .addCustomerMessage(
                                                                          context,
                                                                          value123
                                                                              .selectedCustomerID);
                                                                },
                                                                child:
                                                                    Container(
                                                                  // width: width / 17,
                                                                  width: 100,
                                                                  height:
                                                                      height /
                                                                          27,
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            20),
                                                                    color: ccMainPro
                                                                            .messageSavedBool
                                                                        ? Colors
                                                                            .grey
                                                                        : blue3F9D,
                                                                    // color: Colors.greenAccent,
                                                                  ),
                                                                  child: Center(
                                                                      child:
                                                                          Text_Widget(
                                                                    text:
                                                                        "Save",
                                                                    fontSize:
                                                                        font10,
                                                                    fontweight:
                                                                        wt500,
                                                                    color:
                                                                        whiteFFFF,
                                                                  )),
                                                                ),
                                                              )
                                                            : const SizedBox
                                                                .shrink();
                                                      }),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),

                                          SelectableActionRow(),

                                          // complete contai
                                          // ner good morning customer message phone order buttons
                                          sizedBoxHT25,
                                          Container(
                                            child: Column(
                                              children: [
                                                Consumer<
                                                        CustomerCareWebMainProvider>(
                                                    builder: (context1, value,
                                                        child) {
                                                  return Row(
                                                    // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                                    children: [
                                                      ///phoneOrder
                                                      InkWell(
                                                        onTap: () {
                                                          // value. clearselectedProducts();
                                                          // value. clearselectedProducts();
                                                          // value.getAllProducts(region,"");

                                                          value.selectedPhoneOrderRouteId =
                                                              "";
                                                          value
                                                              .setRadioSelection(
                                                                  1, "Cash");
                                                          String status = value
                                                              .getCustomerStatus();
                                                          if (status !=
                                                              'PENDING') {
                                                            value
                                                                .clearSelectedProducts();
                                                            value
                                                                .clearSelectedStaffIDs();
                                                            value
                                                                .fetchPhoneOrderJobRoles();
                                                            value
                                                                .getCoupenProducts(
                                                                    region);
                                                            // Set current day as default delivery date
                                                            value.updateDate(
                                                                DateTime.now());

                                                            callNext(
                                                                PhoneOrderPage_CustomerCareWeb(
                                                                  isEditDetails:
                                                                      false,
                                                                  region:
                                                                      region,
                                                                  cusID: value123
                                                                      .selectedCustomerID,
                                                                  customerCode: value123
                                                                      .selectedCustomerCode,
                                                                  docID: "",
                                                                  isEdit: false,
                                                                  routeId: value123
                                                                      .selectedCustomerRouteId,
                                                                  cusDsrBottles:
                                                                      value123
                                                                          .selectedCustomerDsrBottles,
                                                                  routeNo: value123
                                                                      .selectedCustomerRouteName,
                                                                ),
                                                                context);
                                                          } else {
                                                            ScaffoldMessenger
                                                                    .of(context)
                                                                .showSnackBar(
                                                              const SnackBar(
                                                                content: Text(
                                                                    "This customer have not purchased anything yet."),
                                                                backgroundColor:
                                                                    Colors.red,
                                                              ),
                                                            );
                                                          }
                                                        },
                                                        child: Container(
                                                          height: height / 14,
                                                          width: width * 2 / 15,
                                                          decoration: BoxDecoration(
                                                              color: whiteFFFF,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          30)),
                                                          child: Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        10),
                                                            child: Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .spaceBetween,
                                                              children: [
                                                                Row(
                                                                  children: [
                                                                    CircleAvatar(
                                                                      radius:
                                                                          18,
                                                                      backgroundColor:
                                                                          blue66FF
                                                                              .withAlpha(10),
                                                                      child: Center(
                                                                          child: Image.asset(
                                                                        "assets/web/phonorder.png",
                                                                        scale:
                                                                            5.5,
                                                                      )),

                                                                      // Center(child: Image.asset("assets/icons/order.png",scale: 1,),),
                                                                    ),
                                                                    sizedBoxWT10,
                                                                    Text_Widget(
                                                                      text:
                                                                          "Phone Order",
                                                                      fontSize:
                                                                          font12,
                                                                      fontweight:
                                                                          wt400,
                                                                      color:
                                                                          black0000,
                                                                    ),
                                                                  ],
                                                                ),
                                                                const Icon(
                                                                  Icons
                                                                      .arrow_forward_ios,
                                                                  color:
                                                                      grey4F4F,
                                                                  size: 15,
                                                                )
                                                              ],
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      sizedBoxWT15,
                                                      /****** remove sizedbox********/
                                                      ///raiseATicket
                                                      InkWell(
                                                        onTap: () {
                                                          String status = value
                                                              .getCustomerStatus();
                                                          if (status !=
                                                              'PENDING') {
                                                            value
                                                                .clearRaisaTicketFormData();
                                                            value123.getCustomerDsrCount(
                                                                value123
                                                                    .selectedCustomerID);
                                                            value.selectedAgents
                                                                .clear();
                                                            value.selectedAll =
                                                                false;
                                                            value.fetchRaiseTicketJobRoles();
                                                            value.fetchComplaintReasonProducts();
                                                            showDialog(
                                                              context: context,
                                                              builder:
                                                                  (context) {
                                                                return RaiseATicketForCustomer(
                                                                  cusId: value123
                                                                      .selectedCustomerID,
                                                                );
                                                              },
                                                            );
                                                          } else {
                                                            ScaffoldMessenger
                                                                    .of(context)
                                                                .showSnackBar(
                                                              const SnackBar(
                                                                content: Text(
                                                                    "This customer have not purchased anything yet."),
                                                                backgroundColor:
                                                                    Colors.red,
                                                              ),
                                                            );
                                                          }
                                                        },
                                                        child: Container(
                                                          height: height / 14,
                                                          width: width * 2 / 15,
                                                          decoration: BoxDecoration(
                                                              color: whiteFFFF,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          30)),
                                                          child: Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        10),
                                                            child: Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .spaceBetween,
                                                              children: [
                                                                Row(
                                                                  children: [
                                                                    CircleAvatar(
                                                                      radius:
                                                                          18,
                                                                      backgroundColor:
                                                                          orange8000
                                                                              .withAlpha(10),
                                                                      child:
                                                                          Center(
                                                                        child: Image
                                                                            .asset(
                                                                          "assets/web/icons/raise_a_ticket.png",
                                                                          scale:
                                                                              5,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    sizedBoxWT10,
                                                                    Text_Widget(
                                                                      text:
                                                                          "Raise a Ticket",
                                                                      fontSize:
                                                                          font12,
                                                                      fontweight:
                                                                          wt400,
                                                                      color:
                                                                          black0000,
                                                                    ),
                                                                  ],
                                                                ),
                                                                const Icon(
                                                                  Icons
                                                                      .arrow_forward_ios,
                                                                  color:
                                                                      grey4F4F,
                                                                  size: 15,
                                                                )
                                                              ],
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      sizedBoxWT15,
                                                      InkWell(
                                                        onTap: () {
                                                          var inHandData =
                                                              careDetailsPro
                                                                  .inHandProductData;
                                                          bool
                                                              hasRequiredProduct =
                                                              false;

                                                          if (inHandData[
                                                                      'products'] !=
                                                                  null &&
                                                              inHandData[
                                                                      'products']
                                                                  is Map) {
                                                            Map products =
                                                                inHandData[
                                                                    'products'];
                                                            hasRequiredProduct = products.values.any((item) =>
                                                                item is Map &&
                                                                (item['name'] ??
                                                                        '') ==
                                                                    "Fresh Hot & Cool Dispenser" &&
                                                                ((item['totalCount'] ??
                                                                            0.0)
                                                                        .toDouble() >
                                                                    0));
                                                          }

                                                          // if (!hasRequiredProduct) {
                                                          //   ScaffoldMessenger
                                                          //           .of(context)
                                                          //       .showSnackBar(
                                                          //     const SnackBar(
                                                          //       content: Text(
                                                          //           'You do not have the Fresh Hot & Cool Dispenser product.'),
                                                          //       backgroundColor:
                                                          //           Colors.red,
                                                          //       duration:
                                                          //           Duration(
                                                          //               seconds:
                                                          //                   2),
                                                          //     ),
                                                          //   );
                                                          //   return;
                                                          // }

                                                          String status = value
                                                              .getCustomerStatus();
                                                          if (status !=
                                                              'PENDING') {
                                                            value
                                                                .setSelectedIndex(
                                                                    -1);
                                                            value.cleardataForServiceRequest();
                                                            value.clearServiceRequestOut();
                                                            showDialog(
                                                              context: context,
                                                              builder:
                                                                  (BuildContext
                                                                      context) {
                                                                return ServiceRequestForCustomerCare(
                                                                  cusID: value123
                                                                      .selectedCustomerID,
                                                                  requestId: '',
                                                                );
                                                              },
                                                            );
                                                          } else {
                                                            ScaffoldMessenger
                                                                    .of(context)
                                                                .showSnackBar(
                                                              const SnackBar(
                                                                content: Text(
                                                                    "This customer have not purchased anything yet."),
                                                                backgroundColor:
                                                                    Colors.red,
                                                              ),
                                                            );
                                                          }
                                                        },
                                                        child: Container(
                                                          height: height / 14,
                                                          width: width * 2 / 15,
                                                          decoration: BoxDecoration(
                                                              color: whiteFFFF,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          30)),
                                                          child: Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        10),
                                                            child: Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .spaceBetween,
                                                              children: [
                                                                Row(
                                                                  children: [
                                                                    CircleAvatar(
                                                                      radius:
                                                                          18,
                                                                      backgroundColor:
                                                                          pink1fF9F
                                                                              .withAlpha(10),
                                                                      child:
                                                                          Center(
                                                                        child: Image
                                                                            .asset(
                                                                          "assets/icons/power-service.png",
                                                                          scale:
                                                                              5,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    sizedBoxWT10,
                                                                    Text_Widget(
                                                                      text:
                                                                          "Service Request",
                                                                      fontSize:
                                                                          font12,
                                                                      fontweight:
                                                                          wt400,
                                                                      color:
                                                                          black0000,
                                                                    ),
                                                                  ],
                                                                ),
                                                                const Icon(
                                                                  Icons
                                                                      .arrow_forward_ios,
                                                                  color:
                                                                      grey4F4F,
                                                                  size: 15,
                                                                )
                                                              ],
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  );
                                                }),
                                                sizedBoxHT20,
                                                //2nd row
                                                Row(
                                                  children: [
                                                    ///serviceRequest
                                                    // InkWell(
                                                    //   onTap: () {
                                                    //       var inHandData = careDetailsPro.inHandProductData;
                                                    //       bool hasRequiredProduct = false;
                                                    //
                                                    //       if (inHandData['products'] != null && inHandData['products'] is Map) {
                                                    //         Map products = inHandData['products'];
                                                    //         hasRequiredProduct = products.values.any((item) =>
                                                    //         item is Map &&
                                                    //             (item['name'] ?? '') == "Fresh Hot & Cool Dispenser" &&
                                                    //             ((item['totalCount'] ?? 0.0).toDouble() > 0)
                                                    //         );
                                                    //       }
                                                    //
                                                    //       if (!hasRequiredProduct) {
                                                    //         ScaffoldMessenger.of(context).showSnackBar(
                                                    //           const SnackBar(
                                                    //             content: Text('You do not have the Fresh Hot & Cool Dispenser product.'),
                                                    //             backgroundColor: Colors.red,
                                                    //             duration: Duration(seconds: 2),
                                                    //           ),
                                                    //         );
                                                    //         return;
                                                    //       }
                                                    //
                                                    //     String status = value.getCustomerStatus();
                                                    //     if(status != 'PENDING'){
                                                    //       value.setSelectedIndex(-1);
                                                    //       value.cleardataForServiceRequest();
                                                    //       showDialog(
                                                    //         context: context,
                                                    //         builder: (BuildContext context) {
                                                    //
                                                    //           return ServiceRequestForCustomerCare(
                                                    //             cusID: value123.selectedCustomerID, requestId: '',
                                                    //           );
                                                    //         },
                                                    //       );
                                                    //     }
                                                    //     else{
                                                    //       ScaffoldMessenger.of(context).showSnackBar(
                                                    //
                                                    //         const SnackBar(content: Text("This customer have not purchased anything yet."),
                                                    //           backgroundColor: Colors.red,
                                                    //         ),
                                                    //       );
                                                    //     }
                                                    //
                                                    //   },
                                                    //   child: Container(
                                                    //     height: height / 14,
                                                    //     width: width / 5,
                                                    //     decoration: BoxDecoration(
                                                    //         color: whiteFFFF,
                                                    //         borderRadius:
                                                    //         BorderRadius.circular(30)),
                                                    //     child: Padding(
                                                    //       padding: const EdgeInsets.symmetric(
                                                    //           horizontal: 10),
                                                    //       child: Row(
                                                    //         mainAxisAlignment:
                                                    //         MainAxisAlignment.spaceBetween,
                                                    //         children: [
                                                    //           Row(
                                                    //             children: [
                                                    //               CircleAvatar(
                                                    //                 radius: 18,
                                                    //                 backgroundColor:
                                                    //                 pink1fF9F.withAlpha(10),
                                                    //                 child: Center(
                                                    //                   child: Image.asset(
                                                    //                     "assets/icons/power-service.png",
                                                    //                     scale: 5,
                                                    //                   ),
                                                    //                 ),
                                                    //               ),
                                                    //               sizedBoxWT10,
                                                    //               Text_Widget(
                                                    //                 text: "Service Request",
                                                    //                 fontSize: font12,
                                                    //                 fontweight: wt400,
                                                    //                 color: black0000,
                                                    //               ),
                                                    //             ],
                                                    //           ),
                                                    //           const Icon(
                                                    //             Icons.arrow_forward_ios,
                                                    //             color: grey4F4F,
                                                    //             size: 15,
                                                    //           )
                                                    //         ],
                                                    //       ),
                                                    //     ),
                                                    //   ),
                                                    // ),
                                                    // /****** remove sizedbox********/
                                                    //
                                                    // sizedBoxWT25,
                                                    ///markVacation
                                                    Consumer<
                                                            CustomerCareWebMainProvider>(
                                                        builder: (context33,
                                                            ccWebPro, child) {
                                                      return InkWell(
                                                        onTap: () async {
                                                          String status = value
                                                              .getCustomerStatus();
                                                          if (status !=
                                                              'PENDING') {
                                                            bool alreadyMarked =
                                                                await ccWebPro
                                                                    .checkCustomerOnVacation(
                                                                        customer);

                                                            if (alreadyMarked) {
                                                              showDialog(
                                                                context:
                                                                    context,
                                                                builder:
                                                                    (context) {
                                                                  return EditMarkVacation_showDialog(
                                                                    customer:
                                                                        value123
                                                                            .selectedCustomerID,
                                                                    docId: ccWebPro
                                                                        .markVacationId,
                                                                  );
                                                                },
                                                              );
                                                            } else {
                                                              ccWebPro
                                                                  .clearVacationData();
                                                              showDialog(
                                                                context:
                                                                    context,
                                                                builder:
                                                                    (context) {
                                                                  return MarkVacation_showDialog(
                                                                    customer:
                                                                        value123
                                                                            .selectedCustomerID,
                                                                  );
                                                                },
                                                              );
                                                            }
                                                          } else {
                                                            ScaffoldMessenger
                                                                    .of(context)
                                                                .showSnackBar(
                                                              const SnackBar(
                                                                content: Text(
                                                                    "This customer have not purchased anything yet."),
                                                                backgroundColor:
                                                                    Colors.red,
                                                              ),
                                                            );
                                                          }
                                                        },
                                                        child: Container(
                                                          height: height / 14,
                                                          width: width * 2 / 15,
                                                          decoration: BoxDecoration(
                                                              color: whiteFFFF,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          30)),
                                                          child: Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        10),
                                                            child: Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .spaceBetween,
                                                              children: [
                                                                Row(
                                                                  children: [
                                                                    CircleAvatar(
                                                                      radius:
                                                                          18,
                                                                      backgroundColor:
                                                                          yellowD300
                                                                              .withAlpha(10),
                                                                      child:
                                                                          Center(
                                                                        child: Image
                                                                            .asset(
                                                                          "assets/icons/markVacation_Img.png",
                                                                          scale:
                                                                              2.5,
                                                                        ),
                                                                      ),
                                                                      // Center(child: Icon(Icons.local_dining,color: blue66FF,size: 20,)),

                                                                      // Center(child: Image.asset("assets/icons/order.png",scale: 1,),),
                                                                    ),
                                                                    sizedBoxWT10,
                                                                    Text_Widget(
                                                                      text:
                                                                          "Mark Vacation",
                                                                      fontSize:
                                                                          font12,
                                                                      fontweight:
                                                                          wt400,
                                                                      color:
                                                                          black0000,
                                                                    ),
                                                                  ],
                                                                ),
                                                                const Icon(
                                                                  Icons
                                                                      .arrow_forward_ios,
                                                                  color:
                                                                      grey4F4F,
                                                                  size: 15,
                                                                )
                                                              ],
                                                            ),
                                                          ),
                                                        ),
                                                      );
                                                    }),
                                                    sizedBoxWT15,
                                                    InkWell(
                                                      onTap: () {
                                                        String status = value
                                                            .getCustomerStatus();
                                                        value.selectedPhoneOrderRouteId =
                                                            "";
                                                        value
                                                            .clearSelectedProducts();

                                                        if (status !=
                                                            'PENDING') {
                                                          value
                                                              .clearShiftCustomer();
                                                          final mapPro = Provider
                                                              .of<MapProvider>(
                                                                  context,
                                                                  listen:
                                                                      false);
                                                          mapPro
                                                              .clearMapControllers();

                                                          value.selectedAgents
                                                              .clear();
                                                          value.selectedAll =
                                                              false;
                                                          value
                                                              .getCoupenProducts(
                                                                  region);

                                                          value
                                                              .getRoutesByRegionCCForRoute(
                                                                  context,
                                                                  region);
                                                          value
                                                              .updateProductPricesForRegion(
                                                                  region);
                                                          // value.getBuildingsByRegion(value.regionName,);

                                                          value.fetchDSRbottle(
                                                              customer);
                                                          value
                                                              .fetchShiftLocationJobRoles();

                                                          showDialog(
                                                            context: context,
                                                            barrierDismissible:
                                                                false,
                                                            builder: (context) {
                                                              return ShiftCustomer_showDialogue(
                                                                region: value123
                                                                    .selectedCustomerRegion,
                                                                cusID: value123
                                                                    .selectedCustomerID,
                                                                routeId: value123
                                                                    .selectedCustomerRouteName,
                                                                customerDetailsForExistingCustomer:
                                                                    value
                                                                        .customerDetailsForExistingCustomer,
                                                              );
                                                            },
                                                          );
                                                        } else {
                                                          ScaffoldMessenger.of(
                                                                  context)
                                                              .showSnackBar(
                                                            const SnackBar(
                                                              content: Text(
                                                                  "This customer have not purchased anything yet."),
                                                              backgroundColor:
                                                                  Colors.red,
                                                            ),
                                                          );
                                                        }
                                                      },
                                                      child: Container(
                                                        height: height / 14,
                                                        width: width * 2 / 15,
                                                        decoration: BoxDecoration(
                                                            color: whiteFFFF,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        30)),
                                                        child: Padding(
                                                          padding:
                                                              const EdgeInsets
                                                                  .symmetric(
                                                                  horizontal:
                                                                      10),
                                                          child: Row(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceBetween,
                                                            children: [
                                                              Row(
                                                                children: [
                                                                  CircleAvatar(
                                                                    radius: 18,
                                                                    backgroundColor:
                                                                        blueC6E1
                                                                            .withAlpha(10),
                                                                    child:
                                                                        Center(
                                                                      child: Image
                                                                          .asset(
                                                                        "assets/icons/shiftCustomer_Icon.png",
                                                                        scale:
                                                                            2.5,
                                                                      ),
                                                                    ),
                                                                    // Center(child: Icon(Icons.local_dining,color: blue66FF,size: 20,)),

                                                                    // Center(child: Image.asset("assets/icons/order.png",scale: 1,),),
                                                                  ),
                                                                  sizedBoxWT10,
                                                                  Text_Widget(
                                                                    text:
                                                                        "Shift Location",
                                                                    fontSize:
                                                                        font12,
                                                                    fontweight:
                                                                        wt400,
                                                                    color:
                                                                        black0000,
                                                                  ),
                                                                ],
                                                              ),
                                                              const Icon(
                                                                Icons
                                                                    .arrow_forward_ios,
                                                                color: grey4F4F,
                                                                size: 15,
                                                              )
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    sizedBoxWT15,

                                                    ///return product
                                                    Consumer2<
                                                            CustomerCareWebMainProvider,
                                                            CustomerDetailsProvider>(
                                                        builder: (context33,
                                                            ccWebPro,
                                                            custDetailsPro,
                                                            child) {
                                                      return InkWell(
                                                        onTap: () async {
                                                          String status = ccWebPro
                                                              .getCustomerStatus();
                                                          value.selectedPhoneOrderRouteId =
                                                              "";

                                                          if (status !=
                                                              'PENDING') {
                                                            custDetailsPro
                                                                .clearReturnProduct(
                                                                    context);
                                                            // Fetch return job roles to ensure fresh data
                                                            await ccWebPro
                                                                .fetchReturnJobRoles();
                                                            custDetailsPro
                                                                .loadInHandProductData(
                                                                    value123
                                                                        .selectedCustomerID);
                                                            print(value123
                                                                .selectedCustomerID);
                                                            print(value123
                                                                .selectedCustomerRouteId);
                                                            print(
                                                                "value123.selectedCustomerID");
                                                            print(
                                                                "value123.selectedCustomerRouteId");
                                                            showDialog(
                                                              context: context,
                                                              barrierDismissible:
                                                                  false,
                                                              builder:
                                                                  (context) {
                                                                return ReturnProductShowDialog(
                                                                  customerId:
                                                                      value123
                                                                          .selectedCustomerID,
                                                                  routeID: value123
                                                                      .selectedCustomerRouteId,
                                                                  routeNo: value123
                                                                      .selectedCustomerRouteName,
                                                                   region: region,
                                                                );
                                                              },
                                                            );
                                                          } else {
                                                            ScaffoldMessenger
                                                                    .of(context)
                                                                .showSnackBar(
                                                              const SnackBar(
                                                                content: Text(
                                                                    "This customer have not purchased anything yet."),
                                                                backgroundColor:
                                                                    Colors.red,
                                                              ),
                                                            );
                                                          }
                                                        },
                                                        child: Container(
                                                          height: height / 14,
                                                          width: width * 2 / 15,
                                                          decoration: BoxDecoration(
                                                              color: whiteFFFF,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          30)),
                                                          child: Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        10),
                                                            child: Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .spaceBetween,
                                                              children: [
                                                                Row(
                                                                  children: [
                                                                    CircleAvatar(
                                                                      radius:
                                                                          18,
                                                                      backgroundColor:
                                                                          yellowD300
                                                                              .withAlpha(10),
                                                                      child:
                                                                          Center(
                                                                        child: Image
                                                                            .asset(
                                                                          "assets/icons/return_product_img.png",
                                                                          scale:
                                                                              4,
                                                                        ),
                                                                      ),
                                                                      // Center(child: Icon(Icons.local_dining,color: blue66FF,size: 20,)),

                                                                      // Center(child: Image.asset("assets/icons/order.png",scale: 1,),),
                                                                    ),
                                                                    sizedBoxWT10,
                                                                    Text_Widget(
                                                                      text:
                                                                          "Return Product",
                                                                      fontSize:
                                                                          font12,
                                                                      fontweight:
                                                                          wt400,
                                                                      color:
                                                                          black0000,
                                                                    ),
                                                                  ],
                                                                ),
                                                                const Icon(
                                                                  Icons
                                                                      .arrow_forward_ios,
                                                                  color:
                                                                      grey4F4F,
                                                                  size: 15,
                                                                )
                                                              ],
                                                            ),
                                                          ),
                                                        ),
                                                      );
                                                    }),
                                                  ],
                                                ),
                                                //3rd Row

                                                sizedBoxHT20,
                                                Row(
                                                  children: [
                                                    /****** remove sizedbox********/
                                                    ///shiftLocation
                                                    // InkWell(
                                                    //   onTap: () {
                                                    //     String status = value.getCustomerStatus();
                                                    //     value. selectedPhoneOrderRouteId ="";
                                                    //     value.clearSelectedProducts();
                                                    //
                                                    //     if(status != 'PENDING'){
                                                    //       value.clearShiftCustomer();
                                                    //
                                                    //       value. selectedAgents.clear();
                                                    //       value. selectedAll = false;
                                                    //       value. regionName = 'Dubai'; // Reses='Dubai';
                                                    //       value.selectRegion(0);
                                                    //       value.getCoupenProducts(region);
                                                    //
                                                    //       value.getRoutesByRegionCCForRoute(context, region);
                                                    //       value.updateProductPricesForRegion(region, adminPro);
                                                    //       value.getBuildingsByRegion(
                                                    //         value. regionName,);
                                                    //
                                                    //       value.fetchDSRbottle(customer);
                                                    //       value.fetchShiftLocationJobRoles();
                                                    //
                                                    //       showDialog(
                                                    //         context: context,
                                                    //         barrierDismissible: false,
                                                    //         builder: (context) {
                                                    //           return ShiftCustomer_showDialogue(
                                                    //               region:value123.selectedCustomerRegion,cusID: value123.selectedCustomerID, routeId: value123.selectedCustomerRouteName                                           );
                                                    //         },
                                                    //       );
                                                    //     }
                                                    //     else{
                                                    //       ScaffoldMessenger.of(context).showSnackBar(
                                                    //
                                                    //         const SnackBar(content: Text("This customer have not purchased anything yet."),
                                                    //           backgroundColor: Colors.red,
                                                    //         ),
                                                    //       );
                                                    //     }
                                                    //
                                                    //   },
                                                    //   child: Container(
                                                    //     height: height / 14,
                                                    //     width: width / 5,
                                                    //     decoration: BoxDecoration(
                                                    //         color: whiteFFFF,
                                                    //         borderRadius:
                                                    //         BorderRadius.circular(30)),
                                                    //     child: Padding(
                                                    //       padding: const EdgeInsets.symmetric(
                                                    //           horizontal: 10),
                                                    //       child: Row(
                                                    //         mainAxisAlignment:
                                                    //         MainAxisAlignment.spaceBetween,
                                                    //         children: [
                                                    //           Row(
                                                    //             children: [
                                                    //               CircleAvatar(
                                                    //                 radius: 18,
                                                    //                 backgroundColor:
                                                    //                 blueC6E1.withAlpha(10),
                                                    //                 child: Center(
                                                    //                   child: Image.asset(
                                                    //                     "assets/icons/shiftCustomer_Icon.png",
                                                    //                     scale: 2.5,
                                                    //                   ),
                                                    //                 ),
                                                    //                 // Center(child: Icon(Icons.local_dining,color: blue66FF,size: 20,)),
                                                    //
                                                    //                 // Center(child: Image.asset("assets/icons/order.png",scale: 1,),),
                                                    //               ),
                                                    //               sizedBoxWT10,
                                                    //               Text_Widget(
                                                    //                 text: "Shift Location",
                                                    //                 fontSize: font12,
                                                    //                 fontweight: wt400,
                                                    //                 color: black0000,
                                                    //               ),
                                                    //             ],
                                                    //           ),
                                                    //           const Icon(
                                                    //             Icons.arrow_forward_ios,
                                                    //             color: grey4F4F,
                                                    //             size: 15,
                                                    //           )
                                                    //         ],
                                                    //       ),
                                                    //     ),
                                                    //   ),
                                                    // ),
                                                    // sizedBoxWT25,
                                                    // ///return product
                                                    // Consumer2<CustomerCareWebMainProvider, CustomerDetailsProvider>(
                                                    //     builder: (context33,ccWebPro,custDetailsPro,child) {
                                                    //       return InkWell(
                                                    //         onTap: () async {
                                                    //           String status = ccWebPro.getCustomerStatus();
                                                    //           value. selectedPhoneOrderRouteId ="";
                                                    //
                                                    //           if(status != 'PENDING'){
                                                    //             custDetailsPro.clearReturnProduct(context);
                                                    //             // Fetch return job roles to ensure fresh data
                                                    //             await ccWebPro.fetchReturnJobRoles();
                                                    //             custDetailsPro.loadInHandProductData(value123.selectedCustomerID);
                                                    //             print(value123.selectedCustomerID);
                                                    //             print(value123.selectedCustomerRouteId);
                                                    //             print("value123.selectedCustomerID");
                                                    //             print("value123.selectedCustomerRouteId");
                                                    //             showDialog(
                                                    //               context: context,
                                                    //               barrierDismissible: false,
                                                    //               builder: (context) {
                                                    //                 return  ReturnProductShowDialog(customerId: value123.selectedCustomerID,
                                                    //                   routeID: value123.selectedCustomerRouteId,
                                                    //                   routeNo: value123.selectedCustomerRouteName,
                                                    //                 );
                                                    //               },
                                                    //             );
                                                    //           }
                                                    //           else{
                                                    //             ScaffoldMessenger.of(context).showSnackBar(
                                                    //
                                                    //               const SnackBar(content: Text("This customer have not purchased anything yet."),
                                                    //                 backgroundColor: Colors.red,
                                                    //               ),
                                                    //             );
                                                    //           }
                                                    //
                                                    //
                                                    //         },
                                                    //         child: Container(
                                                    //           height: height / 14,
                                                    //           width: width / 5,
                                                    //           decoration: BoxDecoration(
                                                    //               color: whiteFFFF,
                                                    //               borderRadius:
                                                    //               BorderRadius.circular(30)),
                                                    //           child: Padding(
                                                    //             padding: const EdgeInsets.symmetric(
                                                    //                 horizontal: 10),
                                                    //             child: Row(
                                                    //               mainAxisAlignment:
                                                    //               MainAxisAlignment.spaceBetween,
                                                    //               children: [
                                                    //                 Row(
                                                    //                   children: [
                                                    //                     CircleAvatar(
                                                    //                       radius: 18,
                                                    //                       backgroundColor:
                                                    //                       yellowD300.withAlpha(10),
                                                    //                       child: Center(
                                                    //                         child: Image.asset(
                                                    //                           "assets/icons/return_product_img.png",
                                                    //                           scale: 4,
                                                    //                         ),
                                                    //                       ),
                                                    //                       // Center(child: Icon(Icons.local_dining,color: blue66FF,size: 20,)),
                                                    //
                                                    //                       // Center(child: Image.asset("assets/icons/order.png",scale: 1,),),
                                                    //                     ),
                                                    //                     sizedBoxWT10,
                                                    //                     Text_Widget(
                                                    //                       text: "Return Product",
                                                    //                       fontSize: font12,
                                                    //                       fontweight: wt400,
                                                    //                       color: black0000,
                                                    //                     ),
                                                    //                   ],
                                                    //                 ),
                                                    //                 const Icon(
                                                    //                   Icons.arrow_forward_ios,
                                                    //                   color: grey4F4F,
                                                    //                   size: 15,
                                                    //                 )
                                                    //               ],
                                                    //             ),
                                                    //           ),
                                                    //         ),
                                                    //       );
                                                    //     }
                                                    // ),
                                                    InkWell(
                                                      onTap: () async {
                                                        String status = value
                                                            .getCustomerStatus();
                                                        if (status !=
                                                            'PENDING') {
                                                          if (value
                                                              .isNewConnectionNavLoading)
                                                            return;
                                                          value
                                                              .setNewConnectionNavLoading(
                                                                  true);
                                                          try {
                                                            final mobPro = Provider
                                                                .of<MobileNumberProvider>(
                                                                    context,
                                                                    listen:
                                                                        false);
                                                            mobPro.clearAll();
                                                            value
                                                                    .customerMsgController
                                                                    .text =
                                                                value
                                                                    .messageController
                                                                    .text;
                                                            value
                                                                .setSelectedIndex(
                                                                    -1);
                                                            value.cleardata();

                                                            String firstRegion =
                                                                value
                                                                        .regionList
                                                                        .isNotEmpty
                                                                    ? value
                                                                        .regionList
                                                                        .first
                                                                        .regionName
                                                                    : '';

                                                            await Future.wait([
                                                              value
                                                                  .fetchJobRolesForNewConnection(),
                                                              value
                                                                  .getSuppliers(),
                                                              value
                                                                  .fetchBottlePriceCalculation(
                                                                      "0"),
                                                            ]);

                                                            if (firstRegion
                                                                .isNotEmpty) {
                                                              await Future.wait(
                                                                  [
                                                                // value.fetchRoutes(
                                                                //     context,
                                                                //     firstRegion),
                                                                value.fetchFiveGallonBottlePrice(
                                                                    firstRegion),
                                                                // value
                                                                //     .getBuldingNameByLocationCCForNew(
                                                                //         firstRegion,
                                                                //         '',
                                                                //         '',
                                                                //         filterByRoute:
                                                                //             false),
                                                              ]);
                                                            }

                                                            value
                                                                .getCoupenProducts(
                                                                    region);
                                                            value
                                                                .currentSupplierController
                                                                .clear();

                                                            if (context
                                                                .mounted) {
                                                              callNext(
                                                                  const NewConnectionScreen(),
                                                                  context);
                                                            }
                                                          } finally {
                                                            value
                                                                .setNewConnectionNavLoading(
                                                                    false);
                                                          }
                                                        } else {
                                                          ScaffoldMessenger.of(
                                                                  context)
                                                              .showSnackBar(
                                                            const SnackBar(
                                                              content: Text(
                                                                  "This customer have not purchased anything yet."),
                                                              backgroundColor:
                                                                  Colors.red,
                                                            ),
                                                          );
                                                        }
                                                      },
                                                      child: Container(
                                                        height: height / 14,
                                                        width: width * 2 / 15,
                                                        decoration: BoxDecoration(
                                                            color: whiteFFFF,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        30)),
                                                        child: Padding(
                                                          padding:
                                                              const EdgeInsets
                                                                  .symmetric(
                                                                  horizontal:
                                                                      10),
                                                          child: value
                                                                  .isNewConnectionNavLoading
                                                              ? const Center(
                                                                  child:
                                                                      SizedBox(
                                                                    height: 20,
                                                                    width: 20,
                                                                    child:
                                                                        CircularProgressIndicator(
                                                                      strokeWidth:
                                                                          2,
                                                                      color:
                                                                          blue3F9D,
                                                                    ),
                                                                  ),
                                                                )
                                                              : Row(
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .spaceBetween,
                                                                  children: [
                                                                    Row(
                                                                      children: [
                                                                        CircleAvatar(
                                                                          radius:
                                                                              18,
                                                                          backgroundColor:
                                                                              pink1fF9F
                                                                                  .withAlpha(
                                                                                      10),
                                                                          child:
                                                                              Center(
                                                                            child: Image
                                                                                .asset(
                                                                              "assets/web/icons/NewConnection.png",
                                                                              scale:
                                                                                  5,
                                                                            ),
                                                                          ),
                                                                        ),
                                                                        sizedBoxWT10,
                                                                        Text_Widget(
                                                                          text:
                                                                              "New Connection",
                                                                          fontSize:
                                                                              font12,
                                                                          fontweight:
                                                                              wt400,
                                                                          color:
                                                                              black0000,
                                                                        ),
                                                                      ],
                                                                    ),
                                                                    const Icon(
                                                                      Icons
                                                                          .arrow_forward_ios,
                                                                      color:
                                                                          grey4F4F,
                                                                      size: 15,
                                                                    )
                                                                  ],
                                                                ),
                                                        ),
                                                      ),
                                                    ),
                                                    sizedBoxWT15,

                                                    ///otherCall
                                                    InkWell(
                                                      onTap: () {
                                                        String status = value
                                                            .getCustomerStatus();
                                                        if (status !=
                                                            'PENDING') {
                                                          for (var role in value
                                                              .jobRollsList) {
                                                            role.isJobRollSelected =
                                                                false;
                                                          }

                                                          value.selectedAgents
                                                              .clear();
                                                          value.selectedExecutive
                                                              .clear();
                                                          value
                                                              .remarkForCallOtherCT
                                                              .clear();
                                                          value.selectedAll =
                                                              false;
                                                          value.selectSalesExecutiveAll =
                                                              false;
                                                          value.selectedPhoneOrderRouteId =
                                                              null;
                                                          value.selectedPhoneOrderRegionName =
                                                              '';
                                                          value.selectedOtherCallImage =
                                                              null;
                                                          value
                                                              .fetchPhoneOrderJobRoles();
                                                          value
                                                              .fetchOtherCallJobRoles();
                                                          showDialog(
                                                            context: context,
                                                            builder: (context) {
                                                              return OtherCallForCustomerCare(
                                                                cusId: value123
                                                                    .selectedCustomerID,
                                                                route: value123
                                                                    .selectedCustomerRouteName,
                                                                routeId: value123
                                                                    .selectedCustomerRouteId,
                                                              );
                                                            },
                                                          );
                                                        } else {
                                                          ScaffoldMessenger.of(
                                                                  context)
                                                              .showSnackBar(
                                                            const SnackBar(
                                                              content: Text(
                                                                  "This customer have not purchased anything yet."),
                                                              backgroundColor:
                                                                  Colors.red,
                                                            ),
                                                          );
                                                        }
                                                      },
                                                      child: Container(
                                                        height: height / 14,
                                                        width: width * 2 / 15,
                                                        decoration: BoxDecoration(
                                                            color: whiteFFFF,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        30)),
                                                        child: Padding(
                                                          padding:
                                                              const EdgeInsets
                                                                  .symmetric(
                                                                  horizontal:
                                                                      10),
                                                          child: Row(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceBetween,
                                                            children: [
                                                              Row(
                                                                children: [
                                                                  CircleAvatar(
                                                                    radius: 18,
                                                                    backgroundColor:
                                                                        grey7070
                                                                            .withAlpha(8),
                                                                    child: const Center(
                                                                        child: Icon(
                                                                      Icons
                                                                          .more_horiz,
                                                                      color:
                                                                          black0000,
                                                                      size: 20,
                                                                    )),
                                                                  ),
                                                                  sizedBoxWT10,
                                                                  Text_Widget(
                                                                    text:
                                                                        "Other Call",
                                                                    fontSize:
                                                                        font12,
                                                                    fontweight:
                                                                        wt400,
                                                                    color:
                                                                        black0000,
                                                                  ),
                                                                ],
                                                              ),
                                                              const Icon(
                                                                Icons
                                                                    .arrow_forward_ios,
                                                                color: grey4F4F,
                                                                size: 15,
                                                              )
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    sizedBoxWT15,

                                                    ///cancelDsr
                                                    InkWell(
                                                      onTap: () {
                                                        String status = value
                                                            .getCustomerStatus();
                                                        if (status !=
                                                            'PENDING') {
                                                          showDialog(
                                                            context: context,
                                                            builder: (context) {
                                                              return CancelDsrShowDialog(
                                                                cusId: value123
                                                                    .selectedCustomerID,
                                                                route: value123
                                                                    .selectedCustomerRouteName,
                                                                routeId: value123
                                                                    .selectedCustomerRouteId,
                                                                customerDetails: value.customerDetailsForExistingCustomer,
                                                              );
                                                            },
                                                          );
                                                        } else {
                                                          ScaffoldMessenger.of(
                                                              context)
                                                              .showSnackBar(
                                                            const SnackBar(
                                                              content: Text(
                                                                  "This customer have not purchased anything yet."),
                                                              backgroundColor:
                                                              Colors.red,
                                                            ),
                                                          );
                                                        }
                                                      },
                                                      child: Container(
                                                        height: height / 14,
                                                        width: width * 2 / 15,
                                                        decoration: BoxDecoration(
                                                            color: whiteFFFF,
                                                            borderRadius:
                                                            BorderRadius
                                                                .circular(
                                                                30)),
                                                        child: Padding(
                                                          padding:
                                                          const EdgeInsets
                                                              .symmetric(
                                                              horizontal:
                                                              10),
                                                          child: Row(
                                                            mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                            children: [
                                                              Row(
                                                                children: [
                                                                  CircleAvatar(
                                                                    radius: 18,
                                                                    backgroundColor:
                                                                    red30000
                                                                        .withAlpha(15),
                                                                    child: const Center(
                                                                        child: Icon(
                                                                          Icons
                                                                              .cancel_outlined,
                                                                          color:
                                                                          red30000,
                                                                          size: 20,
                                                                        )),
                                                                  ),
                                                                  sizedBoxWT10,
                                                                  Text_Widget(
                                                                    text:
                                                                    "Cancel DSR",
                                                                    fontSize:
                                                                    font12,
                                                                    fontweight:
                                                                    wt400,
                                                                    color:
                                                                    black0000,
                                                                  ),
                                                                ],
                                                              ),
                                                              const Icon(
                                                                Icons
                                                                    .arrow_forward_ios,
                                                                color: grey4F4F,
                                                                size: 15,
                                                              )
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        ])
                                      : Container(),
                                  // customer message container start

                                  sizedBoxHT25,
                                  //Activity Logs
                                  const ActivityLogs_Widget(),
                                  sizedBoxHT25,
                                  //Consumption History
                                  const ConsumptionHistory_Widget(),
                                  sizedBoxHT25,
                                  //Credit History
                                  // const CreditHistory_Widget(),
                                  // sizedBoxHT120,
                                ],
                              ),
                            ),

                            // 2nd column
                            // next column start product details
                            // sizedBoxWT80,
                            sizedBoxWT25,
                            Column(
                              children: [
                                sizedBoxHT20,
                                ProductStatus_widget(
                                  custId: value123.selectedCustomerID,
                                ),
                                sizedBoxHT25,
                                //Remark
                                Container(
                                  height: height / 7,
                                  width: width / 1.95,
                                  decoration: BoxDecoration(
                                    color: whiteFFFF,
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.only(
                                      left: 15,
                                      top: 10,
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Text_Widget(
                                          text: "Remark",
                                          fontSize: font10,
                                          fontweight: wt600,
                                          color: blue3F9D,
                                        ),
                                        TextField(
                                          enabled: value.isEnableRemarkFeild,
                                          keyboardType: TextInputType.text,
                                          controller:
                                              value.tempRemarkController,
                                          decoration: InputDecoration(
                                            border: const OutlineInputBorder(
                                              borderSide: BorderSide.none,
                                            ),
                                            hintText: "Type Remark here...",
                                            contentPadding: EdgeInsets.zero,
                                            hintStyle: TextStyle(
                                              color: grey9B9B,
                                              fontSize: font10,
                                              fontWeight: wt400,
                                            ),
                                          ),
                                          onChanged: (text) {
                                            value.setRemarkSavedBool(false);
                                          },
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          children: [
                                            Consumer<
                                                    CustomerCareWebMainProvider>(
                                                builder: (context244, ccMainPro,
                                                    child) {
                                              return value.tempRemarkController
                                                      .text.isNotEmpty
                                                  ? InkWell(
                                                      onTap: () async {
                                                        if (ccMainPro
                                                                .remarkSavedBool &&
                                                            !ccMainPro
                                                                .isAddRemark) {
                                                          ccMainPro
                                                              .setRemarkSavedBool(
                                                                  false);
                                                          ccMainPro
                                                              .disableRemarkFeild(
                                                                  true);
                                                        } else if (!ccMainPro
                                                            .isAddRemark) {
                                                          ccMainPro
                                                              .disableRemarkFeild(
                                                                  false);
                                                          await ccMainPro.addRemark(
                                                              context,
                                                              value123
                                                                  .selectedCustomerID,
                                                              true);
                                                        }
                                                      },
                                                      child: Container(
                                                        width: 100,
                                                        height: height / 27,
                                                        decoration:
                                                            BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(20),
                                                          color: ccMainPro
                                                                  .remarkSavedBool
                                                              ? Colors.grey
                                                              : blue3F9D,
                                                        ),
                                                        child: Center(
                                                            child: ccMainPro
                                                                    .isAddRemark
                                                                ? const SizedBox(
                                                                    width: 12,
                                                                    height: 12,
                                                                    child: CircularProgressIndicator(strokeWidth: 1.5,
                                                                  color: Colors.white,),
                                                                  )
                                                                : Text_Widget(
                                                                    text: ccMainPro
                                                                            .remarkSavedBool
                                                                        ? "Edit"
                                                                        : "Submit",
                                                                    fontSize:
                                                                        font10,
                                                                    fontweight:
                                                                        wt500,
                                                                    color:
                                                                        whiteFFFF,
                                                                  )),
                                                      ),
                                                    )
                                                  : const SizedBox.shrink();
                                            }),
                                            const SizedBox(
                                              width: 10,
                                            ),
                                            Consumer<
                                                    CustomerCareWebMainProvider>(
                                                builder: (context244, ccMainPro,
                                                    child) {
                                              return value.tempRemarkController
                                                      .text.isNotEmpty
                                                  ? InkWell(
                                                      onTap: () async {
                                                        value
                                                            .clearRemarkController();
                                                        ccMainPro
                                                            .setRemarkSavedBool(
                                                                false);
                                                        ccMainPro
                                                            .disableRemarkFeild(
                                                                true);
                                                        await ccMainPro.addRemark(
                                                            context,
                                                            value123
                                                                .selectedCustomerID,
                                                            false);
                                                      },
                                                      child: Container(
                                                        width: 100,
                                                        height: height / 27,
                                                        decoration:
                                                            BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(20),
                                                          color: blue3F9D,
                                                        ),
                                                        child: Center(
                                                            child: Text_Widget(
                                                          text: "Remove",
                                                          fontSize: font10,
                                                          fontweight: wt500,
                                                          color: whiteFFFF,
                                                        )),
                                                      ),
                                                    )
                                                  : const SizedBox.shrink();
                                            }),
                                            const SizedBox(
                                              width: 15,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                sizedBoxHT25,

                                //Service Agreements
                                // ServiceAgreementWidget(customerId: customer),
                                ServiceAgreementWidget(
                                    customerId: value123.selectedCustomerID),
                                sizedBoxHT25,
                                // information
                                const ThreeDropDown_Containers(),
                                sizedBoxHT25,
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}

void _showRemarkDialog(BuildContext context) {
  TextEditingController remarkController = TextEditingController();
  showDialog(
    context: context,
    builder: (context) {
      return Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          width: 350,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text_Widget(
                    text: 'Remark',
                    fontSize: 14,
                    fontweight: FontWeight.w600,
                    color: Colors.black,
                  ),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(Icons.close, size: 20),
                  ),
                ],
              ),
              const SizedBox(height: 15),
              TextField(
                controller: remarkController,
                maxLines: 4,
                decoration: InputDecoration(
                  hintText: "Enter your remark here...",
                  hintStyle: const TextStyle(fontSize: 12, color: Colors.grey),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: Colors.grey),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.grey.withOpacity(0.5)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: blue8ED0),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Container(
                      width: 80,
                      height: 35,
                      decoration: BoxDecoration(
                        color: blue8ED0,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Center(
                        child: Text_Widget(
                          text: "Submit",
                          fontSize: 12,
                          fontweight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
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

void markStorageDialog(BuildContext context, String customer) {
  print("xjknvkjfskdf");
  var height = MediaQuery.of(context).size.height;

  showDialog(
    context: context,
    builder: (context) {
      return WillPopScope(
        onWillPop: () async {
          return false;
        },
        child: Dialog(
          backgroundColor: Colors.transparent, // to avoid double shadow
          child: Consumer<CustomerCareWebMainProvider>(
            builder: (context1, provider, child) {
              return Container(
                width: 350,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    /// Header
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Call Back..',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                          ),
                        ),
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: const Icon(Icons.close, size: 20),
                        ),
                      ],
                    ),

                    const SizedBox(height: 5),

                    /// Agent List
                    provider.isLoadingAgents
                        ? const Center(
                            child: CircularProgressIndicator(
                            color: Colors.blue,
                          ))
                        : Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: SizedBox(
                              height: 250,
                              child: ListView.builder(
                                shrinkWrap: true,
                                physics: const ScrollPhysics(),
                                itemCount: provider.agentsList.length +
                                    1, // +1 for "All"
                                itemBuilder: (context, index) {
                                  if (index == 0) {
                                    // "All" Option
                                    final isSelected = provider.selectedAll;
                                    return GestureDetector(
                                      onTap: () {
                                        // provider.selectedAll = true;
                                        // provider.setSelectedAgent(null); // clear single agent
                                        // provider.notifyListeners();
                                        provider.setSelectedAllAgents();
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 12, horizontal: 10),
                                        decoration: BoxDecoration(
                                          color: isSelected
                                              ? const Color(0xffDBF3FF)
                                              : Colors.transparent,
                                          borderRadius:
                                              BorderRadius.circular(10),
                                        ),
                                        child: const Text(
                                          "All",
                                          style: TextStyle(
                                              color: Color(0xff545454),
                                              fontWeight: FontWeight.w400,
                                              fontSize: 14),
                                        ),
                                      ),
                                    );
                                  } else {
                                    final agent = provider
                                        .agentsList[index - 1]; // shift index
                                    // final isSelected = provider.selectedAgent?.agentID == agent.agentID && !provider.selectedAll;
                                    final isSelected =
                                        provider.isSelectedAgents(agent);

                                    return GestureDetector(
                                      key: ValueKey(agent.agentID),
                                      onTap: () {
                                        // provider.selectedAll = false;
                                        // provider.setSelectedAgent(agent);
                                        // provider.notifyListeners();
                                        // provider.selectAgent(agent);
                                        provider.toggleSelectedAgents(agent);
                                        debugPrint(
                                            "dfasdfasljoijjoij ${agent.agentName}  ${agent.agentPhone}");
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 12, horizontal: 10),
                                        decoration: BoxDecoration(
                                          color: isSelected
                                              ? const Color(0xffDBF3FF)
                                              : Colors.transparent,
                                          borderRadius:
                                              BorderRadius.circular(10),
                                        ),
                                        child: Text(
                                          agent.agentName,
                                          style: const TextStyle(
                                              color: Color(0xff545454),
                                              fontWeight: FontWeight.w400,
                                              fontSize: 14),
                                        ),
                                      ),
                                    );
                                  }
                                },
                              ),
                            ),
                          ),

                    const SizedBox(height: 16),

                    /// Selected Agent + Send Button
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            height: 45,
                            decoration: BoxDecoration(
                              color: Colors.grey[200],
                              borderRadius: BorderRadius.circular(30),
                            ),
                            alignment: Alignment.centerLeft,
                            child: Text(
                              provider.selectedAll
                                  ? "All"
                                  :

                                  // : provider.selectedAgents.map((a) => a.agentName).join(', '),
                                  provider.getSelectedAgentsDisplayText(
                                      provider.selectedAgentsList),
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                  color: Color(0xff545454),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        GestureDetector(
                          onTap: () {
                            if (provider.selectedAll) {
                              provider.addCustomerMessageToFirestore(
                                customerId: customer,
                                context: context,
                                from: "ToAll",
                              );
                              // } else if (provider.selectedAgent != null) {
                            } else if (provider.selectedAgentsList != null &&
                                provider.selectedAgentsList!.isNotEmpty) {
                              provider.addCustomerMessageToFirestore(
                                  customerId: customer,
                                  context: context,
                                  from: "ToOne",
                                  // selectedAgentID: provider.selectedAgent!.agentID,
                                  selectedAgentIDList: provider
                                          .selectedAgentsList
                                          ?.map((agent) => agent.agentID)
                                          .toList() ??
                                      []);
                            }
                          },
                          child: const CircleAvatar(
                            backgroundColor: Colors.indigo,
                            radius: 22,
                            child: Icon(Icons.send, color: Colors.white),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),
                  ],
                ),
              );
            },
          ),
        ),
      );
    },
  );

  /// Buttons
  // Row(
  //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //   children: [
  //     /// To All
  //     Expanded(
  //       child: ElevatedButton(
  //         onPressed: () {
  //           provider.addCustomerMessageToFirestore(
  //             customerId: customer,
  //             context: context,
  //             from: "ToAll",
  //           );
  //         },
  //         style: ElevatedButton.styleFrom(
  //           backgroundColor: Colors.blue,
  //           foregroundColor: Colors.white,
  //           shape: RoundedRectangleBorder(
  //             borderRadius: BorderRadius.circular(30),
  //           ),
  //           padding: const EdgeInsets.symmetric(vertical: 12),
  //         ),
  //         child: const Text("To All"),
  //       ),
  //     ),
  //
  //     const SizedBox(width: 12),
  //
  //     /// Submit
  //     Expanded(
  //       child: ElevatedButton(
  //         onPressed: provider.selectedAgent == null
  //             ? null
  //             : () {
  //           provider.addCustomerMessageToFirestore(
  //             customerId: customer,
  //             context: context,
  //             from: "ToOne",
  //             selectedAgentID: provider.selectedAgent!.agentID,
  //           );
  //         },
  //         style: ElevatedButton.styleFrom(
  //           backgroundColor: provider.selectedAgent == null
  //               ? Colors.grey[300]
  //               : Colors.grey[600],
  //           foregroundColor: Colors.white,
  //           shape: RoundedRectangleBorder(
  //             borderRadius: BorderRadius.circular(30),
  //           ),
  //           padding: const EdgeInsets.symmetric(vertical: 12),
  //         ),
  //         child: const Text("Submit"),
  //       ),
  //     ),
  //   ],
  // ),

  //         Consumer<CustomerCareWebMainProvider>(
//           builder: (context1, value100, child) {
//             return SizedBox(
//               width: 300,
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   CallBackScreen(customer: customer),
//                   const SizedBox(height: 10),
// /*
//                   InkWell(
//                     onTap: value100.selectedAgent == null
//                         ? null
//                         : () {
//                       // value100.addCustomerMessageToFirestore(
//                       //   customerId: customer,
//                       //   context: context,
//                       //   agent: value100.selectedAgent!,
//                       // );
//                     },
//                     child: Container(
//                       width: 100,
//                       height: height / 27,
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(20),
//                         color: blue3F9D,
//                       ),
//                       child: Center(
//                         child: Text_Widget(
//                           text: "Save",
//                           fontSize: font10,
//                           fontweight: wt500,
//                           color: whiteFFFF,
//                         ),
//                       ),
//                     ),
//                   ),
// */
//                 ],
//               ),
//             );
//           },
//         ),
}

class SelectableActionRow extends StatelessWidget {
  final List<Map<String, dynamic>> _actions = [
    {
      'iconAsset':
          'assets/web/call_icon_customer_care.png', // Replace with your asset path
      'label': 'Call',
    },
    {
      'iconAsset': 'assets/web/icons/wati.png', // Replace with your asset path
      'label': 'Wati',
    },
    {
      'iconAsset': 'assets/web/icons/mail.png', // Replace with your asset path
      'label': 'Mail',
    },
    {
      'iconAsset':
          'assets/web/icons/laptop-phone-sync.png', // Replace with your asset path
      'label': 'App',
    },
    {
      'iconAsset':
          'assets/web/icons/basil_other.png', // Replace with your asset path (e.g., ellipsis icon)
      'label': 'Other',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Consumer<CustomerCareWebMainProvider>(
      builder: (context, provider, child) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: List.generate(_actions.length, (index) {
            final action = _actions[index];
            final isSelected = provider.selectedActionIndex == index;
            final color = isSelected ? Colors.white : Colors.black;

            return Padding(
              padding:
                  const EdgeInsets.symmetric(vertical: 5, horizontal: 14.0),
              child: GestureDetector(
                onTap: () {
                  provider.setSelectedActionIndex(index);
                },
                child: Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
                  decoration: BoxDecoration(
                    // color: color.withOpacity(0.1),
                    color: isSelected ? blue8ED0 : Colors.white,
                    borderRadius: BorderRadius.circular(20.0),
                    border: Border.all(
                      color: isSelected ? blue8ED0 : Colors.white,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(
                        action['iconAsset'],
                        width: 20,
                        height: 20,
                        color: color,
                      ),
                      SizedBox(width: 4.0),
                      Text(
                        action['label'],
                        style: TextStyle(
                          color: color,
                          fontWeight:
                              isSelected ? FontWeight.w600 : FontWeight.w500,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        );
      },
    );
  }
}

/// Resolves the display customer status from a customer/enquiry map,
/// accounting for cancellation and active vacation windows.
String _resolveCustomerListStatus(Map<String, dynamic> customer) {
  final String rawStatus =
      (customer['CUSTOMER_STATUS'] ?? customer['ENQUIRY_STATUS'] ?? '')
          .toString()
          .trim();
  final String dbStatus = (customer['STATUS'] ?? '').toString().trim();

  if (dbStatus.toUpperCase() == 'CANCEL' &&
      rawStatus.toUpperCase() == 'INACTIVE') {
    return 'CANCEL';
  }
  if (rawStatus.toUpperCase() == 'INACTIVE') {
    return 'INACTIVE';
  }
  if (rawStatus.isEmpty) {
    return 'PENDING';
  }

  final dynamic vacationFrom = customer['VACATION_FROM'];
  final dynamic vacationTo = customer['VACATION_TO'];
  if (vacationFrom is Timestamp && vacationTo is Timestamp) {
    final now = DateTime.now();
    if (now.isAfter(vacationFrom.toDate()) &&
        now.isBefore(vacationTo.toDate())) {
      return 'VACATION';
    }
    return 'ACTIVE';
  }

  return rawStatus.toUpperCase();
}

/// Returns the semantic color matching Customer Care's status conventions.
Color _customerListStatusColor(String status) {
  switch (status.toUpperCase()) {
    case 'PENDING':
      return const Color(0xFFFFA726);
    case 'ACTIVE':
      return const Color(0xFF4CAF50);
    case 'CANCELLED':
    case 'CANCEL':
    case 'INACTIVE':
      return const Color(0xFFC62828);
    case 'VACATION':
      return const Color(0xFF00796B);
    default:
      return Colors.black;
  }
}
