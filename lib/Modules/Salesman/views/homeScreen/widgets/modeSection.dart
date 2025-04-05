import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';

class Modesection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final modeModel = Provider.of<SalesmenHomescreenProvider>(context);

    return Row(
      children: [
        Consumer<SalesManProvider>(
          builder: (context55,salesManPro,child) {
            return salesManPro.isExpanding? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(color: blue0DED,)):
              InkWell(
              onTap: () {
                if(salesManPro.salesBuildingsData!.buildings.isNotEmpty){
                  modeModel.toggleMode(); // Toggle the mode when tapped
                  if(modeModel.selectedMode == "Expand"){
                    salesManPro.collapseAllBuildings();
                  }else{
                    salesManPro.expandAllBuildings();
                  }
                }

              },
              child: Container(
                  decoration: BoxDecoration(
                      border: Border.all(color: blue3F9D, width: 0.5),
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(13)),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
                  child: Row(
                    children: [
                      modeModel.selectedMode == "Expand"
                          ? Image.asset('assets/icons/compactModeIcon.png',
                              scale: 2.5, color: blue3F9D)
                          : Image.asset('assets/icons/ExpandModeIcon.png',
                              scale: 2.5, color: blue3F9D),
                      const SizedBox(
                        width: 10,
                      ),
                      Text(
                        modeModel.selectedMode == "Expand"
                            ? "Customers"
                            : "Buildings",
                        style: TextStyle(
                            color: blue3F9D, fontSize: 13, fontWeight: wt400),
                      )
                    ],
                  )),
            );
          }
        )
      ],
    );
  }
}
