import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Views/Customer/CustomerDetails_salesmanSalesManager.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import 'package:riviere/Widgets/customerCardWidget.dart';
import 'package:riviere/Widgets/searchBar_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class CustomersSalesman_salesManager extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
   CustomersSalesman_salesManager({super.key,required this.addedById,required this.addedByName,required this.addedByPhone});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: Appbar_Widget(
        title: 'Customers',
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        child: Column(
          children: [
            ///searchbar
            SearchBar_Widget(
              label: "Search",
              textColor: grey9B9B,
            ),
            sizedBoxHT10,
            ///calender
            Container(
              color: whiteFFFF,
              child: HorizontalCalendar(staffRegionId: '',),
            ),
            sizedBoxHT10,
            ///totalcustomers
            Container(
              height: height / 35,
              decoration: BoxDecoration(
                  color: whiteFFFF, borderRadius: BorderRadius.circular(25)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text_Widget(
                    text: "Total Customers : ",
                    fontSize: font14,
                    fontweight: wt400,
                    color: grey5454,
                  ),
                  Text_Widget(
                    text: "14",
                    fontSize: font14,
                    fontweight: wt700,
                    color: blue3F9D,
                  )
                ],
              ),
            ),
            sizedBoxHT10,
            ///customers
            Expanded(
              child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: 3,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 18),
                      child: InkWell(
                        onTap: () {
                          callNext(
                              CustomerDetails_salesmanSalesManager(addedById: addedById, addedByName: addedByName, addedByPhone: addedByPhone,), context);
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Image.asset(
                                    "assets/images/corporate_fare.png",
                                    scale: 4,
                                  ),
                                  sizedBoxWT5,
                                  Text_Widget(
                                    text: "Demo Building Name",
                                    fontSize: 14,
                                    fontweight: FontWeight.w500,
                                    color: black1111,
                                  ),
                                ],
                              ),
                              sizedBoxHT5,
                              Row(
                                children: [
                                  Container(
                                    width: width / 3,
                                    height: height / 32,
                                    decoration: BoxDecoration(
                                      color: whiteF7F7,
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                    child: Center(
                                      child: Text_Widget(
                                        text: "Enquiry : 05-07-2024",
                                        fontSize: font10,
                                        fontweight: wt400,
                                        color: black1111,
                                      ),
                                    ),
                                  ),
                                  sizedBoxWT8,
                                  Container(
                                    width: width / 3,
                                    height: height / 32,
                                    decoration: BoxDecoration(
                                      color: whiteF7F7,
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                    child: Center(
                                      child: Text_Widget(
                                        text: "Follow Up : 05-07-2024",
                                        fontSize: font10,
                                        fontweight: wt400,
                                        color: black1111,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              sizedBoxHT10,
                              CustomerCardWidget(
                                showContactButtons: true,
                              )
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
            ),
          ],
        ),
      ),
    );
  }
}
