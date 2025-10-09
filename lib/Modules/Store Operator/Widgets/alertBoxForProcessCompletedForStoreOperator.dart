import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Store%20Operator/views/navBar_StoreOperator/navBar_storeOperator.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../Constants/fontSize.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';

class AlertBox_ProcessCompletedForStoreOperator extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  AlertBox_ProcessCompletedForStoreOperator({
    required this.addedByPhone,
    required this.addedById,
    required this.addedByName,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return AlertDialog(
      backgroundColor: whiteFFFF,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text_Widget(
                text: 'Closing Completed',
                fontSize: font16,
                fontweight: wt500,
              ),
              Text_Widget(
                text:
                    'Daily Closing Process completed. Confirm to update in records.',
                fontSize: font12,
                fontweight: wt400,
              ),
            ],
          ),
          sizedBoxHT25,
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              // Cancel Button
              InkWell(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Container(
                  height: height / 23,
                  width: width / 5,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: greyF4F4,
                  ),
                  child: Center(
                    child: Text_Widget(
                      text: "Cancel",
                      fontSize: font14,
                      fontweight: wt600,
                      color: black1111,
                    ),
                  ),
                ),
              ),
              sizedBoxWT10,
              InkWell(
                onTap: () async{
                  SharedPreferences prefs = await SharedPreferences.getInstance();
                  String? staffRegion = prefs.getString('operatorRegion');
                  String? operatorRegionId = prefs.getString('operatorRegionId');

                  finish(context);
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (BuildContext context) {
                      Future.delayed(Duration(seconds: 1), () {
                        callNext(NavBar_storeOparator(addedByName: addedByName,addedById: addedById,addedByPhone: addedByPhone,regionId: operatorRegionId??'',regionName: staffRegion,), context);
                      });

                      return AlertDialog(
                        backgroundColor: Colors.green,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        content: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.check_circle,
                              color: Colors.white,
                              size: 38,
                            ),
                            sizedBoxHT8,
                            Text_Widget(
                              text: 'Process Completed',
                              fontSize: font16,
                              fontweight: wt600,
                              color: whiteFFFF,
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
                child: Container(
                  height: height / 23,
                  width: width / 5,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: blue3F9D,
                  ),
                  child: Center(
                    child: Text_Widget(
                      text: "Confirm",
                      fontSize: font14,
                      fontweight: wt600,
                      color: whiteFFFF,
                    ),
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
