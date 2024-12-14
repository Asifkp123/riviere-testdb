import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Modules/Sales%20Executive/customerDetails_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/phoneOrderScreen/phoneOrder2_Screen.dart';
import 'package:riviere/Widgets/buttonWidgets/iconTextButton_Widget.dart';
import 'package:riviere/Widgets/filter_Widget.dart';
import 'package:riviere/Widgets/searchBar_Widget.dart';

import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/containerWidgets/homeContainer_Widget.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';

class AllCustomersScreen extends StatefulWidget {
  const AllCustomersScreen({super.key});

  @override
  State<AllCustomersScreen> createState() => _AllCustomersScreenState();
}

class _AllCustomersScreenState extends State<AllCustomersScreen> {
  String selectedCategory = "Customers";
  String selectedContainer = ""; // Initialize as empty
  TextEditingController searchController = TextEditingController();
  bool isSearching = false;

  void onContainerSelected(String container) {
    setState(() {
      selectedContainer = container;
    });
  }

  void onCategorySelected(String category) {
    setState(() {
      selectedCategory = category;
    });
  }

  void clearContainer() {
    setState(() {
      selectedContainer = "";
    });
  }
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 10),
          child: SearchBar_Widget(
            label: 'Search',
            controller: searchController,
            containerWidget: selectedContainer.isNotEmpty
                ? Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  decoration: BoxDecoration(
                    color: blueF3FF,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text_Widget(
                    text: selectedContainer,
                    fontSize: font14,
                    fontweight: wt400,
                    color: blue3F9D,
                  ),
                ),

                IconButton(
                  icon: Icon(Icons.close, color: blue3F9D),
                  onPressed: () {
                    clearContainer();
                    searchController.clear();
                  },
                  constraints: BoxConstraints(),
                  padding: EdgeInsets.zero,
                ),
              ],
            )
                : null,
            onChanged: (value) {

            },
            suffixIcon: searchController.text.isNotEmpty
                ? IconButton(
              icon: const Icon(Icons.close, color: blue3F9D),
              onPressed: () {
                searchController.clear();
              },
            )
                : null,
          ),
        ),

        // Only show these containers if no container is selected in the search bar
        if (selectedContainer.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 10),
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => onContainerSelected('Customer'),
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      decoration: BoxDecoration(
                        color: blueF3FF,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text_Widget(
                        text: 'Customer',
                        fontSize: font14,
                        fontweight: wt400,
                        color: blue3F9D,
                      ),
                    ),
                  ),
                ),
                sizedBoxWT10,
                Expanded(
                  child: GestureDetector(
                    onTap: () => onContainerSelected('Building'),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      decoration: BoxDecoration(
                        color: blueF3FF,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text_Widget(
                        text: 'Building',
                        fontSize: font14,
                        fontweight: wt400,
                        color: blue3F9D,
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
        sizedBoxHT10,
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
                    SizedBox(
                      width: 2,
                    ),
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
                    SizedBox(
                      width: 2,
                    ),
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
              sizedBoxWT5,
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
