import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Store%20Manager/views/currentStatus/views/view/widgets/editMcqFormfield_widget.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/dashboardScreenControllerForStoreManager.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';

import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';

class EditMoqScreen_storeManager extends StatelessWidget {
  const EditMoqScreen_storeManager({super.key});
  @override
  Widget build(BuildContext context) {
    final provider =
        Provider.of<DashboardScreenProviderForStoreManager>(context);

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    final List<Map<String, dynamic>> petBottlesData = [
      {
        "image": 'assets/petBottles/petBottle.png',
        "text": '330 ml',
        "count": '80'
      },
      {
        "image": 'assets/petBottles/petBottle.png',
        "text": '500 ml',
        "count": '60'
      },
      {
        "image": 'assets/petBottles/petBottle.png',
        "text": '1.5 Ltr',
        "count": '40'
      },
    ];
    final List<Map<String, dynamic>> accessoriesData = [
      {
        "image": 'assets/hot&Cool Dispenser.png',
        "text": 'Hot & Cool Dispenser',
        "count": '350'
      },
      {"image": 'assets/bottleRak.png', "text": 'Bottle Rak', "count": '20'},
      {
        "image": 'assets/icons/miniwaterdispenser.png',
        "text": 'Mini Water Dispenser',
        "count": '30'
      },
      {"image": 'assets/manual pump.png', "text": 'Manual Pump', "count": '15'},
      {
        "image": 'assets/Tissue.png',
        "text": 'Tissue 1*5 150 double ply',
        "count": '9'
      },
    ];

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
          title: 'Edit MOQ',
          onBackPressed: () {
            provider.backToMinimumOrderScreen();
          },
          height: height / 12.7),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                  padding:
                      const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                  margin: const EdgeInsets.symmetric(vertical: 5),
                  width: width / 1.1,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: whiteFFFF,
                  ),
                  child: Row(
                    children: [
                      Container(
                        height: height / 19,
                        width: 50,
                        margin: const EdgeInsets.only(right: 10),
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: const [
                            BoxShadow(
                              color: grey0D0D,
                              blurRadius: 1,
                              spreadRadius: 1,
                            ),
                          ],
                          color: whiteFFFF,
                        ),
                        child: const Image(
                          image: AssetImage('assets/bottle_Img.png'),
                          fit: BoxFit.contain,
                        ),
                      ),
                      Text_Widget(
                        text: 'Five Gallon Bottle',
                        fontSize: font14,
                      ),
                      const Spacer(),
                      const EditMcqFormfield_Widget(),
                    ],
                  )),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Text_Widget(
                  text: 'Pet Bottles',
                  fontSize: font14,
                  fontweight: wt600,
                ),
              ),
              ListView.builder(
                  itemCount: petBottlesData.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (BuildContext context, int index) {
                    final petBottleItems = petBottlesData[index];
                    return Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 10, horizontal: 10),
                        margin: const EdgeInsets.symmetric(vertical: 5),
                        width: width / 1.1,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: whiteFFFF,
                        ),
                        child: Row(
                          children: [
                            Container(
                              height: height / 19,
                              width: 50,
                              margin: const EdgeInsets.only(right: 10),
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                boxShadow: const [
                                  BoxShadow(
                                    color: grey0D0D,
                                    blurRadius: 1,
                                    spreadRadius: 1,
                                  ),
                                ],
                                color: whiteFFFF,
                              ),
                              child: Image.asset(petBottleItems['image']),
                            ),
                            Text_Widget(
                              text: petBottleItems['text'],
                              fontSize: font14,
                            ),
                            const Spacer(),
                            EditMcqFormfield_Widget(),
                          ],
                        ));
                  }),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Text_Widget(
                  text: 'Accessories',
                  fontSize: font14,
                  fontweight: wt600,
                ),
              ),
              ListView.builder(
                  itemCount: accessoriesData.length,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (BuildContext context, int index) {
                    final accessoriesItems = accessoriesData[index];
                    return Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 10, horizontal: 10),
                        margin: const EdgeInsets.symmetric(vertical: 5),
                        width: width / 1.1,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: whiteFFFF,
                        ),
                        child: Row(
                          children: [
                            Container(
                              height: height / 19,
                              width: 50,
                              margin: const EdgeInsets.only(right: 10),
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                boxShadow: const [
                                  BoxShadow(
                                    color: grey0D0D,
                                    blurRadius: 1,
                                    spreadRadius: 1,
                                  ),
                                ],
                                color: whiteFFFF,
                              ),
                              child: Image(
                                image: AssetImage(accessoriesItems['image']),
                                fit: BoxFit.contain,
                              ),
                            ),
                            Expanded(
                              child: Text_Widget(
                                text: accessoriesItems['text'],
                                fontSize: font14,
                              ),
                            ),
                            const Spacer(),
                            const EditMcqFormfield_Widget(),
                          ],
                        ));
                  }),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SecondaryButton_Widget(text: 'Cancel', onPressed: () {provider.backToMinimumOrderScreen();}),
            PrimaryButton_Widget(
                text: 'Save',
                onPressed: () {
                  provider.backToMinimumOrderScreen();
                }),
          ],
        ),
      ),
    );
  }
}
