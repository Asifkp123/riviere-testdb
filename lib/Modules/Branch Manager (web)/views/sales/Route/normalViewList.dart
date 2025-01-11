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
import '../../../../../Constants/SizedBox.dart';
import '../../../../Admin(web)/controllers/admin_controllers.dart';
import 'Widgets/normalList Widgets.dart';

Widget normalViewList(BuildContext context, BranchController branchValue) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  return Padding(
    padding: EdgeInsets.all(20),
    child: MasonryGridView(
      shrinkWrap: true,
        gridDelegate: SliverSimpleGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
        ),
        // mainAxisSpacing: 10,
        crossAxisSpacing: 56,
        children: List.generate(8, (index){
          return Container(
            margin: EdgeInsets.all(6),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 12,vertical: 23),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.10),
                    spreadRadius: 1,
                    blurRadius: 8,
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
          );
        }
        )
    ),
  );

}

