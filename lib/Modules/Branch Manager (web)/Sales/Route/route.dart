import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/branchControllers.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Sales/Route/sales%20normalView.dart';
import 'package:riviere/Providers/MainProvider.dart';
import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import '../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Admin(web)/controllers/admin_controllers.dart';
import '../../../SalesManager/Widgets/CustomTabBar_ForRoute.dart';
import '../../Widgets/Route DropDown.dart';


class RoutePageSales extends StatefulWidget {
  const RoutePageSales({super.key});

  @override
  State<RoutePageSales> createState() => _RoutePageSalesState();
}

class _RoutePageSalesState extends State<RoutePageSales> {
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
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(
                            child: SizedBox(
                              width: width / 2.31,
                              child:  CustomToggleSwitchForRoute(
                                categories: ['Normal View', 'Static View'],
                                selectedCategory: selectedCategory,
                                onCategorySelected: (category) {
                                  setState(() {
                                    selectedCategory = category;
                                  });
                                }, onToggleIndexChanged: (int ) {  },
                              ),
                            ),
                          ),
                          Flexible(
                            child: Row(
                              children: [
                                Container(
                                  width: width / 3.3,
                                  height: height / 17,
                                  decoration: BoxDecoration(
                                    color: whiteFFFF,
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(color: Color(0xFF9B9B9B)),
                                  ),
                                  child: TextField(
                                    decoration: InputDecoration(
                                      prefixIcon: Icon(Icons.search, color: grey9B9B, size: 20),
                                      hintText: "Search Customer ",
                                      hintStyle: TextStyle(color: grey9B9B, fontSize: 16),
                                      filled: true,
                                      fillColor: Colors.transparent,
                                      contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                                      alignLabelWithHint: true,
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(30),
                                        borderSide: BorderSide.none,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      Text("Routes",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w400,
                          color: Colors.black,
                          fontSize: font15,
                        ),
                      ),
                      selectedCategory == 'Normal View'
                          ? const NormalView()
                          : const NormalView(),
                    ],
                  ),
                ),
              ),
            ),
          ),

        ],
      ),
    )
    );
  }
}
