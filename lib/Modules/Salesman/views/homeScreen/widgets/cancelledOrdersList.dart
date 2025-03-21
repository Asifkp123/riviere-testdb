import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/views/customerDetailsScreen/customerDetailsScreen_ForSalesman.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/cancelledOrderDetailCard.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/sale%20Cancel%20Page.dart';
import 'package:riviere/Modules/Salesman/widgets/completedSalesDetails.dart';
import 'package:riviere/Widgets/customerCardWidget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class CancelledOrdersList extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  CancelledOrdersList({super.key,required this.addedById,required this.addedByName,required this.addedByPhone});
  List<String> customerType = ["Residence Customer", "Corporate Customer"];
  List<String> customerType2 = ["Shop", "WatchMan"];
  @override
  Widget build(BuildContext context) {
    return ListView.separated(
        physics: NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemBuilder: (context, index) => InkWell(
            onTap: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CancelSalesDetailsScreenForPhoneOrder(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,)
                  ));
            },
            child: CancelledOrderDetailCard()),
        separatorBuilder: (context, index) => sizedBoxHT10,
        itemCount: 3);
  }
}
