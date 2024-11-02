import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/buttonWidgets/iconTextButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class PhoneordersheadersectionWidgets extends StatelessWidget {
  const PhoneordersheadersectionWidgets({
    super.key,
    this.count,
  });
  final String? count;
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Stack(
      children: [
        SizedBox(
          height: 50,
          width: width / 1.08,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                child: Row(
                  children: [
                    Icon(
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
                    Image(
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
                    Icon(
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
                  Icon(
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
                  onPressed: () {})
            ],
          ),
        ),
        Positioned(
          right: 12,
          top: 2,
          child: CircleAvatar(
            backgroundColor: redF0303,
            radius: 10,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 5.0),
              child: Text(
                count ?? "1",
                style: TextStyle(color: whiteFFFF),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
