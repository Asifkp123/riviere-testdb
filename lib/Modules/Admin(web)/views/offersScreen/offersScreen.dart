import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/views/offersScreen/addOfferScreen.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/my_functions.dart';

class OffersScreen extends StatelessWidget {
  OffersScreen({super.key});
  List<String> offerList = [
    'assets/adminImages/offercard1.png',
    'assets/adminImages/offercard2.png',
    'assets/adminImages/offercard3.png',
    'assets/adminImages/offercard4.png',
    'assets/adminImages/offercard5.png',
    'assets/adminImages/offercard6.png',
  ];
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(vertical: 12, horizontal: 8),
            decoration: BoxDecoration(
              color: whiteFFFF,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  spreadRadius: 1,
                  blurRadius: 2,
                  offset: const Offset(0, 4), // changes position of shadow
                ),
              ],
            ),
            child: Row(
              children: [
                Text_Widget(
                  text: "Offers",
                  fontSize: 22,
                  fontweight: wt500,
                ),
                Spacer(),
                Container(
                  width: 200,
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.all(
                      Radius.circular(30.0),
                    ),
                    // color: whiteFFFF,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.5),
                        spreadRadius: 1,
                        blurRadius: 2,
                        offset:
                            const Offset(0, 1), // changes position of shadow
                      ),
                    ],
                  ),
                  child: const TextField(
                    decoration: InputDecoration(
                      fillColor: whiteFFFF,
                      filled: true,
                      hintText: 'Search Here...',
                      prefixIcon: Padding(
                        padding: EdgeInsets.only(left: 10.0),
                        child: Icon(Icons.search),
                      ),
                      border: OutlineInputBorder(
                        borderSide: BorderSide(color: grey5454),
                        borderRadius: BorderRadius.all(
                          Radius.circular(30.0),
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: grey5454),
                        borderRadius: BorderRadius.all(
                          Radius.circular(30.0),
                        ),
                      ),
                      disabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: grey5454),
                        borderRadius: BorderRadius.all(
                          Radius.circular(30.0),
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(30.0)),
                      ),
                    ),
                  ),
                ),
                sizedBoxWT15,
                PrimaryButton_Widget(
                  text: 'Add Offer',
                  fontSize: 19,
                  fontweight: wt500,
                  onPressed: () {
                    callNext(AddOfferScreen(), context);
                  },
                  height: 50,
                )
              ],
            ),
          ),
          sizedBoxHT15,
          GridView.builder(
            shrinkWrap: true,
            itemCount: offerList.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                mainAxisExtent: 150,
                crossAxisCount: 3,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16),
            itemBuilder: (context, index) =>

                //  Image.asset(
                //       offerList[index],
                //       scale: 4,
                //     )

                Container(
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  image: DecorationImage(
                      image: AssetImage(offerList[index]), fit: BoxFit.fill)),
            ),
          )
        ],
      ),
    );
  }
}
