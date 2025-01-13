import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/dashboardScreenControllerForGM.dart';

import '../../../../../Constants/SizedBox.dart';

import '../../../Controllers/salesControllerGM.dart';
import 'Widgets/normalList Widgets.dart';

Widget normalViewListGM(BuildContext context, SalesControllerGM salesValue) {
  final provider = Provider.of<DashboardScreenControllerForGM>(context);
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  return Padding(
    padding: EdgeInsets.all(20),
    child: MasonryGridView(
        shrinkWrap: true,
        gridDelegate: SliverSimpleGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 1,
        ),
        // mainAxisSpacing: 10,
        crossAxisSpacing: 56,
        children: List.generate(8, (index) {
          return InkWell(
            onTap: () {
              provider.showRouteDetailScreenForSales();
            },
            child: Container(
              margin: EdgeInsets.all(6),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 23),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.02),
                      spreadRadius: 0.5,
                      blurRadius: 4,
                      offset: Offset(2, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    buildRouteHeader(),
                    sizedBoxHT5,
                    buildDaysHeader(),
                    sizedBoxHT5,
                    buildDataRow(),
                  ],
                ),
              ),
            ),
          );
        })),
  );
}
