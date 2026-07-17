import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/showDialogs/MarkVacation_showDialog.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/showDialogs/OtherCall_showDialog.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/showDialogs/ShiftCustomer_showDialogue.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/showDialogs/SplitAccount_showDialogue.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/showDialogs/raise_a_ticket.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../views/PhoneOrderCustomerCareWeb/PhoneOrderPageCustomerCareWeb.dart';

class Buttons_customerDetails extends StatelessWidget {
  String custID,region;
   Buttons_customerDetails({super.key,required this.custID,required this.region});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Container(
      child: Column(
        children: [
          Row(
            // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              InkWell(
                onTap: () {
                  // showDialog(
                  //   context: context,
                  //   builder: (context) {
                  //     return PhoneOrderPage_CustomerCareWeb(region: region,cusID: custID,isEdit: false,docID: "", routeId: '',
                  //     cusDsrBottles: ,
                  //     );
                  //   },
                  // );
                },
                child: Container(
                  height: height / 14,
                  width: width / 5,
                  decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(30)),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 18,
                              backgroundColor: blue66FF.withAlpha(10),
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
                  // showDialog(
                  //   context: context,
                  //   builder: (context) {
                  //     return ShiftCustomer_showDialogue(cusID: custID,region: region, routeId: '',);
                  //   },
                  // );
                },
                child: Container(
                  height: height / 14,
                  width: width / 5,
                  decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(30)),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 18,
                              backgroundColor: blueC6E1.withAlpha(10),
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
                      return SplitAccountScreen();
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
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 18,
                              backgroundColor: blue0DED.withAlpha(8),
                              child: Center(
                                  child: Image.asset(
                                "assets/icons/splitA:c.png",
                                scale: 5.8,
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
                  print("11111");

                  showDialog(
                    context: context,
                    builder: (context) {
                      return MarkVacation_showDialog(customer: "",);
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
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 18,
                              backgroundColor: yellowD300.withAlpha(10),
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
          // Row(
          //   children: [
          //     InkWell(
          //       onTap: () {
          //         showDialog(
          //           context: context,
          //           builder: (context) {
          //             return raise_a_ticket(id: '', customerMessage: '', briefComplaint: '', assignedTo: '',subIssue: "",mainIssue: "",
          //             subDetailsIssue: "",);
          //           },
          //         );
          //       },
          //       child: Container(
          //         height: height / 14,
          //         width: width / 5,
          //         decoration: BoxDecoration(
          //             color: whiteFFFF,
          //             borderRadius: BorderRadius.circular(30)),
          //         child: Padding(
          //           padding: const EdgeInsets.symmetric(horizontal: 10),
          //           child: Row(
          //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //             children: [
          //               Row(
          //                 children: [
          //                   CircleAvatar(
          //                     radius: 18,
          //                     backgroundColor: orange8000.withAlpha(10),
          //                     child: Center(
          //                       child: Image.asset(
          //                         "assets/web/icons/raise_a_ticket.png",
          //                         scale: 5,
          //                       ),
          //                     ),
          //                   ),
          //                   sizedBoxWT10,
          //                   Text_Widget(
          //                     text: "Raise a Ticket",
          //                     fontSize: font12,
          //                     fontweight: wt400,
          //                     color: black0000,
          //                   ),
          //                 ],
          //               ),
          //               Icon(
          //                 Icons.arrow_forward_ios,
          //                 color: grey4F4F,
          //                 size: 15,
          //               )
          //             ],
          //           ),
          //         ),
          //       ),
          //     ),
          //     sizedBoxWT25,
          //     /****** remove sizedbox********/
          //     InkWell(
          //       onTap: () {
          //         showDialog(
          //           context: context,
          //           builder: (context) {
          //             return OtherCall_showDialog();
          //           },
          //         );
          //       },
          //       child: Container(
          //         height: height / 14,
          //         width: width / 5.3,
          //         decoration: BoxDecoration(
          //             color: whiteFFFF,
          //             borderRadius: BorderRadius.circular(30)),
          //         child: Padding(
          //           padding: const EdgeInsets.symmetric(horizontal: 10),
          //           child: Row(
          //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //             children: [
          //               Row(
          //                 children: [
          //                   CircleAvatar(
          //                     radius: 18,
          //                     backgroundColor: grey7070.withAlpha(8),
          //                     child: Center(
          //                         child: Icon(
          //                       Icons.more_horiz,
          //                       color: black0000,
          //                       size: 20,
          //                     )),
          //                   ),
          //                   sizedBoxWT10,
          //                   Text_Widget(
          //                     text: "Other Call",
          //                     fontSize: font12,
          //                     fontweight: wt400,
          //                     color: black0000,
          //                   ),
          //                 ],
          //               ),
          //               Icon(
          //                 Icons.arrow_forward_ios,
          //                 color: grey4F4F,
          //                 size: 15,
          //               )
          //             ],
          //           ),
          //         ),
          //       ),
          //     ),
          //   ],
          // ),
        ],
      ),
    );
  }
}
