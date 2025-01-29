import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Salesman/controllers/customerDetailScreenController.dart';

import '../../Constants/SizedBox.dart';
import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../Widgets/textWidget/texts_Widget.dart';

class SalesScreen extends StatelessWidget {
   SalesScreen({super.key});
  Future<void> _selectDate(BuildContext context) async {
    final dateProvider =
        Provider.of<Customerdetailscreencontroller>(context, listen: false);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: dateProvider.selectedfromDaterorSales,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != dateProvider.selectedfromDaterorSales) {
      dateProvider.fromDateforSales(picked); // Update the date via provider
    }
  }

  Future<void> _selectToDate(BuildContext context) async {
    final dateProvider =
        Provider.of<Customerdetailscreencontroller>(context, listen: false);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: dateProvider.selectedToDateforSales,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != dateProvider.selectedToDateforSales) {
      dateProvider.toDateforSales(picked); // Update the date via provider
    }
  }
  final List<String> bottleImage=[
    "assets/hot_and_cool_dispenser.png",
    "assets/bottleRak.png",
    "assets/miniwaterdispenser.png",
    "assets/RiviereTissue.png",
    "assets/manual pump.png",
    "assets/Bottle.png",
  ];
  final List<String> bottleName=[
    "1 Hot & Cool Dispenser",
    "2 Bottle Rak",
    "10 Mini Water Dispenser",
    "5 Tissue 1x5 150 double ply",
    "3 Manual Pump",
    "6 Five Gallon Bottle"
  ];
  @override
  Widget build(BuildContext context) {
    final homeProvider = Provider.of<Customerdetailscreencontroller>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Sales',
        onBackPressed: () {
          Navigator.pop(context);
        },
        height: height / 12.7,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: () => _selectDate(context),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 10, horizontal: 15),
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            homeProvider.selectedfromDaterorSales != null
                                ? Text(DateFormat('dd/MM/yyyy').format(
                                homeProvider.selectedfromDaterorSales!))
                                : Text("From Date"),
                            const SizedBox(width: 8),
        
                            const Icon(
                              Icons.calendar_month,
                              color: grey5454,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  sizedBoxWT10,
                  Expanded(
                    child: InkWell(
                      onTap: () => _selectToDate(context),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 10, horizontal: 15),
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
        
                            homeProvider.selectedToDateforSales != null
                                ? Text(DateFormat('dd/MM/yyyy')
                                .format(homeProvider.selectedToDateforSales!))
                                : Text("To Date"),
                            const SizedBox(width: 8),
                            const Icon(
                              Icons.calendar_month,
                              color: grey5454,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            ListView.builder(
                itemCount: bottleImage.length,
                shrinkWrap: true,
                physics: ScrollPhysics(),
                itemBuilder: (BuildContext context, int index) {
                  var bottle=bottleImage[index];
                  return Container(
                      padding:
                          const EdgeInsets.symmetric(vertical: 15, horizontal: 5),
                      margin:
                          const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
                      width: width / 1.1,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: whiteFFFF,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [

                          Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Color(0xffD7D7D7), // Border color
                                width: 0.1, // Border width
                              ),
                            ),
                            child:  CircleAvatar(
                              radius: 18.4,
                              backgroundColor: grey8181,
                              child: CircleAvatar(
                                radius: 18,
                                backgroundColor: whiteFFFF,
                                child: CircleAvatar(
                                  backgroundColor: whiteFFFF,
                                  backgroundImage: AssetImage(bottle),
                                  radius: 12,
                                ),
                              ),
                            ),
                          ),
                          sizedBoxWT8,
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text_Widget(
                                text: bottleName[index],
                                fontSize: font14,
                                fontweight: wt500,
                              ),
                              Row(
                                children: [
                                  Text_Widget(
                                    text: '06-07-2024',
                                    fontSize: font12,
                                    fontweight: wt400,
                                    color: grey5454,
                                  ),
                                  sizedBoxWT10,
                                  Text_Widget(
                                    text: '04:37 PM',
                                    fontSize: font12,
                                    fontweight: wt400,
                                    color: grey5454,
                                  ),
                                ],
                              )
                            ],
                          ),
                          Spacer(),
                          Text_Widget(
                            text: '70 AED',
                            fontSize: font14,
                            fontweight: wt600,
                            color: blue3F9D,
                          )
                        ],

                      ));
                }),
            sizedBoxHT10,
          ],
        ),
      ),
    );
  }
}
