import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';

class Modesection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // final modeModel = Provider.of<SalesmenHomescreenProvider>(context);

    return Row(
      children: [
        Consumer2<SalesManProvider,SalesmenHomescreenProvider>(
          builder: (context55,salesManPro,salesHomePro,child) {
            return salesManPro.isExpanding? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(color: blue0DED,)):
              InkWell(
              onTap: () {
                if(salesManPro.salesBuildingsData!.buildings.isNotEmpty){
                  print(salesHomePro.selectedMode.toString()+"khkjkjkjkjmk");

                  if(salesHomePro.selectedMode == "Expand"){
                    salesManPro.collapseAllBuildings();
                    salesHomePro.toggleModeBuildingList();
                  }else{
                    salesManPro.expandAllBuildings();
                    salesHomePro.toggleMode();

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
                      salesHomePro.selectedMode == "Expand"
                          ? Image.asset('assets/icons/compactModeIcon.png',
                              scale: 2.5, color: blue3F9D)
                          : Image.asset('assets/icons/ExpandModeIcon.png',
                              scale: 2.5, color: blue3F9D),
                      const SizedBox(
                        width: 10,
                      ),
                      Text(
                        salesHomePro.selectedMode == "Expand"
                            ? "Buildings"
                            : "Customers",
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
