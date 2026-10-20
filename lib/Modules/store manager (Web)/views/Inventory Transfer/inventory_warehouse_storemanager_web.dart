import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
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
import '../../../Store Operator/views/routeHomeScreen/Widget/LoadedAndUnLoadedList_Approved.dart';
import '../../Controllers/dashboardScreenControllerForStoreManager.dart';
import '../../Controllers/store_manager_web_controller.dart';
import '../Stock Transfer/stocktransfer_pending_storeweb.dart';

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
          child:  HorizontalCalendar(staffRegionId: '',),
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
    final provider = Provider.of<InventoryScreenProvider>(context);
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
    final provider = Provider.of<InventoryScreenProvider>(context);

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
                const SizedBox(width: 20),
                GestureDetector(
                  onTap: () {
                    provider.changeTab(2);
                    StoreManagerWebProvider filterProvider = Provider.of<StoreManagerWebProvider>(context);
                    filterProvider.getWarehouseRejected();
                  },
                  child: Text(
                    'Rejected',
                    style: TextStyle(
                      fontSize: provider.currentTab == 2 ? font22 : font14,
                      fontWeight: FontWeight.w500,
                      color:
                      provider.currentTab == 2 ? black1111 : Colors.black,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 20),
            // _buildLegendContainer(),
            // _buildDropdown(context),
          ],
        ),
        Padding(
          padding: const EdgeInsets.all(10),
          child: provider.currentTab == 0
              ?  inventoryPending():
               provider.currentTab == 1? inventoryApproved():inventoryRejected()
        ),
      ],
    );
  }
}



// Pending Widget............

class inventoryPending extends StatelessWidget {


