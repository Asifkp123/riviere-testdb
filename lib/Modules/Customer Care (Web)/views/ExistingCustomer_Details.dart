import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Container/ActivityLogs_Widget.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Container/ConsumptionHistory_Widget.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Container/CreditHistory_Widget.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Container/ProductStatus_widget.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Container/ServiceAgreement_Widget.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/ThreeDropDown_Containers.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/appbarWidget/appbarWithblue.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/showDialogs/MarkVacation_showDialog.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/showDialogs/NewConnections_showDialog.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/showDialogs/OtherCall_showDialog.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/showDialogs/ShiftCustomer_showDialogue.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/showDialogs/SplitAccount_showDialogue.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/showDialogs/addNewCustomer.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/showDialogs/raise_a_ticket.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../Sales Executive/models/customerDetailsModel.dart';
import '../../Salesman/views/currentStatusScreen/widgets/customAlertDialog2.dart';
import '../Controllers/CustomerCareWebMainProvider.dart';
import '../Controllers/pendingTasksProvider.dart';
import '../Widgets/callBackMentiningAler.dart';
import '../Widgets/otherCallForCustomerCare.dart';
import '../Widgets/raise_a_ticket_for_customer.dart';
import '../Widgets/serviceRequestForCustomerCare.dart';
import 'PhoneOrderCustomerCareWeb/PhoneOrderPageCustomerCareWeb.dart';

