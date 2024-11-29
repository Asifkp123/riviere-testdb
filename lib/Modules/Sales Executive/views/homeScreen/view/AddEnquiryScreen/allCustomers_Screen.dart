import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Modules/Sales%20Executive/customerDetails_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/phoneOrderScreen/phoneOrder2_Screen.dart';
import 'package:riviere/Widgets/buttonWidgets/iconTextButton_Widget.dart';
import 'package:riviere/Widgets/filter_Widget.dart';
import 'package:riviere/Widgets/searchBar_Widget.dart';

import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/containerWidgets/homeContainer_Widget.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';

class AllCustomersScreen extends StatelessWidget {
  const AllCustomersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              SearchBar_Widget(
                length: width / 1.3,
              ),
              Filter_Widget(onPressed: () {}),
            ],
          ),
        ),
        SizedBox(
          width: width / 1.08,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                child: Row(
                  children: [
                    const Icon(
                      Icons.corporate_fare_outlined,
                      size: 12,
                      color: black0000,
                    ),
                    sizedBoxWT3,
                    Text_Widget(
                      text: 'Building',
                      fontSize: font12,
                      color: grey8181,
                    ),
                  ],
                ),
              ),
              SizedBox(
                child: Row(
                  children: [
                    const Image(
                      image: AssetImage('assets/icons/stackIcon.png'),
                      width: 12,
                      color: black0000,
                    ),
                    sizedBoxWT3,
                    Text_Widget(
                      text: 'floor',
                      fontSize: font12,
                      color: grey8181,
                    ),
                  ],
                ),
              ),
              SizedBox(
                child: Row(
                  children: [
                    const Icon(
                      Icons.circle,
                      size: 12,
                      color: greenCF08,
                    ),
                    sizedBoxWT3,
                    Text_Widget(
                      text: 'New',
                      fontSize: font12,
                      color: grey8181,
                    ),
                  ],
                ),
              ),
              SizedBox(
                  child: Row(
                children: [
                  const Icon(
                    Icons.remove_circle,
                    size: 12,
                    color: red30000,
                  ),
                  sizedBoxWT3,
                  Text_Widget(
                    text: 'DND',
                    fontSize: font12,
                    color: grey8181,
                  ),
                ],
              )),
              sizedBoxWT10,
              IconTextButton_Widget(
                  image: 'assets/icons/order.png',
                  label: 'Phone Orders',
                  height: height / 24.7,
                  width: width / 2.9,
                  backgroundColor: blue8ED0,
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PhoneOrder2Screen(),
                        ));
                  })
            ],
          ),
        ),
        ListView.builder(
            physics: NeverScrollableScrollPhysics(),
            itemCount: 3,
            shrinkWrap: true,
            itemBuilder: (context, index) {
              return InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => CustomerDetailsScreen()),
                    );
                  },
                  child: HomeContainer_Widget());
            }),
      ],
    );
  }
}