  const inventoryPending({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenProviderForStoreManager>(context);
    return Consumer<StoreManagerWebProvider>(
        builder: (context1,value,child) {


          String formatDate(dynamic date) {
            if (date == null || date == "") return 'No Date';

            DateTime? parsedDate;

            if (date is String) {
              parsedDate = DateTime.tryParse(date);
            } else if (date is DateTime) {
              parsedDate = date;
            }

            return parsedDate != null
                ? DateFormat('dd/MM/yyyy').format(parsedDate)
                : 'Invalid Date';
          }

// Updated String-Safe Format Time
          String formatTime(dynamic date) {
            if (date == null || date == "") return 'No Time';

            DateTime? parsedDate;

            if (date is String) {
              parsedDate = DateTime.tryParse(date);
            } else if (date is DateTime) {
              parsedDate = date;
            }

            return parsedDate != null
                ? DateFormat('h:mm a').format(parsedDate)
                : 'Invalid Time';
          }

          bool isEmpty = value.loadedOnlyPendingListForInventory.isEmpty &&
              value.loadedAndUnloadedListForInventory.isEmpty &&
              value.unloadedOnlyPendingListForInventory.isEmpty;

          if (isEmpty) {
            return Center(
              child: Text(
                'No Data',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey[600],
                ),
              ),
            );
          }


          return Column(
            children: [
              sizedBoxHT20,

              // loaded section ...........

              ListView.builder(
                itemCount: value.loadedOnlyPendingListForInventory.length,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  final transfer = value.loadedOnlyPendingListForInventory[index];

                  // print("region id on print  ${value.currentStaffDetails?.staffRegionId}");
                  // print("transfer region id ${ transfer.regionId}");

                  return Container(
                    margin: EdgeInsets.symmetric(vertical: 14),
                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(13),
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
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                    text: "Inventory From: ${transfer.transferTo}",
                                    fontSize: font16,
                                    fontweight: wt500,
                                  ),

                                  Text_Widget(
                                    text: formatDate(transfer.addedDate ?? DateTime.now()),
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
                                    text: transfer.transferStatus?? 'No Status',
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: greenB315,
                                  ),
                                  Text_Widget(
                                    text: formatTime(transfer.addedDate ?? DateTime.now()),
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
                          title: value.currentStaffDetails?.staffRegionId == transfer.regionId
                              ? 'Loaded'
                              : 'Unloaded',
                          filledCount: transfer.fiveGallonBottle ?? 0,
                          emptyCount: transfer.emptyFiveGallonBottle ?? 0,
                          items: [
                            // Map five gallon bottle info
                            {
                              'label': 'Five Gallon Bottle',
                              'count': (transfer.fiveGallonBottle ?? 0).toString(),
                            },
                            {
                              'label': 'Empty Five Gallon Bottle',
                              'count': (transfer.emptyFiveGallonBottle ?? 0).toString(),
                            },

                            if (transfer.otherProducts != null)
                              ...List.generate(transfer.otherProducts!.length, (index) {
                                var product = transfer.otherProducts![index];
                                final isSer = product['IS_SERIALIZED'] == true;
                                final extra = isSer && product['START_BOOK'] != null
                                    ? " (${product['SERIES_NAME']} #${product['START_BOOK']}-#${product['END_BOOK']})"
                                    : "";
                                return {
                                  'label': "${product['productName'] ?? 'Product ${index + 1}'}$extra",
                                  'count': (product['quantity'] ?? 0).toString(),
                                };
                              }),
                          ],
                          icon: value.currentStaffDetails?.staffRegionId == transfer.regionId
                              ? CupertinoIcons.arrow_up_circle_fill
                              : CupertinoIcons.arrow_down_circle_fill,
                          color: value.currentStaffDetails?.staffRegionId == transfer.regionId
                              ? greenA140
                              : grey5454,
                          backgroundColor: value.currentStaffDetails?.staffRegionId == transfer.regionId
                              ? Color.fromRGBO(186, 255, 186, 0.5)
                              : Color.fromRGBO(255, 208, 202, 0.5),
                        ),
                        if(transfer.addedBy != value.currentStaffDetails?.staffId?.toString())
                          Row(
                            children: [
                              Expanded(
                                child: PrimaryButton_Widget(
                                  width: double.infinity,
                                  backgroundColor: value.isApproving ? Colors.grey : Color(0xff008ED0),
                                  onPressed: value.isApproving ? null : () async {
                                    try {
                                      if (transfer.transferId == null || transfer.transferId!.isEmpty) {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                            SnackBar(
                                              content: Text('Invalid Transfer ID: ${transfer.transferId}'),
                                              backgroundColor: Colors.red,
                                            )
                                        );
                                        return;
                                      }

                                      await value.updateWareHouseApproval(transfer.transferId!);

                                      ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(
                                            content: Text('Transfer Approved Successfully'),
                                            backgroundColor: Colors.green,
                                          )
                                      );
                                    } catch (e) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(
                                            content: Text('Approval Failed: ${e.toString()}'),
                                            backgroundColor: Colors.red,
                                          )
                                      );
                                    }
                                  },
                                  text: '',
                                  child: value.isApproving
                                      ? Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      SizedBox(
                                        width: 16,
                                        height: 16,
                                        child: CircularProgressIndicator(
                                          color: Colors.white,
                                          strokeWidth: 2,
                                        ),
                                      ),
                                      SizedBox(width: 8),
                                      Text('Approving...', style: TextStyle(color: Colors.white)),
                                    ],
                                  )
                                      : Text(
                                    transfer.transferStatus == "Pending" ? 'Approve' : 'Approved',
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ),
                              ),
                              sizedBoxWT15,
                  if (!value.isApproving && transfer.transferStatus != "Approved") ...[
                              Expanded(
                                child: PrimaryButton_Widget(
                                  backgroundColor: value.isCancelling ? Colors.grey : Colors.red,
                                  onPressed: value.isCancelling ? null : () async {
                                    await value.cancelTransfer(transfer);
                                  },
                                  text: '',
                                  child: value.isCancelling
                                      ? Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      SizedBox(
                                        width: 16,
                                        height: 16,
                                        child: CircularProgressIndicator(
                                          color: Colors.white,
                                          strokeWidth: 2,
                                        ),
                                      ),
                                      SizedBox(width: 8),
                                      Text('Rejecting...', style: TextStyle(color: Colors.white)),
                                    ],
                                  )
                                      : Text('Reject', style: TextStyle(color: Colors.white)),
                                ),
                              ),
                            ],
                              ],
                          )
                      ],
                    ),
                  );
                },
              ),


              // loaded and unloaded list..........
              sizedBoxHT15,
              ListView.builder(
                shrinkWrap: true,
                itemCount: value.loadedAndUnloadedListForInventory.length ~/ 2,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {

                  final loadedTransfer = value.loadedAndUnloadedListForInventory.firstWhere(
                          (t) => t.transferId == value.loadedAndUnloadedListForInventory[index * 2].transferId && t.transferType == "LOADED"
                  );
                  final unloadedTransfer = value.loadedAndUnloadedListForInventory.firstWhere(
                          (t) => t.transferId == value.loadedAndUnloadedListForInventory[index * 2].transferId && t.transferType == "UNLOADED"
                  );

                  return Container(
                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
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
                    margin: const EdgeInsets.only(bottom: 8), // Add spacing if needed
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Header Section (Route & Date)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                    text: "Inventory From: ${loadedTransfer.transferTo}",
                                    fontSize: font16,
                                    fontweight: wt500,
                                  ),

                                  Text_Widget(
                                    text: formatDate(loadedTransfer.addedDate ?? DateTime.now()),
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
                                    text: loadedTransfer.transferStatus?? 'No Status',
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: greenB315,
                                  ),
                                  Text_Widget(
                                    text: formatTime(loadedTransfer.addedDate ?? DateTime.now()),
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: grey5454,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),

                        // For the loadedAndUnloadedList section
                        StockTransferContainer_WidgetClose(
                          title: 'Loaded',
                          filledCount: loadedTransfer.fiveGallonBottle ?? 0,
                          emptyCount: loadedTransfer.emptyFiveGallonBottle ?? 0,
                          items: [
                            // Map five gallon bottle info
                            {
                              'label': 'Five Gallon Bottle',
                              'count': (loadedTransfer.fiveGallonBottle ?? 0).toString(),
                            },
                            {
                              'label': 'Empty Five Gallon Bottle',
                              'count': (loadedTransfer.emptyFiveGallonBottle ?? 0).toString(),
                            },
                            // Handle otherProducts - this fixes the Iterable error
                            if (loadedTransfer.otherProducts != null)
                              ...(() {
                                List<Map<String, String>> result = [];
                                // Check if otherProducts is a List
                                if (loadedTransfer.otherProducts! is List) {
                                  for (var item in loadedTransfer.otherProducts as List) {
                                    result.add({
                                      'label': item["productName"] ?? 'Unknown Product',
                                      'count': (item["quantity"] ?? 0).toString(),
                                    });
                                  }
                                }
                                // Check if otherProducts is a Map
                                else if (loadedTransfer.otherProducts! is Map) {
                                  (loadedTransfer.otherProducts as Map).forEach((key, value) {
                                    if (value is Map && value.containsKey("productName") && value.containsKey("quantity")) {
                                      result.add({
                                        'label': value["productName"] ?? 'Unknown Product',
                                        'count': (value["quantity"] ?? 0).toString(),
                                      });
                                    } else {
                                      result.add({
                                        'label': key.toString(),
                                        'count': value.toString(),
                                      });
                                    }
                                  });
                                }
                                return result;
                              })(),
                          ],
                          icon: CupertinoIcons.arrow_up_circle_fill,
                          color: greenA140,
                          backgroundColor: const Color.fromRGBO(186, 255, 186, 0.5),
                          items2: [],
                        ),

                        // For the loadedAndUnloadedList section
                        StockTransferContainer_WidgetClose(
                          title: 'Unloaded',
                          filledCount: unloadedTransfer.fiveGallonBottle ?? 0,
                          emptyCount: unloadedTransfer.emptyFiveGallonBottle ?? 0,
                          items: [
                            // Map five gallon bottle info
                            {
                              'label': 'Five Gallon Bottle',
                              'count': (unloadedTransfer.fiveGallonBottle ?? 0).toString(),
                            },
                            {
                              'label': 'Empty Five Gallon Bottle',
                              'count': (unloadedTransfer.emptyFiveGallonBottle ?? 0).toString(),
                            },
                            // Handle otherProducts - this fixes the Iterable error
                            if (unloadedTransfer.otherProducts != null)
                              ...(() {
                                List<Map<String, String>> result = [];
                                // Check if otherProducts is a List
                                if (unloadedTransfer.otherProducts! is List) {
                                  for (var item in unloadedTransfer.otherProducts as List) {
                                    result.add({
                                      'label': item["productName"] ?? 'Unknown Product',
                                      'count': (item["quantity"] ?? 0).toString(),
                                    });
                                  }
                                }
                                // Check if otherProducts is a Map
                                else if (unloadedTransfer.otherProducts! is Map) {
                                  (unloadedTransfer.otherProducts as Map).forEach((key, value) {
                                    if (value is Map && value.containsKey("productName") && value.containsKey("quantity")) {
                                      result.add({
                                        'label': value["productName"] ?? 'Unknown Product',
                                        'count': (value["quantity"] ?? 0).toString(),
                                      });
                                    } else {
                                      result.add({
                                        'label': key.toString(),
                                        'count': value.toString(),
                                      });
                                    }
                                  });
                                }
                                return result;
                              })(),
                          ],
                          icon: CupertinoIcons.arrow_down_circle_fill,
                          color: grey5454,
                          backgroundColor: Color.fromRGBO(255, 208, 202, 0.5),
                          items2: [],
                        ),
                        if(value.currentStaffDetails?.staffRegion == loadedTransfer.transferTo)
                          PrimaryButton_Widget(
                            width: double.infinity,
                            backgroundColor: Color(0xff008ED0),
                            onPressed: () async {
                              try {

                                if (loadedTransfer.transferId == null || loadedTransfer.transferId!.isEmpty) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text('Invalid Transfer ID: ${loadedTransfer.transferId}'),
                                        backgroundColor: Colors.red,
                                      )
                                  );
                                  return;
                                }

                                await value.updateWareHouseApproval(loadedTransfer.transferId!);

                                ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('Transfer Approved Successfully'),
                                      backgroundColor: Colors.green,
                                    )
                                );
                                await value.updateWareHouseApproval(loadedTransfer.transferId!);
                              } catch (e) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('Approval Failed: ${e.toString()}'),
                                      backgroundColor: Colors.red,
                                    )
                                );
                              }
                            },
                            text: loadedTransfer.transferStatus == "Pending" ? 'Approve' : 'Approved',
                          )
                      ],
                    ),
                  );
                },
              ),


              // unlode section.........
              sizedBoxHT15,
              ListView.builder(
                itemCount: value.unloadedOnlyPendingListForInventory.length,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  final transfer = value.unloadedOnlyPendingListForInventory[index];
                  return Container(
                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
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
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                    text: "Inventory From: ${transfer.transferTo}",
                                    fontSize: font16,
                                    fontweight: wt500,
                                  ),

                                  Text_Widget(
                                    text: formatDate(transfer.addedDate ?? DateTime.now()),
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
                                    text: transfer.transferStatus?? 'No Status',
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: greenB315,
                                  ),
                                  Text_Widget(
                                    text: formatTime(transfer.addedDate ?? DateTime.now()),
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
                          title: 'Unloaded',
                          filledCount: transfer.fiveGallonBottle ?? 0,
                          emptyCount: transfer.emptyFiveGallonBottle ?? 0,
                          items: [
                            // Map five gallon bottle info
                            {
                              'label': 'Five Gallon Bottle',
                              'count': (transfer.fiveGallonBottle ?? 0).toString(),
                            },
                            {
                              'label': 'Empty Five Gallon Bottle',
                              'count': (transfer.emptyFiveGallonBottle ?? 0).toString(),
                            },
                            if (transfer.otherProducts != null)
                              ...List.generate(transfer.otherProducts!.length, (index) {
                                var product = transfer.otherProducts![index];
                                final isSer = product['IS_SERIALIZED'] == true;
                                final extra = isSer && product['START_BOOK'] != null
                                    ? " (${product['SERIES_NAME']} #${product['START_BOOK']}-#${product['END_BOOK']})"
                                    : "";
                                return {
                                  'label': "${product['productName'] ?? 'Product ${index + 1}'}$extra",
                                  'count': (product['quantity'] ?? 0).toString(),
                                };
                              }),
                          ],
                          icon: CupertinoIcons.arrow_down_circle_fill,
                          color: grey5454,
                          backgroundColor: Color.fromRGBO(255, 208, 202, 0.5),
                        ),

                        if(transfer.addedBy != value.currentStaffDetails?.staffId?.toString())
                          Row(
                            children: [
                              Expanded(
                                child: PrimaryButton_Widget(
                                  width: double.infinity,
                                  backgroundColor: value.isApproving ? Colors.grey : Color(0xff008ED0),
                                  onPressed: value.isApproving ? null : () async {
                                    try {
                                      if (transfer.transferId == null || transfer.transferId!.isEmpty) {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                            SnackBar(
                                              content: Text('Invalid Transfer ID: ${transfer.transferId}'),
                                              backgroundColor: Colors.red,
                                            )
                                        );
                                        return;
                                      }

                                      await value.updateWareHouseApproval(transfer.transferId!);

                                      ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(
                                            content: Text('Transfer Approved Successfully'),
                                            backgroundColor: Colors.green,
                                          )
                                      );
                                    } catch (e) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(
                                            content: Text('Approval Failed: ${e.toString()}'),
                                            backgroundColor: Colors.red,
                                          )
                                      );
                                    }
                                  },
                                  text: '',
                                  child: value.isApproving
                                      ? Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      SizedBox(
                                        width: 16,
                                        height: 16,
                                        child: CircularProgressIndicator(
                                          color: Colors.white,
                                          strokeWidth: 2,
                                        ),
                                      ),
                                      SizedBox(width: 8),
                                      Text('Approving...', style: TextStyle(color: Colors.white)),
                                    ],
                                  )
                                      : Text(
                                    transfer.transferStatus == "Pending" ? 'Approve' : 'Approved',
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ),
                              ),
                              sizedBoxWT15,
                              Expanded(
                                child: PrimaryButton_Widget(
                                  backgroundColor: value.isCancelling ? Colors.grey : Colors.red,
                                  onPressed: value.isCancelling ? null : () async {
                                    await value.cancelTransfer(transfer);
                                  },
                                  text: '',
                                  child: value.isCancelling
                                      ? Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      SizedBox(
                                        width: 16,
                                        height: 16,
                                        child: CircularProgressIndicator(
                                          color: Colors.white,
                                          strokeWidth: 2,
                                        ),
                                      ),
                                      SizedBox(width: 8),
                                      Text('Rejecting...', style: TextStyle(color: Colors.white)),
                                    ],
                                  )
                                      : Text('Reject', style: TextStyle(color: Colors.white)),
                                ),
                              ),
                            ],
                          )
                      ],
                    ),
                  );
                },
              ),
            ],
          );
        });
  }
}