class ExistingCustomer_Details extends StatelessWidget {
  String customer,region;
  final List<Map<String, dynamic>> customers;
  ExistingCustomer_Details({super.key, required this.customer,required this.region,required this.customers});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      body: SingleChildScrollView(
        child: Consumer<CustomerCareWebMainProvider>(
          builder: (context,value,child) {
            return Column(
              children: [
                const appbarWithblue(),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 1st column
                    Padding(
                      padding: const EdgeInsets.only(left: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          sizedBoxHT20,
                          // Row(
                          //   children: [
                          //     Container(
                          //       width: width / 7,
                          //       height: height / 17,
                          //       decoration: BoxDecoration(
                          //           color: blue8ED0,
                          //           borderRadius: BorderRadius.circular(5)),
                          //       child: Padding(
                          //         padding: const EdgeInsets.only(left: 10),
                          //         child: Row(
                          //           children: [
                          //             const CircleAvatar(
                          //               radius: 15,
                          //               backgroundColor: blue3F9D,
                          //               child: Center(
                          //                   child: Icon(
                          //                 Icons.person_outline_outlined,
                          //                 color: whiteFFFF,
                          //                 size: 20,
                          //               )),
                          //             ),
                          //             sizedBoxWT10,
                          //             Column(
                          //               crossAxisAlignment:
                          //                   CrossAxisAlignment.start,
                          //               mainAxisAlignment: MainAxisAlignment.center,
                          //               children: [
                          //                 Text_Widget(
                          //                   text: "055 7483347",
                          //                   fontSize: font10,
                          //                   fontweight: wt500,
                          //                   color: whiteFFFF,
                          //                 ),
                          //                 Text_Widget(
                          //                   text: "Muhammed Faris KK",
                          //                   fontSize: font8,
                          //                   fontweight: wt400,
                          //                   color: whiteFFFF,
                          //                 ),
                          //               ],
                          //             ),
                          //           ],
                          //         ),
                          //       ),
                          //     ),
                          //     sizedBoxWT15,
                          //     Container(
                          //       width: width / 7,
                          //       height: height / 17,
                          //       decoration: BoxDecoration(
                          //           color: whiteFFFF,
                          //           borderRadius: BorderRadius.circular(5)),
                          //       child: Padding(
                          //         padding: const EdgeInsets.only(left: 10),
                          //         child: Row(
                          //           children: [
                          //             const CircleAvatar(
                          //               radius: 15,
                          //               backgroundColor: blueF3FF,
                          //               child: Center(
                          //                   child: Icon(
                          //                 Icons.person_outline_outlined,
                          //                 color: blue3F9D,
                          //                 size: 20,
                          //               )),
                          //             ),
                          //             sizedBoxWT10,
                          //             Column(
                          //               crossAxisAlignment:
                          //                   CrossAxisAlignment.start,
                          //               mainAxisAlignment: MainAxisAlignment.center,
                          //               children: [
                          //                 Text_Widget(
                          //                   text: "055 7483347",
                          //                   fontSize: font10,
                          //                   fontweight: wt500,
                          //                   color: black1111,
                          //                 ),
                          //                 Text_Widget(
                          //                   text: "Al Waza",
                          //                   fontSize: font8,
                          //                   fontweight: wt400,
                          //                   color: black1111,
                          //                 ),
                          //               ],
                          //             ),
                          //           ],
                          //         ),
                          //       ),
                          //     ),
                          //   ],
                          // ),
                          Consumer<CustomerCareWebMainProvider>(
                            builder: (context, carePro, child) {
                              return Row(
                                children: carePro.customerDataForNewStructireHome.isEmpty
                                    ? [
                                  Container(
                                    width: MediaQuery.of(context).size.width / 7,
                                    height: MediaQuery.of(context).size.height / 17,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF8ED0),
                                      borderRadius: BorderRadius.circular(5),
                                    ),
                                    child: const Center(child: Text("No data")),
                                  ),
                                ]
                                    : carePro.customerDataForNewStructireHome.asMap().entries.map((entry) {
                                  int index = entry.key;
                                  Map<String, dynamic> customer = entry.value;
                                  return GestureDetector(
                                    onTap: () {
                                      carePro.setSelectedIndexNewStructure(index);
                                      // callNext(
                                      //   PhoneOrderPage_CustomerCareWeb(
                                      //     region: customer['REGION'] ?? '',
                                      //     cusID: customer['CUSTOMER_ID'] ?? '',
                                      //     docID: "",
                                      //     isEdit: false,
                                      //   ),
                                      //   context,
                                      // );
                                    },
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 10),
                                      child: Container(
                                        width: MediaQuery.of(context).size.width / 7,
                                        height: MediaQuery.of(context).size.height / 17,
                                        decoration: BoxDecoration(
                                          color: carePro.selectedIndex == index ?  blue8ED0 : Colors.white,
                                          borderRadius: BorderRadius.circular(5),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.only(left: 10),
                                          child: Row(
                                            children: [
                                              CircleAvatar(
                                                radius: 15,
                                                backgroundColor: const Color(0xFF3F9D),
                                                child: Center(
                                                  child: Icon(
                                                    Icons.person_outline_outlined,
                                                    color:  carePro.selectedIndex == index ?Colors.white:Colors.black,
                                                    size: 20,
                                                  ),
                                                ),
                                              ),
                                              const SizedBox(width: 10),
                                              Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                children: [
                                                  Text_Widget(
                                                    text: customer['CUSTOMER_NAME'] ?? '',
                                                    fontSize: 10,
                                                    fontweight: FontWeight.w400,
                                                    color: carePro.selectedIndex == index ? Colors.white : Colors.black,
                                                  ),
                                                  Text_Widget(
                                                    text: customer['CUSTOMER_PHONE'] ?? '',
                                                    fontSize: 8,
                                                    fontweight: FontWeight.w500,
                                                    color: carePro.selectedIndex == index ? Colors.white : Colors.black,
                                                  ),

                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                }).toList(),
                              );
                            },
                          ),
                          sizedBoxHT25,
                          Text_Widget(
                            text: "Good morning!",
                            fontSize: font10,
                            fontweight: wt700,
                            color: orange7100,
                          ),
                          Text_Widget(
                            text:
                                "Thank you for calling Riviere water, my name is Rashid, How may I assist you?",
                            fontSize: font12,
                            fontweight: wt400,
                            color: black1111,
                          ),
                          sizedBoxHT15,
                          // customer message container start
                          Container(
                            // margin:  EdgeInsets.only(top: 5,left: 16,right: 16),
                            height: height / 7,
                            width: width / 2.35,
                            decoration: BoxDecoration(
                              color: whiteFFFF,
                              // color: Colors.amber,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.only(
                                left: 15,
                                top: 10,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                    text: "Customer Message",
                                    fontSize: font10,
                                    fontweight: wt600,
                                    color: blue3F9D,
                                  ),
                                  TextField(
                                    keyboardType: TextInputType.text,
                                    controller: value.tempCustomerMessageController,
                                    decoration: InputDecoration(
                                      border: const OutlineInputBorder(
                                        borderSide: BorderSide.none,
                                      ),
                                      // labelText: "Customer Message",
                                      hintText: "Type here...",
                                      contentPadding: EdgeInsets.zero,
                                      hintStyle: TextStyle(
                                        color: grey9B9B,
                                        fontSize: font10,
                                        fontWeight: wt400,
                                      ),
                                    ),
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      InkWell(
                                        onTap: () {
                                          // value.addCustomerMessage();
                                          markStorageDialog(context,customer);

                                        },
                                        child: Container(
                                          // margin: const EdgeInsets.only(left: 420, top: 1),
                                          // width: width / 17,

                                          width:100,

                                          height: height / 27,
                                          decoration: BoxDecoration(
                                            border: Border.all(color: grey),
                                            borderRadius: BorderRadius.circular(20),
                                            // color: blue3F9D,
                                            color: Colors.white,
                                          ),
                                          child: Center(
                                              child: Text_Widget(
                                                text: "Call Back",
                                                fontSize: font10,
                                                fontweight: wt500,
                                                // color: whiteFFFF,
                                                color: black0000,
                                              )),
                                        ),
                                      ),
                                      SizedBox(width: 5,),
                                      InkWell(
                                        onTap: () {
                                          value.addCustomerMessage();
                                        },
                                        child: Container(
                                          // width: width / 17,
                                          width:100,
                                          height: height / 27,
                                          decoration: BoxDecoration(

                                            borderRadius: BorderRadius.circular(20),
                                            color: blue3F9D,
                                            // color: Colors.greenAccent,

                                          ),
                                          child: Center(
                                              child: Text_Widget(
                                                text: "Save",
                                                fontSize: font10,
                                                fontweight: wt500,
                                                color: whiteFFFF,
                                              )),
                                        ),
                                      ),
                                    ],
                                  ),


                                ],
                              ),
                            ),
                          ),

                        // complete container good morning customer message phone order buttons
                        sizedBoxHT25,
                        Container(
                          child: Column(
                            children: [
                              Consumer<CustomerCareWebMainProvider>(
                                  builder: (context1, admin, child) {
                                return Row(
                                  // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                  children: [
                                    InkWell(
                                      onTap: () {
                                        // admin. clearselectedProducts();
                                        // admin.getAllProducts();


                                        callNext(
                                            PhoneOrderPage_CustomerCareWeb(region:value.selectedCustomerRegionForNewStructure,cusID: value.selectedCustomerIDForNewStructure,docID: "",isEdit: false,),
                                            context);
                                      },
                                      child: Container(
                                        height: height / 14,
                                        width: width / 5,
                                        decoration: BoxDecoration(
                                            color: whiteFFFF,
                                            borderRadius:
                                                BorderRadius.circular(30)),
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 10),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Row(
                                                children: [
                                                  CircleAvatar(
                                                    radius: 18,
                                                    backgroundColor:
                                                        blue66FF.withAlpha(10),
                                                    child: Center(
                                                        child: Image.asset(
                                                      "assets/phonorder.png",
                                                      scale: 5.5,
                                                    )),

                                                    // Center(child: Image.asset("assets/icons/order.png",scale: 1,),),
                                                  ),
                                                  sizedBoxWT10,
                                                  Text_Widget(
                                                    text: "Phone Order",
                                                    fontSize: font12,
                                                    fontweight: wt400,
                                                    color: black0000,
                                                  ),
                                                ],
                                              ),
                                              const Icon(
                                                Icons.arrow_forward_ios,
                                                color: grey4F4F,
                                                size: 15,
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                    sizedBoxWT25,
                                    /****** remove sizedbox********/
                                    InkWell(
                                      onTap: () {
                                        value.fetchDSRbottle(customer);

                                        showDialog(
                                          context: context,
                                          builder: (context) {
                                            return ShiftCustomer_showDialogue(
                                                region:value.selectedCustomerRegionForNewStructure,cusID: value.selectedCustomerIDForNewStructure
                                            );
                                          },
                                        );

                                      },
                                      child: Container(
                                        height: height / 14,
                                        width: width / 5,
                                        decoration: BoxDecoration(
                                            color: whiteFFFF,
                                            borderRadius:
                                                BorderRadius.circular(30)),
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 10),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Row(
                                                children: [
                                                  CircleAvatar(
                                                    radius: 18,
                                                    backgroundColor:
                                                        blueC6E1.withAlpha(10),
                                                    child: Center(
                                                      child: Image.asset(
                                                        "assets/icons/shiftCustomer_Icon.png",
                                                        scale: 2.5,
                                                      ),
                                                    ),
                                                    // Center(child: Icon(Icons.local_dining,color: blue66FF,size: 20,)),

                                                    // Center(child: Image.asset("assets/icons/order.png",scale: 1,),),
                                                  ),
                                                  sizedBoxWT10,
                                                  Text_Widget(
                                                    text: "Shift Customer",
                                                    fontSize: font12,
                                                    fontweight: wt400,
                                                    color: black0000,
                                                  ),
                                                ],
                                              ),
                                              const Icon(
                                                Icons.arrow_forward_ios,
                                                color: grey4F4F,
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
                                  InkWell(
                                    onTap: () {
                                      showDialog(
                                        context: context,
                                        builder: (context) {
                                          return const SplitAccount_showDialogue();
                                        },
                                      );
                                    },
                                    child: Container(
                                      height: height / 14,
                                      width: width / 5,
                                      decoration: BoxDecoration(
                                          color: whiteFFFF,
                                          borderRadius:
                                              BorderRadius.circular(30)),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Row(
                                              children: [
                                                CircleAvatar(
                                                  radius: 18,
                                                  backgroundColor:
                                                      blue0DED.withAlpha(8),
                                                  child: Center(
                                                      child: Image.asset(
                                                    "assets/icons/splitAc.png",
                                                    scale: 5.5,
                                                  )),

                                                  // Center(child: Image.asset("assets/icons/order.png",scale: 1,),),
                                                ),
                                                sizedBoxWT10,
                                                Text_Widget(
                                                  text: "Split Account",
                                                  fontSize: font12,
                                                  fontweight: wt400,
                                                  color: black0000,
                                                ),
                                              ],
                                            ),
                                            const Icon(
                                              Icons.arrow_forward_ios,
                                              color: grey4F4F,
                                              size: 15,
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  sizedBoxWT25,
                                  /****** remove sizedbox********/
                                  InkWell(
                                    onTap: () {
                                      print("222222");

                                      showDialog(
                                        context: context,
                                        builder: (context) {
                                          return MarkVacation_showDialog(
                                            customer: customer,
                                          );
                                        },
                                      );
                                    },
                                    child: Container(
                                      height: height / 14,
                                      width: width / 5,
                                      decoration: BoxDecoration(
                                          color: whiteFFFF,
                                          borderRadius:
                                              BorderRadius.circular(30)),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Row(
                                              children: [
                                                CircleAvatar(
                                                  radius: 18,
                                                  backgroundColor:
                                                      yellowD300.withAlpha(10),
                                                  child: Center(
                                                    child: Image.asset(
                                                      "assets/icons/markVacation_Img.png",
                                                      scale: 2.5,
                                                    ),
                                                  ),
                                                  // Center(child: Icon(Icons.local_dining,color: blue66FF,size: 20,)),

                                                  // Center(child: Image.asset("assets/icons/order.png",scale: 1,),),
                                                ),
                                                sizedBoxWT10,
                                                Text_Widget(
                                                  text: "Mark Vacation",
                                                  fontSize: font12,
                                                  fontweight: wt400,
                                                  color: black0000,
                                                ),
                                              ],
                                            ),
                                            const Icon(
                                              Icons.arrow_forward_ios,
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
                              //3rd Row

                              sizedBoxHT20,
                              Row(
                                children: [
                                  InkWell(
                                    onTap: () {
                                      value.clearRaisaTicketFormData();
                                      showDialog(
                                        context: context,
                                        builder: (context) {
                                          return RaiseATicketForCustomer(
                                            cusId: customer,
                                          );
                                        },
                                      );
                                    },
                                    child: Container(
                                      height: height / 14,
                                      width: width / 5,
                                      decoration: BoxDecoration(
                                          color: whiteFFFF,
                                          borderRadius:
                                              BorderRadius.circular(30)),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Row(
                                              children: [
                                                CircleAvatar(
                                                  radius: 18,
                                                  backgroundColor:
                                                      orange8000.withAlpha(10),
                                                  child: Center(
                                                    child: Image.asset(
                                                      "assets/icons/raise_a_ticket.png",
                                                      scale: 5,
                                                    ),
                                                  ),
                                                ),
                                                sizedBoxWT10,
                                                Text_Widget(
                                                  text: "Raise a Ticket",
                                                  fontSize: font12,
                                                  fontweight: wt400,
                                                  color: black0000,
                                                ),
                                              ],
                                            ),
                                            const Icon(
                                              Icons.arrow_forward_ios,
                                              color: grey4F4F,
                                              size: 15,
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  sizedBoxWT25,
                                  /****** remove sizedbox********/
                                  InkWell(
                                    onTap: () {
                                      showDialog(
                                        context: context,
                                        builder: (context) {
                                          return OtherCallForCustomerCare(
                                            cusId: customer,
                                          );
                                        },
                                      );
                                    },
                                    child: Container(
                                      height: height / 14,
                                      width: width / 5,
                                      decoration: BoxDecoration(
                                          color: whiteFFFF,
                                          borderRadius:
                                              BorderRadius.circular(30)),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Row(
                                              children: [
                                                CircleAvatar(
                                                  radius: 18,
                                                  backgroundColor:
                                                      grey7070.withAlpha(8),
                                                  child: const Center(
                                                      child: Icon(
                                                    Icons.more_horiz,
                                                    color: black0000,
                                                    size: 20,
                                                  )),
                                                ),
                                                sizedBoxWT10,
                                                Text_Widget(
                                                  text: "Other Call",
                                                  fontSize: font12,
                                                  fontweight: wt400,
                                                  color: black0000,
                                                ),
                                              ],
                                            ),
                                            const Icon(
                                              Icons.arrow_forward_ios,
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
                              sizedBoxHT20,
                              //4th Row
                              Row(children: [
                                InkWell(
                                  onTap: () {
                                    callNext(
                                        const AddNewCustomerScreen(), context);
                                  },
                                  child: Container(
                                    height: height / 14,
                                    width: width / 5,
                                    decoration: BoxDecoration(
                                        color: whiteFFFF,
                                        borderRadius:
                                            BorderRadius.circular(30)),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              CircleAvatar(
                                                radius: 18,
                                                backgroundColor:
                                                    pink1fF9F.withAlpha(10),
                                                child: Center(
                                                  child: Image.asset(
                                                    "assets/icons/NewConnection.png",
                                                    scale: 5,
                                                  ),
                                                ),
                                              ),
                                              sizedBoxWT10,
                                              Text_Widget(
                                                text: "New Connection",
                                                fontSize: font12,
                                                fontweight: wt400,
                                                color: black0000,
                                              ),
                                            ],
                                          ),
                                          const Icon(
                                            Icons.arrow_forward_ios,
                                            color: grey4F4F,
                                            size: 15,
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                sizedBoxWT25,
                                InkWell(
                                  onTap: () {
                                    showDialog(
                                      context: context,
                                      builder: (BuildContext context) {
                                        return ServiceRequestForCustomerCare(
                                          cusID: customer,
                                        );
                                      },
                                    );
                                  },
                                  child: Container(
                                    height: height / 14,
                                    width: width / 5,
                                    decoration: BoxDecoration(
                                        color: whiteFFFF,
                                        borderRadius:
                                            BorderRadius.circular(30)),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              CircleAvatar(
                                                radius: 18,
                                                backgroundColor:
                                                    pink1fF9F.withAlpha(10),
                                                child: Center(
                                                  child: Image.asset(
                                                    "assets/icons/power-service.png",
                                                    scale: 5,
                                                  ),
                                                ),
                                              ),
                                              sizedBoxWT10,
                                              Text_Widget(
                                                text: "Service Request",
                                                fontSize: font12,
                                                fontweight: wt400,
                                                color: black0000,
                                              ),
                                            ],
                                          ),
                                          const Icon(
                                            Icons.arrow_forward_ios,
                                            color: grey4F4F,
                                            size: 15,
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ])
                            ],
                          ),
                        ),

                        sizedBoxHT25,
                        //Activity Logs
                        const ActivityLogs_Widget(),
                        sizedBoxHT25,
                        //Consumption History
                        const ConsumptionHistory_Widget(),
                        sizedBoxHT25,
                        //Service Agreements
                        ServiceAgreementWidget(customerId: customer),
                        sizedBoxHT25,
                        //Credit History
                        const CreditHistory_Widget(),
                        sizedBoxHT120,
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
                       ProductStatus_widget(custId: customer,),
                      sizedBoxHT25,
                      // information

                      const ThreeDropDown_Containers()
                    ],
                  ),
                ],
              ),
            ],
          );
        }),
      ),
    );
  }
}
void markStorageDialog(BuildContext context, String customer) {
  var height = MediaQuery.of(context).size.height;

  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        backgroundColor: greyF3F3,
        insetPadding: const EdgeInsets.symmetric(horizontal: 15),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        content: Consumer<CustomerCareWebMainProvider>(
          builder: (context1, value100, child) {
            return SizedBox(
              width: 300,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CallBackScreen(customer: customer),
                  const SizedBox(height: 10),
/*
                  InkWell(
                    onTap: value100.selectedAgent == null
                        ? null
                        : () {
                      // value100.addCustomerMessageToFirestore(
                      //   customerId: customer,
                      //   context: context,
                      //   agent: value100.selectedAgent!,
                      // );
                    },
                    child: Container(
                      width: 100,
                      height: height / 27,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: blue3F9D,
                      ),
                      child: Center(
                        child: Text_Widget(
                          text: "Save",
                          fontSize: font10,
                          fontweight: wt500,
                          color: whiteFFFF,
                        ),
                      ),
                    ),
                  ),
*/
                ],
              ),
            );
          },
        ),
      );
    },
  );
}