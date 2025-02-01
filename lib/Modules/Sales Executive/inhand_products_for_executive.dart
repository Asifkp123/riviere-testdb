import 'package:flutter/material.dart';
import '../../Constants/SizedBox.dart';
import '../../Constants/myColors.dart';
import '../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../Widgets/textWidget/texts_Widget.dart';

class InhandProductsForExecutive extends StatelessWidget {
  const InhandProductsForExecutive({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    // Names List
    List<String> names = [
      "Five Gallon Bottle",
      "Mini Water Dispenser",
      "Hot & Cool Dispenser",
      "Manual Pump",
      "Bottle Rak",
    ];

    // Images List
    List<String> images = [
      "assets/Bottle.png",
      "assets/icons/miniwaterdispenser.png",
      "assets/hot&Cool Dispenser.png",
      "assets/manual pump.png",
      "assets/bottleRak.png",
    ];

    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: Appbar_Widget(
        title: 'In Hand Products',
        onBackPressed: () {
          Navigator.pop(context);
        },
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: ListView.builder(
          physics: const BouncingScrollPhysics(),
          itemCount: names.length,
          itemBuilder: (BuildContext context, int index) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Stack(
                children: [

                  Container(
                    padding: const EdgeInsets.only(top: 20),
                    decoration: BoxDecoration(
                      // color: Colors.yellow,
                      borderRadius: BorderRadius.circular(15),

                    ),
                    child: Container(
                      height: height / 5.5,
                      width: width,
                      decoration: BoxDecoration(
                        color: whiteFAFA,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 15),
                        child: Row(
                          children: [
                            // Image Avatar
                            Container(
                              height: height / 12,
                              width: height / 12,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(color:Color(0xffD7D7D7)),
                              ),
                              child: CircleAvatar(
                                backgroundColor: Colors.white,
                                radius: 35,
                                child: Image.asset(
                                  images[index],
                                  fit: BoxFit.contain,
                                  scale: 3,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            // Details Section
                            Expanded(
                              child: Column(
                                // crossAxisAlignment: CrossAxisAlignment.start,
                                // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  // Header Row
                                  sizedBoxHT10,
                                  Row(
                                    mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                    children: const [
                                      Expanded(child: SizedBox()),
                                      Expanded(
                                        child: Align(alignment: Alignment.center,
                                          child: Text_Widget(text: "Issued",
                                                  fontSize: 10,
                                                  color: grey5454,
                                                  fontweight: FontWeight.w400)),
                                        ),

                                      Expanded(
                                        child: Align(alignment: Alignment.center,
                                          child: Text_Widget(text: "Return",
                                                  fontSize: 10,
                                                  color: grey5454,
                                                  fontweight: FontWeight.w400)),
                                        ),

                                      Expanded(
                                        child: Align(alignment: Alignment.center,
                                          child: Text_Widget(text: "Net",fontSize: 10,
                                                  color:grey5454,
                                                  fontweight: FontWeight.w400)),
                                        ),

                                      Expanded(
                                        child: Align(alignment: Alignment.center,
                                          child: Text_Widget(text: "Total",fontSize: 10,
                                                  color: grey5454,
                                                  fontweight: FontWeight.w400)),
                                        ),

                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  // Deposit Row
                                  Row(
                                    mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child:  Text_Widget(text:"Deposit",
                                                fontSize: 12,
                                                color: grey5454,
                                                fontweight: FontWeight.w400)),

                                      ...List.generate(3, (i) {
                                        return Expanded(
                                          child: Container(margin: EdgeInsets.symmetric(horizontal: 3),
                                           // width: width / 10,
                                            height: 25,
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                  color:  whiteEBEB),
                                              color: Colors.white,
                                              borderRadius: BorderRadius.circular(5)
                                            ),
                                            child: Center(
                                              child: Text_Widget(text:
                                                i == 2 ? "5" : "0",
                                                    fontSize: 12,
                                                    color: black1111,
                                                    fontweight: FontWeight.w400),
                                              ),
                                            ),

                                        );
                                      }),
                                      Expanded(
                                        child: Text_Widget(text: "32.5",
                                            textAlign: TextAlign.center,
                                                fontSize: 17,
                                                color: blue3F9D,
                                                fontweight: FontWeight.w600)),
                                    ],
                                  ),
                                   SizedBox(height: 8),
                                  // Sale Row
                                  Row(
                                    mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child:  Text_Widget(text: "Sale",
                                                fontSize: 12,
                                                color: grey5454,
                                                fontweight: FontWeight.w400)),

                                      ...List.generate(3, (i) {
                                        return Expanded(
                                          child: Container(margin: EdgeInsets.symmetric(horizontal: 3),
                                            width: width / 10,
                                            height: 25,
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                  color:  whiteEBEB),
                                              borderRadius: BorderRadius.circular(5),
                                              color: whiteFFFF,
                                            ),
                                            child:  Center(
                                              child: Text_Widget(text:
                                                "0",
                                                    fontSize: 12,
                                                    color: black1111,
                                                    fontweight: FontWeight.w400),
                                              ),
                                            ),

                                        );
                                      }),
                                      Expanded(
                                        child:  Text_Widget(text: "AED",
                                            textAlign: TextAlign.center,
                                                fontSize: 17,
                                                color: blue3F9D,
                                                fontweight: FontWeight.w600)),

                                    ],
                                  ),
                                ],
                              ),
                            ),
                             SizedBox(width: 8),
                            // Total Section
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children:  [
                                SizedBox(height: 5),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  // Name Label
                  Positioned(
                    left: 10,
                    top: 0,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Padding(
                        padding:  EdgeInsets.all(2),
                        child: Container(
                          padding:  EdgeInsets.symmetric(
                              horizontal: 15, vertical: 8),
                          decoration: BoxDecoration(
                            color:  blueF3FF,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Text_Widget(text:
                            names[index],
                                fontSize: 14,
                                fontweight: FontWeight.w500,
                                color: black1111),
                          ),
                        ),
                      ),
                    ),


                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