class inventoryApproved extends StatelessWidget {
  const inventoryApproved({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenProviderForStoreManager>(context);
    return Consumer<StoreManagerWebProvider>(
        builder: (context1,value,child) {

          String formatDate(dynamic date) {
            if (date == null || date == "") return 'No Date';

            DateTime? parsedDate;

            if (date is String) {
              parsedDate = DateTime.tryParse(date);
            } else if (date is DateTime) {
              parsedDate = date;
            }

            return parsedDate != null
                ? DateFormat('dd/MM/yyyy').format(parsedDate)
                : 'Invalid Date';
          }

// Updated String-Safe Format Time
          String formatTime(dynamic date) {
            if (date == null || date == "") return 'No Time';

            DateTime? parsedDate;

            if (date is String) {
              parsedDate = DateTime.tryParse(date);
            } else if (date is DateTime) {
              parsedDate = date;
            }

            return parsedDate != null
                ? DateFormat('h:mm a').format(parsedDate)
                : 'Invalid Time';
          }
          bool isEmpty = value.loadedOnlyApprovedListForInventory.isEmpty &&
              value.loadedAndUnloadedApprovedListForInventory.isEmpty &&
              value.unloadedOnlyApprovedListForInventory.isEmpty;

          if (isEmpty) {
            return Center(
              child: Text(
                'No Data',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey[600],
                ),
              ),
            );
          }


          return Column(
            children: [
              sizedBoxHT20,

              // loaded section ...........

              ListView.builder(
                itemCount: value.loadedOnlyApprovedListForInventory.length,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  final transfer = value.loadedOnlyApprovedListForInventory[index];
                  return Container(
                    margin: EdgeInsets.symmetric(vertical: 14),
                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(13),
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
                                    text: "Inventory From: ${transfer.transferTo}",
                                    fontSize: font16,
                                    fontweight: wt500,
                                  ),

                                  Text_Widget(
                                    text: formatDate(transfer.approvedDate ?? DateTime.now()),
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
                                    text: transfer.transferStatus?? 'No Status',
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: greenB315,
                                  ),
                                  Text_Widget(
                                    text: formatTime(transfer.approvedDate ?? DateTime.now()),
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
                          title: value.currentStaffDetails?.staffRegionId == transfer.regionId
                              ? 'Loaded'
                              : 'Unloaded',
                          filledCount: transfer.fiveGallonBottle ?? 0,
                          emptyCount: transfer.emptyFiveGallonBottle ?? 0,
                          items: [
                            // Map five gallon bottle info
                            {
                              'label': 'Five Gallon Bottle',
                              'count': (transfer.fiveGallonBottle ?? 0).toString(),
                            },
                            {
                              'label': 'Empty Five Gallon Bottle',
                              'count': (transfer.emptyFiveGallonBottle ?? 0).toString(),
                            },

                            if (transfer.otherProducts != null)
                              ...List.generate(transfer.otherProducts!.length, (index) {
                                var product = transfer.otherProducts![index];
                                final isSer = product['IS_SERIALIZED'] == true;
                                final extra = isSer && product['START_BOOK'] != null
                                    ? " (${product['SERIES_NAME']} #${product['START_BOOK']}-#${product['END_BOOK']})"
                                    : "";
                                return {
                                  'label': "${product['productName'] ?? 'Product ${index + 1}'}$extra",
                                  'count': (product['quantity'] ?? 0).toString(),
                                };
                              }),
                          ],
                          icon: value.currentStaffDetails?.staffRegionId == transfer.regionId
                              ? CupertinoIcons.arrow_up_circle_fill
                              : CupertinoIcons.arrow_down_circle_fill,
                          color: value.currentStaffDetails?.staffRegionId == transfer.regionId
                              ? greenA140
                              : grey5454,
                          backgroundColor: value.currentStaffDetails?.staffRegionId == transfer.regionId
                              ? Color.fromRGBO(186, 255, 186, 0.5)
                              : Color.fromRGBO(255, 208, 202, 0.5),
                        ),
                      ],
                    ),
                  );
                },
              ),


              // loaded and unloaded list..........
              sizedBoxHT15,
              ListView.builder(
                shrinkWrap: true,
                itemCount: value.loadedAndUnloadedApprovedListForInventory.length ~/ 2,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  // Find the loaded and unloaded transfers with the same ID
                  final loadedTransfer = value.loadedAndUnloadedApprovedListForInventory.firstWhere(
                          (t) => t.transferId == value.loadedAndUnloadedApprovedListForInventory[index * 2].transferId && t.transferType == "LOADED"
                  );
                  final unloadedTransfer = value.loadedAndUnloadedApprovedListForInventory.firstWhere(
                          (t) => t.transferId == value.loadedAndUnloadedApprovedListForInventory[index * 2].transferId && t.transferType == "UNLOADED"
                  );

                  return Container(
                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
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
                    margin: const EdgeInsets.only(bottom: 8), // Add spacing if needed
                    child: Column(
                      children: [
                        // Header Section (Route & Date)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                    text: "Inventory From: ${loadedTransfer.transferTo}",
                                    fontSize: font16,
                                    fontweight: wt500,
                                  ),

                                  Text_Widget(
                                    text: formatDate(loadedTransfer.approvedDate ?? DateTime.now()),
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
                                    text: loadedTransfer.transferStatus?? 'No Status',
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: greenB315,
                                  ),
                                  Text_Widget(
                                    text: formatTime(loadedTransfer.approvedDate ?? DateTime.now()),
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: grey5454,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),

                        // For the loadedAndUnloadedList section
                        StockTransferContainer_WidgetClose(
                          title: 'Loaded',
                          filledCount: loadedTransfer.fiveGallonBottle ?? 0,
                          emptyCount: loadedTransfer.emptyFiveGallonBottle ?? 0,
                          items: [
                            // Map five gallon bottle info
                            {
                              'label': 'Five Gallon Bottle',
                              'count': (loadedTransfer.fiveGallonBottle ?? 0).toString(),
                            },
                            {
                              'label': 'Empty Five Gallon Bottle',
                              'count': (loadedTransfer.emptyFiveGallonBottle ?? 0).toString(),
                            },
                            // Handle otherProducts - this fixes the Iterable error
                            if (loadedTransfer.otherProducts != null)
                              ...(() {
                                List<Map<String, String>> result = [];
                                // Check if otherProducts is a List
                                if (loadedTransfer.otherProducts! is List) {
                                  for (var item in loadedTransfer.otherProducts as List) {
                                    result.add({
                                      'label': item["productName"] ?? 'Unknown Product',
                                      'count': (item["quantity"] ?? 0).toString(),
                                    });
                                  }
                                }
                                // Check if otherProducts is a Map
                                else if (loadedTransfer.otherProducts! is Map) {
                                  (loadedTransfer.otherProducts as Map).forEach((key, value) {
                                    if (value is Map && value.containsKey("productName") && value.containsKey("quantity")) {
                                      result.add({
                                        'label': value["productName"] ?? 'Unknown Product',
                                        'count': (value["quantity"] ?? 0).toString(),
                                      });
                                    } else {
                                      result.add({
                                        'label': key.toString(),
                                        'count': value.toString(),
                                      });
                                    }
                                  });
                                }
                                return result;
                              })(),
                          ],
                          icon: CupertinoIcons.arrow_up_circle_fill,
                          color: greenA140,
                          backgroundColor: const Color.fromRGBO(186, 255, 186, 0.5),
                          items2: [],
                        ),

                        // For the loadedAndUnloadedList section
                        StockTransferContainer_WidgetClose(
                          title: 'Unloaded',
                          filledCount: unloadedTransfer.fiveGallonBottle ?? 0,
                          emptyCount: unloadedTransfer.emptyFiveGallonBottle ?? 0,
                          items: [
                            // Map five gallon bottle info
                            {
                              'label': 'Five Gallon Bottle',
                              'count': (unloadedTransfer.fiveGallonBottle ?? 0).toString(),
                            },
                            {
                              'label': 'Empty Five Gallon Bottle',
                              'count': (unloadedTransfer.emptyFiveGallonBottle ?? 0).toString(),
                            },
                            // Handle otherProducts - this fixes the Iterable error
                            if (unloadedTransfer.otherProducts != null)
                              ...(() {
                                List<Map<String, String>> result = [];
                                // Check if otherProducts is a List
                                if (unloadedTransfer.otherProducts! is List) {
                                  for (var item in unloadedTransfer.otherProducts as List) {
                                    result.add({
                                      'label': item["productName"] ?? 'Unknown Product',
                                      'count': (item["quantity"] ?? 0).toString(),
                                    });
                                  }
                                }
                                // Check if otherProducts is a Map
                                else if (unloadedTransfer.otherProducts! is Map) {
                                  (unloadedTransfer.otherProducts as Map).forEach((key, value) {
                                    if (value is Map && value.containsKey("productName") && value.containsKey("quantity")) {
                                      result.add({
                                        'label': value["productName"] ?? 'Unknown Product',
                                        'count': (value["quantity"] ?? 0).toString(),
                                      });
                                    } else {
                                      result.add({
                                        'label': key.toString(),
                                        'count': value.toString(),
                                      });
                                    }
                                  });
                                }
                                return result;
                              })(),
                          ],
                          icon: CupertinoIcons.arrow_down_circle_fill,
                          color: grey5454,
                          backgroundColor: Color.fromRGBO(255, 208, 202, 0.5),
                          items2: [],
                        ),
                      ],
                    ),
                  );
                },
              ),


              // unlode section.........
              sizedBoxHT15,
              ListView.builder(
                itemCount: value.unloadedOnlyApprovedListForInventory.length,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  final transfer = value.unloadedOnlyApprovedListForInventory[index];
                  return Container(
                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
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
                            SizedBox(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                    text: "Inventory From: ${transfer.transferTo}",
                                    fontSize: font16,
                                    fontweight: wt500,
                                  ),

                                  Text_Widget(
                                    text: formatDate(transfer.approvedDate ?? DateTime.now()),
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
                                    text: transfer.transferStatus?? 'No Status',
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: greenB315,
                                  ),
                                  Text_Widget(
                                    text: formatTime(transfer.approvedDate ?? DateTime.now()),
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
                          title: 'Unloaded',
                          filledCount: transfer.fiveGallonBottle ?? 0,
                          emptyCount: transfer.emptyFiveGallonBottle ?? 0,
                          items: [
                            // Map five gallon bottle info
                            {
                              'label': 'Five Gallon Bottle',
                              'count': (transfer.fiveGallonBottle ?? 0).toString(),
                            },
                            {
                              'label': 'Empty Five Gallon Bottle',
                              'count': (transfer.emptyFiveGallonBottle ?? 0).toString(),
                            },
                            // Convert otherProducts list to the correct format
                            if (transfer.otherProducts != null)
                              ...List.generate(transfer.otherProducts!.length, (index) {
                                var product = transfer.otherProducts![index];
                                final isSer = product['IS_SERIALIZED'] == true;
                                final extra = isSer && product['START_BOOK'] != null
                                    ? " (${product['SERIES_NAME']} #${product['START_BOOK']}-#${product['END_BOOK']})"
                                    : "";
                                return {
                                  'label': "${product['productName'] ?? 'Product ${index + 1}'}$extra",
                                  'count': (product['quantity'] ?? 0).toString(),
                                };
                              }),
                          ],
                          icon: CupertinoIcons.arrow_down_circle_fill,
                          color: grey5454,
                          backgroundColor: Color.fromRGBO(255, 208, 202, 0.5),
                        ),
                      ],
                    ),
                  );
                },
              ),



            ],
          );
        }
    );
  }

