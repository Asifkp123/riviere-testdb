import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/phoneOrderScreen/phoneOrderScreen.dart';
import 'package:riviere/Providers/MainProvider.dart';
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
    return SizedBox(
      height: 50,
      width: width / 1.04,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Consumer<SalesmenHomescreenProvider>(
              builder: (context, value, child) {
            return value.selectedCategory == 'Pending'
                ? Container(
                    padding: EdgeInsets.symmetric(horizontal: 5, vertical: 3),
                    decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(18)),
                    child: const Row(
                      children: [
                        Icon(
                          Icons.list,
                          color: blue3F9D,
                          size: 20,
                        ),
                        Text(
                          "100",
                          style: TextStyle(
                              color: blue3F9D,
                              fontSize: 15,
                              fontWeight: FontWeight.w500),
                        )
                      ],
                    ),
                  )
                : value.selectedCategory == 'Completed'
                    ? Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(18)),
                        child: const Row(
                          children: [
                            Icon(
                              Icons.list,
                              color: blue3F9D,
                              size: 20,
                            ),
                            Text(
                              "6",
                              style: TextStyle(
                                  color: blue3F9D,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500),
                            )
                          ],
                        ),
                      )
                    : Container(
                        padding: EdgeInsets.symmetric(horizontal: 8),
                        decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(18)),
                        child: const Row(
                          children: [
                            Icon(
                              Icons.list,
                              color: blue3F9D,
                              size: 20,
                            ),
                            Text(
                              "7",
                              style: TextStyle(
                                  color: blue3F9D,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500),
                            )
                          ],
                        ),
                      );
          }),
          sizedBoxWT5,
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
          sizedBoxWT5,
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
                  text: 'Floor',
                  fontSize: font11,
                  color: grey8181,
                ),
              ],
            ),
          ),
          sizedBoxWT5,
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
                  fontSize: font11,
                  color: grey8181,
                ),
              ],
            ),
          ),
          sizedBoxWT5,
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
                fontSize: font11,
                color: grey8181,
              ),
            ],
          )),
          sizedBoxWT5,
          SizedBox(
              child: Row(
            children: [
              CircleAvatar(
                radius: 5,
                backgroundColor: yellowD200,
                child: Center(
                  child: Image.asset(
                    'assets/icons/markVacation_Img.png',
                    color: whiteFFFF,
                    scale: 8,
                  ),
                ),
              ),
              sizedBoxWT3,
              Text_Widget(
                text: 'Vacation',
                fontSize: font11,
                color: grey8181,
              ),
            ],
          )),
          Spacer()
        ],
      ),
    );
  }
}
