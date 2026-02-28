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
            return

              InkWell(
                onTap: () async {
                  if (salesManPro.salesBuildingsData!.buildings.isNotEmpty) {

                    showDialog(
                      context: context,
                      barrierDismissible: false,
                      builder: (dialogContext) => Center(
                        child: Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: const Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              CircularProgressIndicator(
                                color: blue3F9D,
                                strokeWidth: 3,
                              ),
                              SizedBox(height: 15),
                              Text(
                                "Loading...",
                                style: TextStyle(fontSize: 13, color: Colors.black),
                              )
                            ],
                          ),
                        ),
                      ),
                    );

                    await Future.delayed(const Duration(milliseconds: 100));

                    if (salesHomePro.selectedMode == "Expand") {
                      salesManPro.collapseAllBuildings();
                      salesHomePro.toggleModeBuildingList();
                    } else {
                      salesManPro.expandAllBuildings();
                      salesHomePro.toggleMode();
                    }

                    if (context.mounted) {
                      Navigator.pop(context);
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