// void _navigateToTransferStatus(BuildContext context) {
//   callNext(TransferStatusStoreweb(), context);
// }
}

class inventoryRejected extends StatelessWidget {
  const inventoryRejected({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenProviderForStoreManager>(context);
    return Consumer<StoreManagerWebProvider>(
        builder: (context1,value,child) {
          String formatDate(dynamic date) {
            if (date == null || date == "") return 'No Date';

            DateTime? parsedDate;

            if (date is String) {
              parsedDate = DateTime.tryParse(date);
            } else if (date is DateTime) {
              parsedDate = date;
            }

            return parsedDate != null
                ? DateFormat('dd/MM/yyyy').format(parsedDate)
                : 'Invalid Date';
          }


          String formatTime(dynamic date) {
            if (date == null || date == "") return 'No Time';

            DateTime? parsedDate;

            if (date is String) {
              parsedDate = DateTime.tryParse(date);
            } else if (date is DateTime) {
              parsedDate = date;
            }

            return parsedDate != null
                ? DateFormat('h:mm a').format(parsedDate)
                : 'Invalid Time';
          }
          bool isEmpty = value.loadedOnlyRejectedListForInventory.isEmpty &&
              value.loadedAndUnloadedRejectedListForInventory.isEmpty &&
              value.unloadedOnlyRejectedListForInventory.isEmpty;

          if (isEmpty) {
            return Center(
              child: Text(
                'No Data',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey[600],
                ),
              ),
            );
          }


          return Column(
            children: [
              sizedBoxHT20,

              // loaded section ...........

              ListView.builder(
                itemCount: value.loadedOnlyRejectedListForInventory.length,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  final transfer = value.loadedOnlyRejectedListForInventory[index];
                  return Container(
                    margin: EdgeInsets.symmetric(vertical: 14),
                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(13),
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
                                    text: "Inventory From: ${transfer.transferTo}",
                                    fontSize: font16,
                                    fontweight: wt500,
                                  ),

                                  Text_Widget(
                                    text: formatDate(transfer.approvedDate ?? DateTime.now()),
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
                                    text: transfer.transferStatus?? 'No Status',
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: greenB315,
                                  ),
                                  Text_Widget(
                                    text: formatTime(transfer.approvedDate ?? DateTime.now()),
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
                          title: value.currentStaffDetails?.staffRegionId == transfer.regionId
                              ? 'Loaded'
                              : 'Unloaded',
                          filledCount: transfer.fiveGallonBottle ?? 0,
                          emptyCount: transfer.emptyFiveGallonBottle ?? 0,
                          items: [
                            // Map five gallon bottle info
                            {
                              'label': 'Five Gallon Bottle',
                              'count': (transfer.fiveGallonBottle ?? 0).toString(),
                            },
                            {
                              'label': 'Empty Five Gallon Bottle',
                              'count': (transfer.emptyFiveGallonBottle ?? 0).toString(),
                            },

                            if (transfer.otherProducts != null)
                              ...List.generate(transfer.otherProducts!.length, (index) {
                                var product = transfer.otherProducts![index];
                                final isSer = product['IS_SERIALIZED'] == true;
                                final extra = isSer && product['START_BOOK'] != null
                                    ? " (${product['SERIES_NAME']} #${product['START_BOOK']}-#${product['END_BOOK']})"
                                    : "";
                                return {
                                  'label': "${product['productName'] ?? 'Product ${index + 1}'}$extra",
                                  'count': (product['quantity'] ?? 0).toString(),
                                };
                              }),
                          ],
                          icon: value.currentStaffDetails?.staffRegionId == transfer.regionId
                              ? CupertinoIcons.arrow_up_circle_fill
                              : CupertinoIcons.arrow_down_circle_fill,
                          color: value.currentStaffDetails?.staffRegionId == transfer.regionId
                              ? greenA140
                              : grey5454,
                          backgroundColor: value.currentStaffDetails?.staffRegionId == transfer.regionId
                              ? Color.fromRGBO(186, 255, 186, 0.5)
                              : Color.fromRGBO(255, 208, 202, 0.5),
                        ),
                      ],
                    ),
                  );
                },
              ),


              // loaded and unloaded list..........
              sizedBoxHT15,
              ListView.builder(
                shrinkWrap: true,
                itemCount: value.loadedAndUnloadedRejectedListForInventory.length ~/ 2,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  // Find the loaded and unloaded transfers with the same ID
                  final loadedTransfer = value.loadedAndUnloadedRejectedListForInventory.firstWhere(
                          (t) => t.transferId == value.loadedAndUnloadedRejectedListForInventory[index * 2].transferId && t.transferType == "LOADED"
                  );
                  final unloadedTransfer = value.loadedAndUnloadedRejectedListForInventory.firstWhere(
                          (t) => t.transferId == value.loadedAndUnloadedRejectedListForInventory[index * 2].transferId && t.transferType == "UNLOADED"
                  );

                  return Container(
                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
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
                    margin: const EdgeInsets.only(bottom: 8), // Add spacing if needed
                    child: Column(
                      children: [
                        // Header Section (Route & Date)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                    text: "Inventory From: ${loadedTransfer.transferTo}",
                                    fontSize: font16,
                                    fontweight: wt500,
                                  ),

                                  Text_Widget(
                                    text: formatDate(loadedTransfer.approvedDate ?? DateTime.now()),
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
                                    text: loadedTransfer.transferStatus?? 'No Status',
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: greenB315,
                                  ),
                                  Text_Widget(
                                    text: formatTime(loadedTransfer.approvedDate ?? DateTime.now()),
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: grey5454,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),

                        // For the loadedAndUnloadedList section
                        StockTransferContainer_WidgetClose(
                          title: 'Loaded',
                          filledCount: loadedTransfer.fiveGallonBottle ?? 0,
                          emptyCount: loadedTransfer.emptyFiveGallonBottle ?? 0,
                          items: [
                            // Map five gallon bottle info
                            {
                              'label': 'Five Gallon Bottle',
                              'count': (loadedTransfer.fiveGallonBottle ?? 0).toString(),
                            },
                            {
                              'label': 'Empty Five Gallon Bottle',
                              'count': (loadedTransfer.emptyFiveGallonBottle ?? 0).toString(),
                            },
                            // Handle otherProducts - this fixes the Iterable error
                            if (loadedTransfer.otherProducts != null)
                              ...(() {
                                List<Map<String, String>> result = [];
                                // Check if otherProducts is a List
                                if (loadedTransfer.otherProducts! is List) {
                                  for (var item in loadedTransfer.otherProducts as List) {
                                    result.add({
                                      'label': item["productName"] ?? 'Unknown Product',
                                      'count': (item["quantity"] ?? 0).toString(),
                                    });
                                  }
                                }
                                // Check if otherProducts is a Map
                                else if (loadedTransfer.otherProducts! is Map) {
                                  (loadedTransfer.otherProducts as Map).forEach((key, value) {
                                    if (value is Map && value.containsKey("productName") && value.containsKey("quantity")) {
                                      result.add({
                                        'label': value["productName"] ?? 'Unknown Product',
                                        'count': (value["quantity"] ?? 0).toString(),
                                      });
                                    } else {
                                      result.add({
                                        'label': key.toString(),
                                        'count': value.toString(),
                                      });
                                    }
                                  });
                                }
                                return result;
                              })(),
                          ],
                          icon: CupertinoIcons.arrow_up_circle_fill,
                          color: greenA140,
                          backgroundColor: const Color.fromRGBO(186, 255, 186, 0.5),
                          items2: [],
                        ),

                        // For the loadedAndUnloadedList section
                        StockTransferContainer_WidgetClose(
                          title: 'Unloaded',
                          filledCount: unloadedTransfer.fiveGallonBottle ?? 0,
                          emptyCount: unloadedTransfer.emptyFiveGallonBottle ?? 0,
                          items: [
                            // Map five gallon bottle info
                            {
                              'label': 'Five Gallon Bottle',
                              'count': (unloadedTransfer.fiveGallonBottle ?? 0).toString(),
                            },
                            {
                              'label': 'Empty Five Gallon Bottle',
                              'count': (unloadedTransfer.emptyFiveGallonBottle ?? 0).toString(),
                            },
                            // Handle otherProducts - this fixes the Iterable error
                            if (unloadedTransfer.otherProducts != null)
                              ...(() {
                                List<Map<String, String>> result = [];
                                // Check if otherProducts is a List
                                if (unloadedTransfer.otherProducts! is List) {
                                  for (var item in unloadedTransfer.otherProducts as List) {
                                    result.add({
                                      'label': item["productName"] ?? 'Unknown Product',
                                      'count': (item["quantity"] ?? 0).toString(),
                                    });
                                  }
                                }
                                // Check if otherProducts is a Map
                                else if (unloadedTransfer.otherProducts! is Map) {
                                  (unloadedTransfer.otherProducts as Map).forEach((key, value) {
                                    if (value is Map && value.containsKey("productName") && value.containsKey("quantity")) {
                                      result.add({
                                        'label': value["productName"] ?? 'Unknown Product',
                                        'count': (value["quantity"] ?? 0).toString(),
                                      });
                                    } else {
                                      result.add({
                                        'label': key.toString(),
                                        'count': value.toString(),
                                      });
                                    }
                                  });
                                }
                                return result;
                              })(),
                          ],
                          icon: CupertinoIcons.arrow_down_circle_fill,
                          color: grey5454,
                          backgroundColor: Color.fromRGBO(255, 208, 202, 0.5),
                          items2: [],
                        ),
                      ],
                    ),
                  );
                },
              ),


              // unlode section.........
              sizedBoxHT15,
              ListView.builder(
                itemCount: value.unloadedOnlyRejectedListForInventory.length,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  final transfer = value.unloadedOnlyRejectedListForInventory[index];
                  return Container(
                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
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
                            SizedBox(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                    text: "Inventory From: ${transfer.transferTo}",
                                    fontSize: font16,
                                    fontweight: wt500,
                                  ),

                                  Text_Widget(
                                    text: formatDate(transfer.approvedDate ?? DateTime.now()),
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
                                    text: transfer.transferStatus?? 'No Status',
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: greenB315,
                                  ),
                                  Text_Widget(
                                    text: formatTime(transfer.approvedDate ?? DateTime.now()),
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
                          title: 'Unloaded',
                          filledCount: transfer.fiveGallonBottle ?? 0,
                          emptyCount: transfer.emptyFiveGallonBottle ?? 0,
                          items: [
                            // Map five gallon bottle info
                            {
                              'label': 'Five Gallon Bottle',
                              'count': (transfer.fiveGallonBottle ?? 0).toString(),
                            },
                            {
                              'label': 'Empty Five Gallon Bottle',
                              'count': (transfer.emptyFiveGallonBottle ?? 0).toString(),
                            },
                            // Convert otherProducts list to the correct format
                            if (transfer.otherProducts != null)
                              ...List.generate(transfer.otherProducts!.length, (index) {
                                var product = transfer.otherProducts![index];
                                final isSer = product['IS_SERIALIZED'] == true;
                                final extra = isSer && product['START_BOOK'] != null
                                    ? " (${product['SERIES_NAME']} #${product['START_BOOK']}-#${product['END_BOOK']})"
                                    : "";
                                return {
                                  'label': "${product['productName'] ?? 'Product ${index + 1}'}$extra",
                                  'count': (product['quantity'] ?? 0).toString(),
                                };
                              }),
                          ],
                          icon: CupertinoIcons.arrow_down_circle_fill,
                          color: grey5454,
                          backgroundColor: Color.fromRGBO(255, 208, 202, 0.5),
                        ),
                      ],
                    ),
                  );
                },
              ),



            ],
          );
        }
    );
  }

