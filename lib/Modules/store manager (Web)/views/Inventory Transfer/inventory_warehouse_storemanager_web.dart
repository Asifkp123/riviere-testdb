import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/inventoryScreenController.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/AlertBoxes/alertBox_Approved.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import '../../../../Widgets/containerWidgets/stockTransferContainer_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

class InventoryWarehouseStoremanagerWeb1 extends StatefulWidget {
  const InventoryWarehouseStoremanagerWeb1({super.key});

  @override
  State<InventoryWarehouseStoremanagerWeb1> createState() =>
      _InventoryWarehouseState();
}

class _InventoryWarehouseState extends State<InventoryWarehouseStoremanagerWeb1>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String? selectedUnit;
  final Map<String, TextEditingController> controllers = {};

  final List<String> dropPending = [
    "All",
    "Inventory From",
    "Inventory To",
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
        height: 42,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: greyFAFA,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircleAvatar(backgroundColor: redE8E5, radius: 7),
                sizedBoxWT5,
                Text_Widget(
                  text: 'Inventory From',
                  fontSize: font12,
                  fontweight: FontWeight.w400,
                ),
              ],
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircleAvatar(backgroundColor: greenFFDD, radius: 7),
                sizedBoxWT5,
                Text_Widget(
                  text: 'Inventory To',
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
        height: 42,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: greyFAFA,
            border: Border.all(color: greyEBEB)),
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

  Widget _buildInventoryItem(BuildContext context, String status) {
    var width = MediaQuery.of(context).size.width;

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
        decoration: BoxDecoration(
          color: whiteFFFF,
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
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Image.asset("assets/icons/inventorydown.png", scale: 4),
                        sizedBoxWT5,
                        Text_Widget(
                          text: 'Inventory From Sharjah',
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
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text_Widget(
                      text: status,
                      fontSize: font14,
                      fontweight: wt500,
                      color: status == 'Approved' ? greenB315 : red30000,
                    ),
                    Text_Widget(
                      text: '10:00 AM',
                      fontSize: font14,
                      fontweight: wt500,
                      color: grey5454,
                    ),
                  ],
                ),
              ],
            ),
            const StockTransferContainer_Widget(
              filledCount: 50,
              emptyCount: 20,
              items: [
                {'label': 'Hot & Cool Dispenser', 'count': '3'},
                {'label': 'Mini Water Dispenser', 'count': '4'},
                {'label': 'Bottle Rak', 'count': '4'},
                {'label': '330 ml Bottle', 'count': '100'},
              ],
              backgroundColor: redE8E5,
            ),
            sizedBoxHT5,
            PrimaryButton_Widget(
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
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPendingContent(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            const SizedBox(width: 8),
          ],
        ),
        sizedBoxHT10,
        _buildInventoryItem(context, 'Pending'),
        _buildInventoryItem(context, 'Pending'),
        _buildInventoryItem(context, 'Pending'),
        _buildInventoryItem(context, 'Pending'),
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
          child: const HorizontalCalendar(),
        ),
        sizedBoxHT10,
        Row(
          children: [],
        ),
        sizedBoxHT10,
        _buildInventoryItem(context, 'Approved'),
        _buildInventoryItem(context, 'Approved'),
        _buildInventoryItem(context, 'Approved'),
        _buildInventoryItem(context, 'Approved'),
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
        Row(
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
                      color:
                          _tabController.index == 0 ? black1111 : Colors.black,
                    ),
                  ),
                ),
                Tab(
                  child: Text(
                    'Approved',
                    style: TextStyle(
                      fontSize: _tabController.index == 1 ? font22 : font14,
                      fontWeight: FontWeight.w500,
                      color:
                          _tabController.index == 1 ? black1111 : Colors.black,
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
            _buildLegendContainer(),
            _buildDropdown(),
          ],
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

class InventoryWarehouseStoremanagerWeb extends StatelessWidget {
  const InventoryWarehouseStoremanagerWeb({Key? key}) : super(key: key);

  Widget _buildLegendContainer() {
    return Expanded(
      flex: 2,
      child: Container(
        height: 42,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: greyFAFA,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Row(
              children: [
                const CircleAvatar(backgroundColor: redE8E5, radius: 7),
                sizedBoxWT5,
                Text_Widget(
                  text: 'Inventory From',
                  fontSize: font12,
                  fontweight: FontWeight.w400,
                ),
              ],
            ),
            Row(
              children: [
                const CircleAvatar(backgroundColor: greenFFDD, radius: 7),
                sizedBoxWT5,
                Text_Widget(
                  text: 'Inventory To',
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

  Widget _buildDropdown(BuildContext context) {
    final provider = Provider.of<InventoryScreenController>(context);
    return Expanded(
      flex: 1,
      child: Container(
        height: 42,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: greyFAFA,
          border: Border.all(color: greyEBEB),
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: provider.selectedUnit,
            isExpanded: true,
            icon: const Icon(Icons.keyboard_arrow_down),
            hint: Text(
              "All",
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
            ),
            items: ["All", "Inventory From", "Inventory To"].map((value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(value, style: const TextStyle(fontSize: 12)),
              );
            }).toList(),
            onChanged: provider.changeSelectedUnit,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<InventoryScreenController>(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Row(
              children: [
                GestureDetector(
                  onTap: () => provider.changeTab(0),
                  child: Text(
                    'Pending',
                    style: TextStyle(
                      fontSize: provider.currentTab == 0 ? font22 : font14,
                      fontWeight: FontWeight.w500,
                      color:
                          provider.currentTab == 0 ? black1111 : Colors.black,
                    ),
                  ),
                ),
                const SizedBox(width: 20),
                GestureDetector(
                  onTap: () => provider.changeTab(1),
                  child: Text(
                    'Approved',
                    style: TextStyle(
                      fontSize: provider.currentTab == 1 ? font22 : font14,
                      fontWeight: FontWeight.w500,
                      color:
                          provider.currentTab == 1 ? black1111 : Colors.black,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 20),
            _buildLegendContainer(),
            _buildDropdown(context),
          ],
        ),
        Padding(
          padding: const EdgeInsets.all(10),
          child: provider.currentTab == 0
              ? _buildPendingContent(context)
              : _buildApprovedContent(context),
        ),
      ],
    );
  }

  Widget _buildPendingContent(BuildContext context) {
    return MasonryGridView.count(
      shrinkWrap: true,
      crossAxisCount: 2,
      mainAxisSpacing: 10,
      crossAxisSpacing: 10,
      itemCount: 10,
      itemBuilder: (context, index) {
        return _buildInventoryItem(context, 'Pending');
      },
    );
  }

  Widget _buildApprovedContent(BuildContext context) {
    // Your approved content implementation
    return MasonryGridView.count(
      shrinkWrap: true,
      crossAxisCount: 2,
      mainAxisSpacing: 4,
      crossAxisSpacing: 4,
      itemCount: 10,
      itemBuilder: (context, index) {
        return _buildInventoryItem(context, 'Approved');
      },
    );

    //   Column(
    //   children: [
    //     _buildInventoryItem(context, 'Approved'),
    //     _buildInventoryItem(context, 'Approved'),
    //     _buildInventoryItem(context, 'Approved'),
    //     _buildInventoryItem(context, 'Approved'),
    //     _buildInventoryItem(context, 'Approved'),
    //   ],
    // );
  }

  Widget _buildInventoryItem(BuildContext context, String status) {
    var width = MediaQuery.of(context).size.width;

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
        decoration: BoxDecoration(
          color: whiteFFFF,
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
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Image.asset("assets/icons/inventorydown.png", scale: 4),
                        sizedBoxWT5,
                        Text_Widget(
                          text: 'Inventory From Sharjah',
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
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text_Widget(
                      text: status,
                      fontSize: font14,
                      fontweight: wt500,
                      color: status == 'Approved' ? greenB315 : red30000,
                    ),
                    Text_Widget(
                      text: '10:00 AM',
                      fontSize: font14,
                      fontweight: wt500,
                      color: grey5454,
                    ),
                  ],
                ),
              ],
            ),
            const StockTransferContainer_Widget(
              filledCount: 50,
              emptyCount: 20,
              items: [
                {'label': 'Hot & Cool Dispenser', 'count': '3'},
                {'label': 'Mini Water Dispenser', 'count': '4'},
                {'label': 'Bottle Rak', 'count': '4'},
                {'label': '330 ml Bottle', 'count': '100'},
              ],
              backgroundColor: redE8E5,
            ),
            sizedBoxHT5,
            PrimaryButton_Widget(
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
            ),
          ],
        ),
      ),
    );
  }
}
