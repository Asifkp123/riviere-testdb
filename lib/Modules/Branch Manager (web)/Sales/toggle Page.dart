import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/branchControllers.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Sales/sales%20normalView.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Sales/staticView.dart';
import 'package:riviere/Providers/MainProvider.dart';
import '../../../Constants/SizedBox.dart';
import '../../../Constants/myColors.dart';
import '../../../Constants/my_functions.dart';
import '../../../Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import '../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import '../../Admin(web)/controllers/admin_controllers.dart';
import '../../SalesManager/Widgets/CustomTabBar_ForRoute.dart';
import '../Widgets/Route DropDown.dart';


class TogglePage extends StatefulWidget {
  const TogglePage({super.key});

  @override
  State<TogglePage> createState() => _TogglePageState();
}

class _TogglePageState extends State<TogglePage> {
  String selectedCategory = 'Normal View';
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(body:
    SingleChildScrollView(
      child: Column(
        children: [
          Padding(
            padding:  EdgeInsets.symmetric(horizontal: 17,vertical: 12),
            child: Container(
              width: width,
              height: height,
              decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                      color: CupertinoColors.inactiveGray.withOpacity(0.34)
                  ),
              ),
              child: Padding(
                padding:  EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          width: width / 2.31,
                          child: CustomToggleSwitchForRoute(
                            selectedContainerColor: Colors.blueAccent,
                            categories: const ['Normal View', 'Static View'],
                            selectedCategory: selectedCategory,
                            onCategorySelected: (category) {
                              setState(() {
                                selectedCategory = category;
                              });
                            },
                            onToggleIndexChanged: (index) {
                              // Optional: Handle toggle index logic here
                            },
                          ),
                        ),
                        const SizedBox(height: 16),
                        Expanded(
                          child: selectedCategory == 'Normal View'
                              ? NormalView() // Default page
                              : Staticview(), // Static page
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    )
    );
  }
}
