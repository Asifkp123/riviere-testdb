import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/branchControllers.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/dashboardScreenControllerForBM.dart';
import '../../../../../Constants/SizedBox.dart';
import 'Widgets/normalList Widgets.dart';

Widget normalViewList(BuildContext context, BranchController branchValue) {
  final provider = Provider.of<DashboardScreenControllerForBM>(context);
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  return MasonryGridView(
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
            margin: EdgeInsets.symmetric(vertical: 5, horizontal: 2),
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.10),
                  spreadRadius: 1,
                  blurRadius: 2,
                  offset: Offset(0, 0),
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
        );
      }));
}
