import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Store%20Operator/views/routeHomeScreen/view/routeScreen/routeScreen.dart';
import 'package:riviere/Providers/storeManagerProvider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class routeHomeScreen_storeOperator extends StatelessWidget {
  const routeHomeScreen_storeOperator({super.key});

  @override
  Widget build(BuildContext context) {
    final storeManagerProvider = Provider.of<StoreManagerProvider>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    List<String> generateRoutes() {
      return List.generate(
        55,
        (index) => 'Route-${101 + index}',
      );
    }

    return Scaffold(
      backgroundColor: whiteF7F7,
      // appBar: DriverAppBarWidget(
      //   title: 'Store Operator',
      //   subtitle: 'Abu Dhabi',
      //   height: height / 13,
      // ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(
                height: 10,
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  image: const DecorationImage(
                      image: AssetImage(
                        'assets/images/routesBG.png',
                      ),
                      fit: BoxFit.cover),
                  color: Colors.white,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text_Widget(
                          text: "Total Routes",
                          fontSize: font14,
                          fontweight: FontWeight.w500,
                        ),
                        sizedBoxHT10,
                        Text_Widget(
                          text: "Closed",
                          fontSize: font14,
                          color: greenB315,
                          fontweight: FontWeight.w500,
                        ),
                        sizedBoxHT10,
                        Text_Widget(
                          text: "Pending For Approval",
                          fontSize: font14,
                          color: orange9500,
                          fontweight: FontWeight.w500,
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text_Widget(
                          text: "62",
                          fontSize: font14,
                          fontweight: FontWeight.w500,
                        ),
                        sizedBoxHT10,
                        Text_Widget(
                          text: "40",
                          fontSize: font14,
                          color: greenB315,
                          fontweight: FontWeight.w500,
                        ),
                        sizedBoxHT10,
                        Text_Widget(
                          text: "22",
                          fontSize: font14,
                          color: orange9500,
                          fontweight: FontWeight.w500,
                        ),
                      ],
                    )
                  ],
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              Text_Widget(
                text: "Route",
                fontSize: font12,
                color: grey5454,
              ),
              const SizedBox(
                height: 5,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 0),
                child: Container(
                  decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(14)),
                  child: Autocomplete<String>(
                    optionsBuilder: (TextEditingValue textEditingValue) {
                      return generateRoutes()
                          .where((String route) => route
                              .toLowerCase()
                              .contains(textEditingValue.text.toLowerCase()))
                          .toList();
                    },
                    displayStringForOption: (String option) => option,
                    fieldViewBuilder: (BuildContext context,
                        TextEditingController fieldTextEditingController,
                        FocusNode fieldFocusNode,
                        VoidCallback onFieldSubmitted) {
                      return TextField(
                        textAlign: TextAlign.left,
                        focusNode: fieldFocusNode,
                        controller: fieldTextEditingController,
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 12),
                          border: const OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(8)),
                            borderSide: BorderSide.none,
                            // (
                            //   width: 0.5,
                            //   color: Color(0xFF545454)), // grey5454
                          ),
                          // focusedBorder: const OutlineInputBorder(
                          //   borderRadius: BorderRadius.all(Radius.circular(8)),
                          //   borderSide: BorderSide(
                          //       width: 0.5,
                          //       color: Color(0xFF545454)), // grey5454
                          // ),
                          // enabledBorder: const OutlineInputBorder(
                          //   borderRadius: BorderRadius.all(Radius.circular(8)),
                          //   borderSide: BorderSide(
                          //       width: 0.5,
                          //       color: Color(0xFF545454)), // grey5454
                          // ),
                          hintText: "Select Routes",
                          hintStyle: TextStyle(
                            color: grey5454,
                            fontSize: 14,
                            fontFamily: 'Poppins',
                            fontWeight: wt500,
                            height: 0,
                          ),
                          suffixIcon: GestureDetector(
                            onTap: () {
                              fieldFocusNode.requestFocus();
                            },
                            child: const Icon(Icons.keyboard_arrow_down,
                                color: grey5454),
                          ),
                        ),
                        style: TextStyle(fontWeight: wt400, fontSize: 14),
                      );
                    },
                    onSelected: (String selection) {
                      print("Selected route: $selection");
                    },
                    optionsViewBuilder: (BuildContext context,
                        AutocompleteOnSelected<String> onSelected,
                        Iterable<String> options) {
                      return Align(
                        alignment: Alignment.topLeft,
                        child: Material(
                          child: Container(
                            width: width - 30,
                            height: 200,
                            color: Colors.white,
                            child: ListView.builder(
                              padding: const EdgeInsets.all(10.0),
                              itemCount: options.length,
                              itemBuilder: (BuildContext context, int index) {
                                final String option = options.elementAt(index);

                                return GestureDetector(
                                  onTap: () {
                                    onSelected(option);
                                  },
                                  child: Container(
                                    color: Colors.white,
                                    height: 50,
                                    width: width - 30,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(option,
                                            style: TextStyle(
                                                fontWeight: wt500,
                                                color: grey5454)),
                                        const SizedBox(height: 10),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
              sizedBoxHT10,
              ListView.builder(
                shrinkWrap: true,
                itemCount: 14,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  final routeName = 'Route -${105 + index}';
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: InkWell(
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => RouteScreen_StoreOperator(
                                routeName: routeName,
                              ),
                            ));
                      },
                      child: Container(
                        height: 48,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                        ),
                        decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(12)),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 14,
                              backgroundColor: const Color(0x26008ED0),
                              child: Image.asset(
                                "assets/icons/route-03New.png",
                                scale: 4,
                                color: black0000,
                              ),
                            ),
                            SizedBox(width: 8),
                            Text_Widget(
                              text: routeName,
                              fontSize: font14,
                              fontweight: FontWeight.w500,
                            ),
                            Spacer(),
                            Text_Widget(
                              text: index % 2 == 0 ? "Closed" : "",
                              fontSize: font14,
                              fontweight: FontWeight.w600,
                              color: greenB315,
                            ),
                            Text_Widget(
                              text:
                                  index % 2 != 0 ? "Pending For Approval" : "",
                              fontSize: font14,
                              fontweight: FontWeight.w600,
                              color: orange9500,
                            )
                          ],
                        ),
                      ),
                    ),
                  );
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
