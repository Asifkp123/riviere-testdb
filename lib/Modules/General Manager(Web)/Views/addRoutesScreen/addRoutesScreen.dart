import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/generalcontroller.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Store/routestore_gen.dart';
import 'package:riviere/Modules/SalesManager/Widgets/custom_autocomplete_search.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/searchBar_Widget.dart';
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
    final value = Provider.of<GeneralController>(context);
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
              padding: EdgeInsets.symmetric(vertical: 5),
              height: 60,
              child: ListView(
                scrollDirection: Axis.horizontal,
                shrinkWrap: true,
                children: [
                  RegionFilter(
                    label: "All",
                    isSelected: value.selectedFiltersts == "ALL",
                    onTap: () => value.updateFilterStatus("ALL"),
                  ),
                  sizedBoxWT10,
                  RegionFilter(
                    label: "Dubai",
                    isSelected: value.selectedFiltersts == "Dubai",
                    onTap: () => value.updateFilterStatus("Dubai"),
                  ),
                  sizedBoxWT10,
                  RegionFilter(
                    label: "Abu Dhabi",
                    isSelected: value.selectedFiltersts == "Abu Dhabi",
                    onTap: () => value.updateFilterStatus("Abu Dhabi"),
                  ),
                  sizedBoxWT10,
                  RegionFilter(
                    label: "Al Ain",
                    isSelected: value.selectedFiltersts == "Al Ain",
                    onTap: () => value.updateFilterStatus("Al Ain"),
                  ),
                  sizedBoxWT10,
                  RegionFilter(
                    label: "Sharjah",
                    isSelected: value.selectedFiltersts == "Sharjah",
                    onTap: () => value.updateFilterStatus("Sharjah"),
                  ),
                  sizedBoxWT10,
                  RegionFilter(
                    label: "Ajman",
                    isSelected: value.selectedFiltersts == "Ajman",
                    onTap: () => value.updateFilterStatus("Ajman"),
                  ),
                ],
              ),
            ),
            sizedBoxHT25,
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 48,
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: SearchBar_Widget(
                      borderColor: whiteEBEB,
                      borderRadius: 12,
                      iconColor: grey8787,
                      textColor: grey8787,
                      label: 'Search Building',
                    ),
                  ),
                ),
                Expanded(child: SizedBox()),
              ],
            ),
            sizedBoxHT10,
            SingleChildScrollView(
              child: Column(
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
                              hintText: 'Regions',
                              options: Employees,
                              onSelected: (String selection) {}),
                        ),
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
                                    hintText: 'Rout-1',
                                    options: Employees,
                                    onSelected: (String selection) {}),
                              ),
                              Container(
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
                              sizedBoxWT15
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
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
                    child: SecondaryButton_Widget(
                        text: 'Clear', onPressed: () {})),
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
