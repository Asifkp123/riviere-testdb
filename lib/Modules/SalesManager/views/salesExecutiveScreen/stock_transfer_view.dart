import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/AlertBoxes/alertBox_Approved.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import '../../../../Widgets/containerWidgets/stockTransferContainer_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../drivers/views/transfer_status.dart';
class StockTransferViewexecutive extends StatefulWidget {
  const StockTransferViewexecutive({super.key});

  @override
  State<StockTransferViewexecutive> createState() => _StockViewState();
}

class _StockViewState extends State<StockTransferViewexecutive> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String? selectedUnit;
  final Map<String, TextEditingController> controllers = {};
  final List<String> dropPending = [
    "All",
    "Warehouse",
    "Route",
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    for (var controller in controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  Widget _buildLegendContainer() {
    return Expanded(
      flex: 2,
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: whiteFFFF,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircleAvatar(backgroundColor: yellowEB, radius: 7),
                sizedBoxWT5,
                Text_Widget(
                  text: 'Warehouse',
                  fontSize: font12,
                  fontweight: FontWeight.w400,
                ),
              ],
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircleAvatar(backgroundColor: blueDBF3, radius: 7),
                sizedBoxWT5,
                Text_Widget(
                  text: 'Route',
                  fontSize: font12,
                  fontweight: FontWeight.w400,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDropdown() {
    return Expanded(
      flex: 1,
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: whiteFFFF,
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: selectedUnit,
            isExpanded: true,
            icon: const Icon(Icons.keyboard_arrow_down),
            padding: const EdgeInsets.symmetric(horizontal: 12),
            hint: Text(
              "All",
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
            ),
            items: dropPending.map((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(value, style: const TextStyle(fontSize: 12)),
              );
            }).toList(),
            onChanged: (newValue) {
              setState(() {
                selectedUnit = newValue;
                controllers.forEach((_, controller) => controller.clear());
              });
            },
          ),
        ),
      ),
    );
  }

  Widget _buildInventoryItem(BuildContext context,String status) {
    var width = MediaQuery.of(context).size.width;
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
          decoration: BoxDecoration(
            color: yellowEB,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: grey.withOpacity(0.2),
                spreadRadius: 1,
                blurRadius: 4,
                offset: const Offset(0, 1),
              ),
            ],
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text_Widget(
                          text: 'Warehouse AUH',
                          fontSize: font16,
                          fontweight: wt500,
                        ),
                        Text_Widget(
                          text: '08/12/2024',
                          fontSize: font14,
                          fontweight: wt500,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text_Widget(
                          text:_tabController.index== 0?'Pending':'Approved',
                          fontSize: font14,
                          fontweight: wt500,
                          color:_tabController.index== 0?Colors.red:Colors.green,
                        ),
                        Text_Widget(
                          text: '10:00 AM',
                          fontSize: font14,
                          fontweight: wt500,
                          color: grey5454,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              StockTransferContainer_Widget(
                backgroundColor: greenCC,
                title: 'Loaded',
                filledCount: 10,
                emptyCount: 20,
                items: [
                  {'label': 'Cooler', 'count': '3'},
                  {'label': 'Dispenser', 'count': '4'},
                  {'label': 'Bottle Rak', 'count': '4'},
                  {'label': '330 ml Bottle', 'count': '100'},
                ],
                icon: CupertinoIcons.arrow_up_circle_fill,
                color: greenA140,
              ),
              StockTransferContainer_Widget(
                backgroundColor: peechFE4E0,
                title: 'Unloaded',
                filledCount: 10,
                emptyCount: 20,
                items: [
                  {'label': 'Cooler', 'count': '3'},
                  {'label': 'Dispenser', 'count': '4'},
                  {'label': 'Bottle Rak', 'count': '4'},
                  {'label': '330 ml Bottle', 'count': '100'},
                ],
                icon: CupertinoIcons.arrow_down_circle_fill,
              ),
              sizedBoxHT5,
              _tabController.index== 0? PrimaryButton_Widget(
                text: 'Approve',
                backgroundColor: blue8ED0,
                width: width,
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      // return AlertBox_ProcessCompleted();
                      return const AlertBoxApprove();
                    },
                  );
                },
              ):SizedBox()
              // PrimaryButton_Widget(
              //     text: 'Approve',
              //     backgroundColor: blue8ED0,
              //     width: width / 1,
              //     height: height / 18,
              //     onPressed: () {})
            ],
          ),
        ),
        sizedBoxHT5,
        ListView.builder(
            itemCount: 2,
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemBuilder: (BuildContext context, int index) {
              return Container(
                margin: EdgeInsets.only(top: 15),
                padding:
                const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                decoration: BoxDecoration(
                  color: stockblue,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: grey.withOpacity(0.2),
                      spreadRadius: 1,
                      blurRadius: 4,
                      offset: const Offset(0, 1),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    CupertinoIcons.arrow_down_circle_fill,
                                    color: grey5D5D,
                                    size: 18,
                                  ),
                                  sizedBoxWT3,
                                  Text_Widget(
                                    text: 'Transfer From : ',
                                    fontSize: font16,
                                    fontweight: wt500,
                                  ),
                                  Text_Widget(
                                    text: 'Route 102',
                                    fontSize: font16,
                                    fontweight: wt500,
                                  ),
                                ],
                              ),
                              Text_Widget(
                                text: '08/12/2024',
                                fontSize: font14,
                                fontweight: wt500,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text_Widget(
                                text:_tabController.index== 0?'Pending':'Approved',
                                fontSize: font14,
                                fontweight: wt500,
                                color:_tabController.index== 0?Colors.red:Colors.green,
                              ),
                              Text_Widget(
                                text: '10:00 AM',
                                fontSize: font14,
                                fontweight: wt500,
                                color: grey5454,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    StockTransferContainer_Widget(
                      backgroundColor: greenCC,
                      filledCount: 10,
                      emptyCount: 20,
                      items: [
                        {'label': 'Cooler', 'count': '3'},
                        {'label': 'Dispenser', 'count': '4'},
                        {'label': 'Bottle Rak', 'count': '4'},
                        {'label': '330 ml Bottle', 'count': '100'},
                      ],
                    ),
                    sizedBoxHT10,
                    _tabController.index== 0? PrimaryButton_Widget(
                      text: 'Approve',
                      backgroundColor: blue8ED0,
                      width: width,
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            // return AlertBox_ProcessCompleted();
                            return const AlertBoxApprove();
                          },
                        );
                      },
                    ):SizedBox()
                  ],
                ),
              );
            }),
      ],
    );
  }

  Widget _buildPendingContent(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            _buildLegendContainer(),
            const SizedBox(width: 8),
            _buildDropdown(),
          ],
        ),
        sizedBoxHT10,
        _buildInventoryItem(context, 'Pending'),
      ],
    );
  }


  Widget _buildApprovedContent(BuildContext context) {
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            color: whiteFFFF,
            borderRadius: BorderRadius.circular(22),
          ),
          child:  HorizontalCalendar(staffRegionId: '',),
        ),
        sizedBoxHT10,
        Row(
          children: [
            _buildLegendContainer(),
            const SizedBox(width: 8),
            _buildDropdown(),
          ],
        ),
        sizedBoxHT10,
        _buildInventoryItem(context, 'Approved'),
        // sizedBoxHT45,
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TabBar(
          tabAlignment: TabAlignment.start,
          controller: _tabController,
          isScrollable: true,
          tabs: [
            Tab(
              child: Text(
                'Pending',
                style: TextStyle(
                  fontSize: _tabController.index == 0 ? font22 : font14,
                  fontWeight: FontWeight.w500,
                  color: _tabController.index == 0 ? black1111 : Colors.black,
                ),
              ),
            ),
            Tab(
              child: Text(
                'Approved',
                style: TextStyle(
                  fontSize: _tabController.index == 1 ? font22 : font14,
                  fontWeight: FontWeight.w500,
                  color: _tabController.index == 1 ? black1111 : Colors.black,
                ),
              ),
            ),
          ],
          dividerColor: Colors.transparent,
          indicatorColor: Colors.blue,
          labelColor: black1111,
          labelStyle: TextStyle(
            fontSize: _tabController.index == 0 ? font22 : font14,
            fontWeight: FontWeight.w500,
          ),
          unselectedLabelStyle: TextStyle(
            fontSize: font14,
          ),
          unselectedLabelColor: Colors.black,
        ),
        Padding(
          padding: const EdgeInsets.all(10),
          child: _tabController.index == 0
              ? _buildPendingContent(context)
              : _buildApprovedContent(context),
        ),
      ],
    );
  }
}
