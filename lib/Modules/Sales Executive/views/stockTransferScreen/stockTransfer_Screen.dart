import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Sales%20Executive/views/stockTransferScreen/stockTransferApproved_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/stockTransferScreen/stockTransferPending_Screen.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/searchBar_Widget.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../homeScreen/view/informationScreen/information_Screen.dart';

class StockTransferScreen extends StatelessWidget {
  const StockTransferScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(80),
        child: Column(
          children: [
            AppBar(
              backgroundColor: whiteFFFF,
              toolbarHeight: height / 22,
              elevation: 0,
              leading: const CircleAvatar(
                radius: 0.1,
                backgroundColor: whiteFFFF,
                child: CircleAvatar(
                  radius: 15,
                  backgroundColor: whiteFFFF,
                  backgroundImage: AssetImage('assets/person.png'),
                ),
              ),
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text_Widget(
                    text: 'Muhammed Naushad Para...',
                    fontSize: font14,
                    color: blue3F9D,
                    fontweight: wt600,
                  ),
                  Text_Widget(
                    text: '+971 2-8765432',
                    fontSize: font14,
                    color: grey5454,
                    fontweight: wt600,
                  ),
                ],
              ),
              actions: [
                IconButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const Information_Screen()),
                    );
                  },
                  icon: const Icon(
                    Icons.info_outline,
                    color: blue3F9D,
                    size: 24,
                  ),
                ),
              ],
            ),
            Container(
              height: height / 18,
              width: width,
              color: whiteFFFF,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Consumer<MainProvider>(builder: (context, value, child) {
                  return ListView.builder(
                      itemCount: 4,
                      shrinkWrap: true,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (BuildContext context, int index) {
                        return Container(
                          margin: const EdgeInsets.symmetric(horizontal: 6),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 5),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(23),
                            color: greyF4F5,
                          ),
                          child: Text_Widget(text: '108', fontSize: font14),
                        );
                      });
                }),
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: SearchBar_Widget(
                length: width / 1.1,
              ),
            ),
            Consumer<MainProvider>(builder: (context, value, child) {
              return Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 32, vertical: 8.0),
                child: Row(
                  children: [
                    Column(
                      children: [
                        InkWell(
                          child: Text_Widget(
                            text: 'Pending',
                            fontSize: value.currentItem == 'Pending'
                                ? font22
                                : font14,
                            fontweight: wt500,
                          ),
                          onTap: () {
                            value.updateString('Pending');
                          },
                        ),
                        if (value.currentItem == 'Pending')
                          Container(
                            margin: const EdgeInsets.only(top: 4),
                            height: 3,
                            width: 90,
                            color: blue8ED0,
                          ),
                      ],
                    ),
                    sizedBoxWT20,
                    Column(
                      children: [
                        InkWell(
                          child: Text_Widget(
                              text: 'Approved',
                              fontweight: wt500,
                              fontSize: value.currentItem == 'Approved'
                                  ? font22
                                  : font14),
                          onTap: () {
                            value.updateString('Approved');
                          },
                        ),
                        if (value.currentItem == 'Approved')
                          Container(
                            margin: const EdgeInsets.only(top: 4),
                            height: 3,
                            width: 110,
                            color: blue8ED0,
                          ),
                      ],
                    ),
                  ],
                ),
              );
            }),
            sizedBoxHT20,
            Consumer<MainProvider>(builder: (context, value, child) {
              return value.currentItem == 'Pending'
                  ? const StockTransferPending_Screen()
                  : const StockTransferApproved_Screen();
            }),
          ],
        ),
      ),
    );
  }
}
