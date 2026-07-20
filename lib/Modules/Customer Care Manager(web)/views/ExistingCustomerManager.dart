import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Container/ActivityLogs_Widget.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Container/ConsumptionHistory_Widget.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Container/CreditHistory_Widget.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Container/ProductStatus_widget.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Container/ServiceAgreement_Widget.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/ThreeDropDown_Containers.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/showDialogs/MarkVacation_showDialog.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/showDialogs/NewConnections_showDialog.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/showDialogs/OtherCall_showDialog.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/showDialogs/ShiftCustomer_showDialogue.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/showDialogs/SplitAccount_showDialogue.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/showDialogs/raise_a_ticket.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/HomeScreen_CustomerCare.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../Customer Care (Web)/Controllers/CustomerCareWebMainProvider.dart';
import '../../Customer Care (Web)/Widgets/raise_a_ticket_for_customer.dart';
import '../../Customer Care (Web)/views/PhoneOrderCustomerCareWeb/PhoneOrderPageCustomerCareWeb.dart';

class ExistingCustomerManager extends StatelessWidget {
  String cusID,region,routeId;
  ExistingCustomerManager({super.key, required this.cusID,required this.region,required this.routeId});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    print(width);
    return Scaffold(
      backgroundColor: whiteF7F7,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 26),
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                        height: 55,
                        child: Image.asset("assets/rivier_new.png")),
                    Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text_Widget(
                              text: 'Muhammed Naushad Para...',
                              fontSize: font14,
                              color: const Color(0xFF122CB1),
                              fontweight: wt600,
                            ),
                            Text_Widget(
                              text: '+971 2-8765432',
                              fontSize: font14,
                              color: grey5454,
                              fontweight: wt600,
                            ),
                          ],
                        ),
                        const SizedBox(
                          width: 8,
                        ),
                        const CircleAvatar(
                          radius: 18,
                          backgroundImage: AssetImage('assets/person.png'),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ),
            Container(
              width: width / 1,
              height: height / 10,
              decoration: BoxDecoration(
                  borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(20),
                      bottomRight: Radius.circular(20)),
                  // color: blue3F9D,
                  color: const Color(0xFF122CB1),
                  image: new DecorationImage(
                    image: new AssetImage("assets/web/waterImageAppBar.png"),
                    fit: BoxFit.fill,
                  )),
              child: Center(
                child: Row(
                  children: [
                    sizedBoxWT15,
                    InkWell(
                      onTap: () {
                        back(context);

                      },
                      child: const Icon(
                        Icons.keyboard_arrow_left_outlined,
                        color: whiteFFFF,
                        size: 40,
                      ),
                    ),
                    Expanded(
                      child: Align(
                        alignment: Alignment.center,
                        child: Text_Widget(
                          text:
                              "Like water, great support should be clear, essential, and reach everyone who needs it.",
                          fontSize: font27,
                          fontweight: wt600,
                          color: whiteFFFF,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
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
                      Row(
                        children: [
                          Container(
                            width: width / 7,
                            height: height / 17,
                            decoration: BoxDecoration(
                                color: blue8ED0,
                                borderRadius: BorderRadius.circular(5)),
                            child: Padding(
                              padding: const EdgeInsets.only(left: 10),
                              child: Row(
                                children: [
                                  const CircleAvatar(
                                    radius: 15,
                                    backgroundColor: blue3F9D,
                                    child: Center(
                                        child: Icon(
                                      Icons.person_outline_outlined,
                                      color: whiteFFFF,
                                      size: 20,
                                    )),
                                  ),
                                  sizedBoxWT10,
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text_Widget(
                                        text: "055 7483347",
                                        fontSize: font10,
                                        fontweight: wt500,
                                        color: whiteFFFF,
                                      ),
                                      Text_Widget(
                                        text: "Muhammed Faris KK",
                                        fontSize: font8,
                                        fontweight: wt400,
                                        color: whiteFFFF,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                          sizedBoxWT15,
                          Container(
                            width: width / 7,
                            height: height / 17,
                            decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(5)),
                            child: Padding(
                              padding: const EdgeInsets.only(left: 10),
                              child: Row(
                                children: [
                                  const CircleAvatar(
                                    radius: 15,
                                    backgroundColor: blueF3FF,
                                    child: Center(
                                        child: Icon(
                                      Icons.person_outline_outlined,
                                      color: blue3F9D,
                                      size: 20,
                                    )),
                                  ),
                                  sizedBoxWT10,
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text_Widget(
                                        text: "055 7483347",
                                        fontSize: font10,
                                        fontweight: wt500,
                                        color: black1111,
                                      ),
                                      Text_Widget(
                                        text: "Al Waza",
                                        fontSize: font8,
                                        fontweight: wt400,
                                        color: black1111,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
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
                        width: width / 2.5,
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
                                // controller: emailController,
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
                              Container(
                                margin: const EdgeInsets.only(left: 390, top: 1),
                                width: width / 17,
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
                                )),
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
                            Row(
                              // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                InkWell(
                                  onTap: () {
                                    showDialog(
                                      context: context,
                                      builder: (context) {
                                        return PhoneOrderPage_CustomerCareWeb(region: region,
                                        cusID: "",
                                          docID: "",
                                          isEdit: false,
                                          isEditDetails: false,
                                          routeId: '',
                                          cusDsrBottles: 0,
                                          routeNo:"",


                                        );
                                      },
                                    );
                                  },
                                  child: Container(
                                    height: height / 14,
                                    width: width / 5.3,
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
                                                  "assets/web/phonorder.png",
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
                                Consumer<CustomerCareWebMainProvider>(
                                    builder: (context1, value, child) {
                                    return InkWell(
                                      onTap: () {
                                        value.selectedAgents.clear();
                                        showDialog(
                                          context: context,
                                          builder: (context) {
                                            return ShiftCustomer_showDialogue(
                                              cusID: cusID,
                                              region: region, routeId: routeId,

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
                                                    text: "Shift Location",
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
                                    );
                                  }
                                ),
                              ],
                            ),
                            sizedBoxHT20,
                            //2nd row
                            Row(
                              children: [
                                InkWell(
                                  onTap: () {
                                    showDialog(
                                      context: context,
                                      builder: (context) {
                                        return  SplitAccountScreen();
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
                                                  "assets/icons/splitA:c.png",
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
                                    print("33333");

                                    showDialog(
                                      context: context,
                                      builder: (context) {
                                        return MarkVacation_showDialog(
                                          customer: cusID,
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
                                    showDialog(
                                      context: context,
                                      builder: (context) {
                                        return RaiseATicketForCustomer(
                                          cusId: cusID,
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
                                                    "assets/web/icons/raise_a_ticket.png",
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
                                        return const OtherCall_showDialog();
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
                            Padding(
                              padding: const EdgeInsets.only(right: 250),
                              child: InkWell(
                                onTap: () {
                                  showDialog(
                                    context: context,
                                    builder: (context) {
                                      return const NewConnections_showDialog();
                                    },
                                  );
                                },
                                child: Container(
                                  height: height / 14,
                                  width: width / 5,
                                  decoration: BoxDecoration(
                                      color: whiteFFFF,
                                      borderRadius: BorderRadius.circular(30)),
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
                                                  "assets/web/icons/NewConnection.png",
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
                            ),
                          ],
                        ),
                      ),

                      sizedBoxHT25,
                      //Activity Logs
                      ActivityLogs_Widget(),
                      sizedBoxHT25,
                      //Consumption History
                      const ConsumptionHistory_Widget(),
                      sizedBoxHT25,
                      //Service Agreements
                      // ServiceAgreement_Widget(),
                      sizedBoxHT25,
                      //Credit History
                      const CreditHistory_Widget(),
                      sizedBoxHT120,
                    ],
                  ),
                ),

                // 2nd column
                // next column start product details
                sizedBoxWT25,
                Column(
                  children: [
                    sizedBoxHT20,
                    ProductStatus_widget(custId: cusID,),
                    sizedBoxHT25,
                    // information

                    const ThreeDropDown_Containers()
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
