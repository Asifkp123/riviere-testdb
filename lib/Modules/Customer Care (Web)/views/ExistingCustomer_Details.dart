import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Container/ActivityLogs_Widget.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Container/ConsumptionHistory_Widget.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Container/CreditHistory_Widget.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Container/ProductStatus_widget.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Container/ServiceAgreement_Widget.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/appbarWidget/appbarWithblue.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/showDialogs/MarkVacation_showDialog.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/showDialogs/PhoneOrder_showDialogue.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/showDialogs/ShiftCustomer_showDialogue.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/showDialogs/SplitAccount_showDialogue.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/showDialogs/raise_a_ticket.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class ExistingCustomer_Details extends StatelessWidget {
  const ExistingCustomer_Details({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      body: SingleChildScrollView(
        child: Column(
          children: [
            appbarWithblue(),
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
                                  CircleAvatar(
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
                                  CircleAvatar(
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
                                margin: EdgeInsets.only(left: 390, top: 1),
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
                                        return PhoneOrder_showDialogue();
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
                                                    child: Icon(
                                                  Icons.check_box_outline_blank,
                                                  color: blue66FF,
                                                  size: 20,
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
                                          Icon(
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
                                        return ShiftCustomer_showDialogue();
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
                                          Icon(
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
                            //2nd row
                            Row(
                              children: [
                                InkWell(
                                  onTap: () {
                                    showDialog(
                                      context: context,
                                      builder: (context) {
                                        return SplitAccount_showDialogue();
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
                                                    blue0DED.withAlpha(8),
                                                child: Center(
                                                    child: Icon(
                                                  Icons.compare_arrows_sharp,
                                                  color: blue0DED,
                                                  size: 20,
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
                                          Icon(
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
                                        return MarkVacation_showDialog();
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
                                          Icon(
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
                                        return raise_a_ticket();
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
                                          Icon(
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
                                Container(
                                  height: height / 14,
                                  width: width / 5.3,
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
                                                  grey7070.withAlpha(8),
                                              child: Center(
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
                                        Icon(
                                          Icons.arrow_forward_ios,
                                          color: grey4F4F,
                                          size: 15,
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            sizedBoxHT20,
                            //4th Row
                            Padding(
                              padding: const EdgeInsets.only(right: 250),
                              child: Container(
                                height: height / 14,
                                width: width / 5.3,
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
                                      Icon(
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
                      ),

                      sizedBoxHT25,
                      //Activity Logs
                      ActivityLogs_Widget(),
                      sizedBoxHT25,
                      //Consumption History
                      ConsumptionHistory_Widget(),
                      sizedBoxHT25,
                      //Service Agreements
                      ServiceAgreement_Widget(),
                      sizedBoxHT25,
                      //Credit History
                      CreditHistory_Widget(),
                      sizedBoxHT120,
                    ],
                  ),
                ),

                // 2nd column
                // next column start product details
                sizedBoxWT80,
                Column(
                  children: [
                    sizedBoxHT20,
                    ProductStatus_widget(),
                    sizedBoxHT25,
                    // information
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                      height: height / 14,
                      width: width / 2,
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.info_rounded,
                                color: blue3F9D,
                              ),
                              sizedBoxWT5,
                              Text_Widget(
                                text: "Information",
                                fontSize: font12,
                                fontweight: wt600,
                              )
                            ],
                          ),
                          CircleAvatar(
                            backgroundColor: blueF3FF,
                            radius: 12,
                            child: Icon(
                              Icons.keyboard_arrow_down,
                              color: blue3F9D,
                              size: 18,
                            ),
                          )
                        ],
                      ),
                    ),
                    sizedBoxHT25,
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                      height: height / 14,
                      width: width / 2,
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.offline_bolt_sharp,
                                color: blue3F9D,
                              ),
                              sizedBoxWT5,
                              Text_Widget(
                                text: "Offers",
                                fontSize: font12,
                                fontweight: wt600,
                              )
                            ],
                          ),
                          CircleAvatar(
                            backgroundColor: blueF3FF,
                            radius: 12,
                            child: Icon(
                              Icons.keyboard_arrow_down,
                              color: blue3F9D,
                              size: 18,
                            ),
                          )
                        ],
                      ),
                    ),
                    sizedBoxHT25,
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                      height: height / 14,
                      width: width / 2,
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.water_drop,
                                color: blue3F9D,
                              ),
                              sizedBoxWT5,
                              Text_Widget(
                                text: "Water Combinations",
                                fontSize: font12,
                                fontweight: wt600,
                              )
                            ],
                          ),
                          CircleAvatar(
                            backgroundColor: blueF3FF,
                            radius: 12,
                            child: Icon(
                              Icons.keyboard_arrow_down,
                              color: blue3F9D,
                              size: 18,
                            ),
                          )
                        ],
                      ),
                    ),
                    // 2nd column end
                    // sizedBoxHT1300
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
