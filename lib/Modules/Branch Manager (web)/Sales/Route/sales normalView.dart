import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/branchControllers.dart';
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

class NormalView extends StatelessWidget {
  const NormalView({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<AdminController>(
        builder: (context1,value,child) {
          String selectedCategory =
              value.selectedRouteCategoryForMissingOrExcessAdjust;
          double dateContainerWidth = selectedCategory == 'Excess'
              ? width / 4
              : width / 10.14;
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
                      )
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
                                  child: CustomToggleSwitchForRoute(
                                    selectedContainerColor: blue8ED0,
                                    categories: const ['Normal View', 'Static View'],
                                    selectedCategory: selectedCategory,
                                    onCategorySelected: (category) {
                                      value.setRouteCategoryForMissingOrExcessAdjust(category);
                                    },
                                    onToggleIndexChanged: (index) {
                                      value.setPageIndex;
                                    },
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
                          Padding(
                            padding: EdgeInsets.all(20),
                            child: SizedBox(
                              height: height,
                              child: MasonryGridView(
                                  gridDelegate: SliverSimpleGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                  ),
                                  // mainAxisSpacing: 10,
                                  crossAxisSpacing: 56,
                                  children: List.generate(8, (index){
                                    return Container(
                                      height: 130,
                                      width: 200,
                                      // color: Colors.blue.withOpacity(0.45),
                                      child: Column(
                                        children: [
                                          _buildRouteHeader(),
                                          sizedBoxHT5,
                                          _buildDaysHeader(),
                                          sizedBoxHT5,
                                          _buildDataRow(),
                                        ],
                                      ),
                                    );
                                  }
                                  )
                              ),
                            ),
                          )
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
    );
  }
}

Widget _buildRouteHeader() {
  return Row(
    children: [
      Container(
        padding: const EdgeInsets.all(5),
        width: 35,
        height: 35,
        decoration: const BoxDecoration(
          color: Color(0x26008ED0),
          shape: BoxShape.circle,
        ),
        child: Image.asset(
          'assets/icons/route-03New.png',
          fit: BoxFit.contain,
          color: const Color(0xFF008ED0),
        ),
      ),

      const SizedBox(width: 10),
      const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Route 102',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Color(0xFF111111),
            ),
          ),

        ],
      ),
    ],
  );
}

Widget _buildDaysHeader() {
  return Padding(
    padding: const EdgeInsets.only(left: 3),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Padding(
          padding: const EdgeInsets.only(right: 9),
          child: Center(
            child:
            Image.asset(
              'assets/icons/calender.png',
              fit: BoxFit.cover,
              scale: 3.5,
            ),
          ),
        ),

        ...['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Sat']
            .map((day) => Padding(
              padding: const EdgeInsets.only(right: 1),
              child: Text(
                        day,
                        style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Color(0xFF545454),
                        ),
                      ),
            ))
      ],
    ),
  );
}


Widget _buildDataRow() {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Center(
        child: Image.asset(
          'assets/icons/user-group.png',
          fit: BoxFit.cover,
          scale: 3.6,
        ),
      ),
      _buildDataColumn('120'),
      _buildDataColumn('80'),
      _buildDataColumn('60'),
      _buildDataColumn('80'),
      _buildDataColumn('50'),
      _buildDataColumn('30'),
    ],
  );
}

Widget _buildDataColumn(String text) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: const EdgeInsets.only(right: 3),
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Color(0xFF008ED0),
          ),
        ),
      ),
    ],
  );
}
