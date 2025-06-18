import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/SalesManager/Widgets/custom_autocomplete_search.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class AddRoutesScreen extends StatelessWidget {
  AddRoutesScreen({super.key});

  final List<String> Employees = [
    'Sales Executive',
    'Driver',
    'Store Operator',
    'CC Agent',
    'Cashier',
    'Head Cashier',
    'Finance Manager',
    'Service Technician',
    'Sales Manager',
    'CC Manager',
    'Store Manager',
    'Branch Manager'
  ];
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AdminProvider>(context);

    return Scaffold(
        body: Container(
      height: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: whiteFFFF,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 1,
            blurRadius: 2,
            offset: Offset(0, 3), // changes position of shadow
          ),
        ],
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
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
                    text: "Add Route",
                    fontSize: 22,
                    fontweight: wt500,
                  ),
                ],
              ),
            ),
            sizedBoxHT15,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 20.0),
                  child: Text(
                    'Select Region',
                    style: TextStyle(
                        fontSize: 14, fontWeight: wt400, color: grey9B9B),
                  ),
                ),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 10),
                          decoration: BoxDecoration(
                              color: greyEBEB,
                              borderRadius: BorderRadius.circular(10)),
                          height: 50,
                          width: 400,
                          child: Consumer<AdminProvider>(
                            builder: (context, categoryProvider, child) {
                              return DropdownButtonHideUnderline(
                                child: DropdownButton<String>(
                                  value: categoryProvider
                                          .selectedRegionForAddRoute.isNotEmpty
                                      ? categoryProvider.selectedRegionForAddRoute
                                      : null,
                                  hint: Text("Select Region"),
                                  items:
                                      categoryProvider.regionList.map((region) {
                                    return DropdownMenuItem<String>(
                                      value: region.regionName,
                                      child: Text(region.regionName,
                                          style: TextStyle(
                                              fontSize: 16, color: Colors.black)),
                                    );
                                  }).toList(),
                                  onChanged: (value) {
                                    categoryProvider
                                        .updateRegionForAddRoute(value!);
                                  },
                                  icon: Icon(Icons.keyboard_arrow_down_outlined,
                                      color: Colors.black),
                                ),
                              );
                            },
                          )),
                    ),
                    sizedBoxWT15,
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          color: whiteF5F5,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: CustomAutocomplete(
                                  hintTextSize: 14,
                                  hintTextWeight: wt400,
                                  hintTextColor: Colors.black,
                                  height: 50,
                                  backgroundColor: whiteF5F5,
                                  title: '',
                                  borderRadius: 14,
                                  borderColor: whiteF5F5,
                                  showTitle: false,
                                  hintText: 'Select Route',
                                  options: provider
                                          .selectedRegionForAddRoute.isNotEmpty
                                      ? provider.routeDetailsList
                                          .where((route) =>
                                              route.region ==
                                              provider
                                                  .selectedRegionForAddRoute) // Filtering by selectedRegion
                                          .map((route) => route.routeNo)
                                          .toList()
                                      : [],
                                  onSelected: (String selection) {}),
                            ),
                            InkWell(
                              onTap: () {
                                String routId = DateTime.now()
                                    .millisecondsSinceEpoch
                                    .toString();
                                provider.selectedRegionForAddRoute.isNotEmpty
                                    ? showDialog(
                                        context: context,
                                        builder: (BuildContext context) {
                                          return AlertDialog(
                                            backgroundColor: whiteFFFF,
                                            title: Text('Enter New Route'),
                                            content: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                TextField(
                                                  controller: provider
                                                      .addNewRouteController,
                                                  decoration: InputDecoration(
                                                    filled: true,
                                                    fillColor: whiteF5F5,
                                                    border: OutlineInputBorder(
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                                14),
                                                        borderSide:
                                                            BorderSide.none),
                                                    hintText: 'New Route',
                                                  ),
                                                ),
                                                sizedBoxHT10,
                                                Row(
                                                  children: [
                                                    Expanded(
                                                      child:
                                                          SecondaryButton_Widget(
                                                              text: 'Cancel',
                                                              onPressed: () {
                                                                back(context);
                                                              }),
                                                    ),
                                                    sizedBoxWT12,
                                                    Expanded(
                                                      child: PrimaryButton_Widget(
                                                        text: "Save",
                                                        onPressed: () {
                                                          provider.addRoute();
                                                          ScaffoldMessenger.of(
                                                                  context)
                                                              .showSnackBar(
                                                            SnackBar(
                                                              content: Text(
                                                                  'Route added successfully!'),
                                                              duration: Duration(
                                                                  seconds: 2),
                                                              behavior:
                                                                  SnackBarBehavior
                                                                      .floating,
                                                              backgroundColor:
                                                                  Colors.green,
                                                            ),
                                                          );
        
                                                          provider
                                                              .addNewRouteController
                                                              .clear();
                                                          back(context);
                                                        },
                                                      ),
                                                    )
                                                  ],
                                                )
                                              ],
                                            ),
                                          );
                                        },
                                      )
                                    : null;
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                    vertical: 5, horizontal: 10),
                                decoration: BoxDecoration(
                                    color: blueF3FF,
                                    borderRadius: BorderRadius.circular(30)),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.add_circle,
                                      color: blue3F9D,
                                    ),
                                    sizedBoxWT10,
                                    Text_Widget(
                                      text: 'Add Route',
                                      fontSize: 16,
                                      fontweight: wt500,
                                      color: blue3F9D,
                                    )
                                  ],
                                ),
                              ),
                            ),
                            sizedBoxWT15
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(
              height: 32,
            ),
            Text_Widget(
              text: 'Add Buildings Based on Service day',
              fontSize: 16,
              fontweight: wt400,
            ),
            SizedBox(
              height: 16,
            ),
            Row(
              children: [
                Expanded(
                  child: Column(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 20.0),
                            child: Text(
                              'Monday',
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: wt600,
                                  color: black0000),
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(
                              color: whiteF5F5,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: CustomAutocomplete(
                                hintTextSize: 14,
                                hintTextWeight: wt400,
                                hintTextColor: grey9B9B,
                                height: 50,
                                backgroundColor: whiteF5F5,
                                borderRadius: 14,
                                borderColor: whiteF5F5,
                                title: '',
                                showTitle: false,
                                hintText: 'Select Building',
                                options: Employees,
                                onSelected: (String selection) {}),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 28,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 20.0),
                            child: Text(
                              'Thursday',
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: wt600,
                                  color: black0000),
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(
                              color: whiteF5F5,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: CustomAutocomplete(
                                hintTextSize: 14,
                                hintTextWeight: wt400,
                                hintTextColor: grey9B9B,
                                height: 50,
                                backgroundColor: whiteF5F5,
                                borderRadius: 14,
                                borderColor: whiteF5F5,
                                title: '',
                                showTitle: false,
                                hintText: 'Select Building',
                                options: Employees,
                                onSelected: (String selection) {}),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 28,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 20.0),
                            child: Text(
                              'Sales Executive 1',
                              style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: wt400,
                                  color: grey9B9B),
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(
                              color: whiteF5F5,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: CustomAutocomplete(
                                hintTextSize: 14,
                                borderRadius: 14,
                                borderColor: whiteF5F5,
                                hintTextWeight: wt400,
                                hintTextColor: Colors.black,
                                height: 50,
                                backgroundColor: whiteF5F5,
                                title: '',
                                showTitle: false,
                                hintText: 'Select Sales Executive',
                                options: Employees,
                                onSelected: (String selection) {}),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 16,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 20.0),
                            child: Text(
                              'Sales Executive 4',
                              style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: wt400,
                                  color: grey9B9B),
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(
                              color: whiteF5F5,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: CustomAutocomplete(
                                hintTextSize: 14,
                                hintTextWeight: wt400,
                                hintTextColor: Colors.black,
                                height: 50,
                                borderRadius: 14,
                                borderColor: whiteF5F5,
                                backgroundColor: whiteF5F5,
                                title: '',
                                showTitle: false,
                                hintText: 'Select Sales Executive',
                                options: Employees,
                                onSelected: (String selection) {}),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 16,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 20.0),
                            child: Text(
                              'Salesman 1',
                              style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: wt400,
                                  color: grey9B9B),
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(
                              color: whiteF5F5,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: CustomAutocomplete(
                                hintTextSize: 14,
                                hintTextWeight: wt400,
                                hintTextColor: black0000,
                                height: 50,
                                borderRadius: 14,
                                borderColor: whiteF5F5,
                                backgroundColor: whiteF5F5,
                                title: '',
                                showTitle: false,
                                hintText: 'Select Salesman',
                                options: Employees,
                                onSelected: (String selection) {}),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                sizedBoxWT15,
                Expanded(
                  child: Column(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 20.0),
                            child: Text(
                              'Tuesday',
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: wt600,
                                  color: black0000),
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(
                              color: whiteF5F5,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: CustomAutocomplete(
                                hintTextSize: 14,
                                hintTextWeight: wt400,
                                hintTextColor: grey9B9B,
                                height: 50,
                                backgroundColor: whiteF5F5,
                                borderRadius: 14,
                                borderColor: whiteF5F5,
                                title: '',
                                showTitle: false,
                                hintText: 'Select Building',
                                options: Employees,
                                onSelected: (String selection) {}),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 28,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 20.0),
                            child: Text(
                              'Saturday',
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: wt600,
                                  color: black0000),
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(
                              color: whiteF5F5,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: CustomAutocomplete(
                                hintTextSize: 14,
                                hintTextWeight: wt400,
                                hintTextColor: grey9B9B,
                                height: 50,
                                borderRadius: 14,
                                borderColor: whiteF5F5,
                                backgroundColor: whiteF5F5,
                                title: '',
                                showTitle: false,
                                hintText: 'Select Building',
                                options: Employees,
                                onSelected: (String selection) {}),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 28,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 20.0),
                            child: Text(
                              'Sales Executive 2',
                              style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: wt400,
                                  color: grey9B9B),
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(
                              color: whiteF5F5,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: CustomAutocomplete(
                                hintTextSize: 14,
                                hintTextWeight: wt400,
                                hintTextColor: Colors.black,
                                height: 50,
                                backgroundColor: whiteF5F5,
                                borderRadius: 14,
                                borderColor: whiteF5F5,
                                title: '',
                                showTitle: false,
                                hintText: 'Select Sales Executive',
                                options: Employees,
                                onSelected: (String selection) {}),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 16,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 20.0),
                            child: Text(
                              'Sales Executive 5',
                              style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: wt400,
                                  color: grey9B9B),
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(
                              color: whiteF5F5,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: CustomAutocomplete(
                                hintTextSize: 14,
                                hintTextWeight: wt400,
                                hintTextColor: Colors.black,
                                height: 50,
                                borderRadius: 14,
                                borderColor: whiteF5F5,
                                backgroundColor: whiteF5F5,
                                title: '',
                                showTitle: false,
                                hintText: 'Select Sales Executive',
                                options: Employees,
                                onSelected: (String selection) {}),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 16,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 20.0),
                            child: Text(
                              'Salesman 2',
                              style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: wt400,
                                  color: grey9B9B),
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(
                              color: whiteF5F5,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: CustomAutocomplete(
                                hintTextSize: 14,
                                hintTextWeight: wt400,
                                hintTextColor: Colors.black,
                                height: 50,
                                borderRadius: 14,
                                borderColor: whiteF5F5,
                                backgroundColor: whiteF5F5,
                                title: '',
                                showTitle: false,
                                hintText: 'Select Salesman',
                                options: Employees,
                                onSelected: (String selection) {}),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                sizedBoxWT15,
                Expanded(
                  child: Column(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 20.0),
                            child: Text(
                              'Wednesday',
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: wt600,
                                  color: black0000),
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(
                              color: whiteF5F5,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: CustomAutocomplete(
                                hintTextSize: 14,
                                hintTextWeight: wt400,
                                hintTextColor: grey9B9B,
                                height: 50,
                                backgroundColor: whiteF5F5,
                                title: '',
                                borderRadius: 14,
                                borderColor: whiteF5F5,
                                showTitle: false,
                                hintText: 'Select Building',
                                options: Employees,
                                onSelected: (String selection) {}),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 28,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 20.0),
                            child: Text(
                              'Sunday',
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: wt600,
                                  color: black0000),
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(
                              color: whiteF5F5,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: CustomAutocomplete(
                                hintTextSize: 14,
                                hintTextWeight: wt400,
                                hintTextColor: grey9B9B,
                                height: 50,
                                borderRadius: 14,
                                borderColor: whiteF5F5,
                                backgroundColor: whiteF5F5,
                                title: '',
                                showTitle: false,
                                hintText: 'Select Building',
                                options: Employees,
                                onSelected: (String selection) {}),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 28,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 20.0),
                            child: Text(
                              'Sales Executive 3',
                              style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: wt400,
                                  color: grey9B9B),
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(
                              color: whiteF5F5,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: CustomAutocomplete(
                                hintTextSize: 14,
                                hintTextWeight: wt400,
                                hintTextColor: Colors.black,
                                height: 50,
                                backgroundColor: whiteF5F5,
                                title: '',
                                borderRadius: 14,
                                borderColor: whiteF5F5,
                                showTitle: false,
                                hintText: 'Select Sales Executive',
                                options: Employees,
                                onSelected: (String selection) {}),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 16,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 20.0),
                            child: Text(
                              'Sales Executive 6',
                              style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: wt400,
                                  color: grey9B9B),
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(
                              color: whiteF5F5,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: CustomAutocomplete(
                                hintTextSize: 14,
                                hintTextWeight: wt400,
                                hintTextColor: Colors.black,
                                height: 50,
                                backgroundColor: whiteF5F5,
                                borderRadius: 14,
                                borderColor: whiteF5F5,
                                title: '',
                                showTitle: false,
                                hintText: 'Select Sales Executive',
                                options: Employees,
                                onSelected: (String selection) {}),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 16,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 20.0),
                            child: Text(
                              'Driver',
                              style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: wt400,
                                  color: grey9B9B),
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(
                              color: whiteF5F5,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: CustomAutocomplete(
                                hintTextSize: 14,
                                hintTextWeight: wt400,
                                hintTextColor: Colors.black,
                                height: 50,
                                backgroundColor: whiteF5F5,
                                title: '',
                                borderRadius: 14,
                                borderColor: whiteF5F5,
                                showTitle: false,
                                hintText: 'Select Driver',
                                options: Employees,
                                onSelected: (String selection) {}),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            sizedBoxHT20,
            Row(
              children: [
                Expanded(
                    child:
                        SecondaryButton_Widget(text: 'Clear', onPressed: () {})),
                sizedBoxWT15,
                Expanded(
                    child: PrimaryButton_Widget(text: 'Add', onPressed: () {}))
              ],
            )
          ],
        ),
      ),
    ));
  }
}
