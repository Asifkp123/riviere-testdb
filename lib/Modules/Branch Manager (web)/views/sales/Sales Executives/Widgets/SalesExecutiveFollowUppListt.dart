

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Provider/branchManager_sales_provider.dart';
import 'package:provider/provider.dart';
import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../../../../Sales Executive/views/homeScreen/widgets/followUpHomeContainer.dart';
import 'FollowUpWebWidget.dart';

class SalesExecutiveFollowUppListt_BM extends StatelessWidget {
  const SalesExecutiveFollowUppListt_BM({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return  Consumer<SalesExecutiveProvider>(
      builder: (context,salesPro,child) {
        return GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 20,
              mainAxisSpacing: 16,
              mainAxisExtent:300
          ),

          shrinkWrap: true,
          itemCount: salesPro.filterEnquiriesList.length,
          itemBuilder: (context, index) {
            var items = salesPro.filterEnquiriesList[index];
            return  FollowUpWebWidget(data: items,onPressed: (){},);
          },
        );
      }
    );
  }
}