// void _navigateToTransferStatus(BuildContext context) {
//   callNext(TransferStatusStoreweb(), context);
// }
}





class PrimaryButton_Widget extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final Color? backgroundColor;
  final OutlinedBorder? shapeBorder;
  final FontWeight? fontweight;
  final Color? textColor;
  final Color? borderColor;
  final FocusNode? focusNode;
  final FocusNode? nextFocusNode;
  double? width;
  double? height;
  double? fontSize;
  final Widget? child;
  PrimaryButton_Widget({
    super.key,
    required this.text,
    required this.onPressed,
    this.backgroundColor,
    this.shapeBorder,
    this.fontweight,
    this.textColor,
    this.borderColor,
    this.width,
    this.height,
    this.fontSize,
    this.focusNode,
    this.nextFocusNode,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      autofocus: true,
      focusNode: focusNode,
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: backgroundColor ?? blue3F9D,
          fixedSize: Size(width ?? 177, height ?? 41),
          shape: shapeBorder,
          side: BorderSide(color: borderColor ?? Colors.transparent)),
      child:child?? Text(text,
          style: GoogleFonts.poppins(
            textStyle: TextStyle(
                color: textColor ?? whiteFFFF,
                fontWeight: fontweight ?? wt600,
                fontSize: fontSize ?? 14),
          )),
    );
  }
}
