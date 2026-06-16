
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';

import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Providers/MainProvider.dart';
import '../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../../Widgets/customerCardWidget.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import 'cancelledDeliveryDetails_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/cancelledDeliveriesAdvancedSearchProvider.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/TaskScreenForSe/cancelledDeliveriesAdvancedSearch.dart';

class CancelledDeliveriesScreen extends StatelessWidget {
  const CancelledDeliveriesScreen({super.key});
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    return  Scaffold(
        backgroundColor: whiteF7F7,
        appBar: Appbar_Widget(
          title: 'Cancelled deliveries ',
          fontSize: font16,
          fontWeight: wt600,
          onBackPressed: () {
            Provider.of<SalesExecutiveProvider>(context, listen: false).clearCancelledRouteFilter();
            Navigator.pop(context);
          },
          actionIcon: Icons.tune,
          onActionTap: () async {
            final salesExPro = Provider.of<SalesExecutiveProvider>(context, listen: false);
            final prefs = await SharedPreferences.getInstance();
            final regionId = prefs.getString('regionId') ?? '';
            final region = prefs.getString('region') ?? '';
            final currentRoute = salesExPro.selectedRouteForCancelledFilter ?? '';

            callNext(
              ChangeNotifierProvider(
                create: (context) => CancelledDeliveriesAdvancedSearchProvider(),
                child: CancelledDeliveriesAdvancedSearch(
                  regionId: regionId,
                  region: region,
                  route: currentRoute,
                  status: salesExPro.currentCancelledDeliveryStatus,
                ),
              ),
              context,
            );
          },
        ),
        body:   SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              sizedBoxHT10,
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Row(
                  children: [
                    Consumer2<SalesExecutiveProvider, MainProvider>(
                        builder: (context44, salesExPro, mainPro, child) {
                          return Expanded(
                            flex: 1,
                            child: InkWell(
                              onTap: () {
                                selectDateDialogue(
                                  context: context,
                                  lastDate: DateTime.now(),
                                  firstDate: DateTime(2015),
                                  initialDate: DateTime.now(),
                                  iconColor: blue3F9D,
                                  onDateSelected: (DateTime selectedDate) async {
                                    salesExPro.setCancelledDeliveryFromDate(selectedDate);
                                  },
                                );
                              },
                              child: Container(
                                height: context.height / 17.5,
                                // width: width/2.2,/
                                padding: const EdgeInsets.symmetric(horizontal: 15),
                                // margin: const EdgeInsets.symmetric(horizontal: 15),
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(14),
                                  color: whiteFFFF,
                                ),

                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text_Widget(
                                        text: salesExPro.cancelledDeliveryFromDate.isNotEmpty
                                            ? salesExPro.cancelledDeliveryFromDate
                                            : "From Date",
                                        fontSize: font13),
                                    const SizedBox(
                                      width: 7,
                                    ),
                                    const Icon(
                                      Icons.calendar_month_outlined,
                                      color: violet3F9D,
                                    )
                                  ],
                                ),
                              ),
                            ),
                          );
                        }),
                    sizedBoxWT15,
                    Consumer2<SalesExecutiveProvider, MainProvider>(
                        builder: (context44, salesExPro, mainPro, child) {
                          return Expanded(
                            flex: 1,
                            child: InkWell(
                              onTap: () {
                                // print("clicked second culndedd");

                                DateTime now = DateTime.now();
                                DateTime tomorrow = now.add(const Duration(days: 1));
                                selectDateDialogue(
                                  context: context,
                                  lastDate: now,
                                  firstDate: DateTime(2015),
                                  initialDate: DateTime.now(),
                                  iconColor: blue3F9D,
                                  onDateSelected: (DateTime selectedDate) async {
                                    if (salesExPro.cancelledDeliveryFromDate.isNotEmpty) {
                                      salesExPro.setCancelledDeliveryToDate(selectedDate);
                                    } else {
                                      showSnackbar(
                                          context, "Please select from Date");
                                    }
                                  },
                                );
                              },
                              child: Container(
                                height: context.height / 17.5,
                                // width: width/2.2,/
                                padding: const EdgeInsets.symmetric(horizontal: 15),
                                // margin: const EdgeInsets.symmetric(horizontal: 15),
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(14),
                                  color: whiteFFFF,
                                ),

                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text_Widget(
                                        text: salesExPro.cancelledDeliveryToDate.isNotEmpty
                                            ? salesExPro.cancelledDeliveryToDate
                                            : "To Date",
                                        fontSize: font13),
                                    const SizedBox(
                                      width: 7,
                                    ),
                                    const Icon(
                                      Icons.calendar_month_outlined,
                                      color: violet3F9D,
                                    )
                                  ],
                                ),
                              ),
                            ),
                          );
                        }),
                  ],
                ),
              ),
              sizedBoxHT10,
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Consumer<SalesExecutiveProvider>(
                    builder: (context, salesExPro, child) {
                  return Row(
                    children: [
                      Expanded(
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            return Autocomplete<String>(
                              optionsBuilder: (TextEditingValue textEditingValue) {
                                if (textEditingValue.text.isEmpty) {
                                  return salesExPro.routeListForRegion;
                                }
                                return salesExPro.routeListForRegion.where((String option) {
                                  return option
                                      .toLowerCase()
                                      .contains(textEditingValue.text.toLowerCase());
                                });
                              },
                              onSelected: (String selection) {
                                salesExPro.setSelectedRouteForCancelledFilter(selection);
                                FocusScope.of(context).unfocus();
                              },
                              fieldViewBuilder: (BuildContext context,
                                  TextEditingController textEditingController,
                                  FocusNode focusNode,
                                  VoidCallback onFieldSubmitted) {
                                if (salesExPro.selectedRouteForCancelledFilter == null &&
                                    textEditingController.text.isNotEmpty) {
                                  textEditingController.clear();
                                } else if (salesExPro.selectedRouteForCancelledFilter != null &&
                                    salesExPro.selectedRouteForCancelledFilter !=
                                        textEditingController.text &&
                                    !focusNode.hasFocus) {
                                  textEditingController.text =
                                      salesExPro.selectedRouteForCancelledFilter!;
                                }
                                return Container(
                                  height: MediaQuery.of(context).size.height / 17.5,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(14),
                                    color: whiteFFFF,
                                  ),
                                  child: TextField(
                                    controller: textEditingController,
                                    focusNode: focusNode,
                                    decoration: InputDecoration(
                                      hintText: "Search Route",
                                      hintStyle: TextStyle(
                                        color: grey5A5A.withOpacity(0.6),
                                        fontSize: font13,
                                      ),
                                      prefixIcon: const Icon(
                                        Icons.search,
                                        color: violet3F9D,
                                        size: 18,
                                      ),
                                      suffixIcon: textEditingController.text.isNotEmpty
                                          ? IconButton(
                                              icon: const Icon(Icons.clear, color: Colors.grey, size: 18),
                                              onPressed: () {
                                                textEditingController.clear();
                                                salesExPro.setSelectedRouteForCancelledFilter(null);
                                                focusNode.unfocus();
                                              },
                                            )
                                          : const Icon(
                                              Icons.keyboard_arrow_down_outlined,
                                              color: Colors.black,
                                              size: 18,
                                            ),
                                      contentPadding: const EdgeInsets.symmetric(
                                          horizontal: 10, vertical: 10),
                                      border: InputBorder.none,
                                    ),
                                    style: TextStyle(
                                      fontSize: font13,
                                      color: black0000,
                                    ),
                                  ),
                                );
                              },
                              optionsViewBuilder: (BuildContext context,
                                  AutocompleteOnSelected<String> onSelected,
                                  Iterable<String> options) {
                                return Align(
                                  alignment: Alignment.topLeft,
                                  child: Material(
                                    elevation: 4.0,
                                    color: whiteFFFF,
                                    borderRadius: BorderRadius.circular(14),
                                    child: ConstrainedBox(
                                      constraints: BoxConstraints(
                                        maxHeight: 200,
                                        maxWidth: constraints.maxWidth,
                                      ),
                                      child: ListView.builder(
                                        shrinkWrap: true,
                                        padding: const EdgeInsets.all(8.0),
                                        itemCount: options.length,
                                        itemBuilder: (BuildContext context, int index) {
                                          final String option = options.elementAt(index);
                                          return GestureDetector(
                                            onTap: () => onSelected(option),
                                            child: ListTile(
                                              title: Text(
                                                option,
                                                style: TextStyle(
                                                  color: black0000,
                                                  fontSize: font13,
                                                ),
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ),
                                );
                              },
                            );
                          }
                        ),
                      ),
                      sizedBoxWT15,
                      Expanded(
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            return Autocomplete<String>(
                              optionsBuilder: (TextEditingValue textEditingValue) {
                                if (textEditingValue.text.isEmpty) {
                                  return salesExPro.salesmanByRegionList;
                                }
                                return salesExPro.salesmanByRegionList.where((String option) {
                                  return option
                                      .toLowerCase()
                                      .contains(textEditingValue.text.toLowerCase());
                                });
                              },
                              onSelected: (String selection) {
                                salesExPro.setSelectedSalesmanForCancelledFilter(selection);
                                FocusScope.of(context).unfocus();
                              },
                              fieldViewBuilder: (BuildContext context,
                                  TextEditingController textEditingController,
                                  FocusNode focusNode,
                                  VoidCallback onFieldSubmitted) {
                                if (salesExPro.selectedSalesmanForCancelledFilter == null &&
                                    textEditingController.text.isNotEmpty) {
                                  textEditingController.clear();
                                } else if (salesExPro.selectedSalesmanForCancelledFilter != null &&
                                    salesExPro.selectedSalesmanForCancelledFilter !=
                                        textEditingController.text &&
                                    !focusNode.hasFocus) {
                                  textEditingController.text =
                                      salesExPro.selectedSalesmanForCancelledFilter!;
                                }
                                return Container(
                                  height: MediaQuery.of(context).size.height / 17.5,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(14),
                                    color: whiteFFFF,
                                  ),
                                  child: TextField(
                                    controller: textEditingController,
                                    focusNode: focusNode,
                                    decoration: InputDecoration(
                                      hintText: "Salesman",
                                      hintStyle: TextStyle(
                                        color: grey5A5A.withOpacity(0.6),
                                        fontSize: font13,
                                      ),
                                      prefixIcon: const Icon(
                                        Icons.person_search,
                                        color: violet3F9D,
                                        size: 18,
                                      ),
                                      suffixIcon: textEditingController.text.isNotEmpty
                                          ? IconButton(
                                              icon: const Icon(Icons.clear, color: Colors.grey, size: 18),
                                              onPressed: () {
                                                textEditingController.clear();
                                                salesExPro.setSelectedSalesmanForCancelledFilter(null);
                                                focusNode.unfocus();
                                              },
                                            )
                                          : const Icon(
                                              Icons.keyboard_arrow_down_outlined,
                                              color: Colors.black,
                                              size: 18,
                                            ),
                                      contentPadding: const EdgeInsets.symmetric(
                                          horizontal: 10, vertical: 10),
                                      border: InputBorder.none,
                                    ),
                                    style: TextStyle(
                                      fontSize: font13,
                                      color: black0000,
                                    ),
                                  ),
                                );
                              },
                              optionsViewBuilder: (BuildContext context,
                                  AutocompleteOnSelected<String> onSelected,
                                  Iterable<String> options) {
                                return Align(
                                  alignment: Alignment.topLeft,
                                  child: Material(
                                    elevation: 4.0,
                                    color: whiteFFFF,
                                    borderRadius: BorderRadius.circular(14),
                                    child: ConstrainedBox(
                                      constraints: BoxConstraints(
                                        maxHeight: 200,
                                        maxWidth: constraints.maxWidth,
                                      ),
                                      child: ListView.builder(
                                        shrinkWrap: true,
                                        padding: const EdgeInsets.all(8.0),
                                        itemCount: options.length,
                                        itemBuilder: (BuildContext context, int index) {
                                          final String option = options.elementAt(index);
                                          return GestureDetector(
                                            onTap: () => onSelected(option),
                                            child: ListTile(
                                              title: Text(
                                                option,
                                                style: TextStyle(
                                                  color: black0000,
                                                  fontSize: font13,
                                                ),
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ),
                                );
                              },
                            );
                          }
                        ),
                      ),
                    ],
                  );
                }),
              ),
              sizedBoxHT10,
              Expanded(
                child: Consumer<SalesExecutiveProvider>(
                    builder: (context4,salesExPro,child) {
                      return salesExPro.cancelledDeliveriesList.isEmpty?const Center(child:  Text('Cancelled Deliveries is empty')):ListView.builder(
                          shrinkWrap: true,
                          physics: ScrollPhysics(),
                          padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 15),
                          itemCount: salesExPro.cancelledDeliveriesList.length,
                          itemBuilder: (BuildContext context,int index){
                            var items=salesExPro.cancelledDeliveriesList[index];
                            return   InkWell(
                              onTap: () async {
                                final mainProvider = Provider.of<MainProvider>(context, listen: false);
                                mainProvider.toggleDismiss();
                               await  salesExPro.weeklyAverageConsumption(items.customerId);
                                 salesExPro.clearResponseController();
                                callNext(CancelledDeliveryDetailsScreen(customerData: items,), context);
                              },
                              child: Padding(
                                padding: const EdgeInsets.only(bottom: 10),
                                child: Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: clFFFFFF,
                                    borderRadius: BorderRadius.circular(13),
                                  ),
                                  child: Column(
                                    children: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 8),
                                            //  constraints: BoxConstraints(maxWidth: width/1.8,),
                                            decoration: BoxDecoration(
                                              color: blueF3FF,
                                              borderRadius: BorderRadius.circular(16),
                                            ),
                                            child: Row(
                                              children: [
                                                Padding(
                                                  padding: const EdgeInsets.symmetric(vertical: 3),
                                                  child: items.customerCategory == 'Residence Customer'
                                                      ? const ImageIcon(
                                                    AssetImage('assets/icons/person.png'),
                                                    color: blue3F9D,
                                                    size: 13,
                                                  )
                                                      : items.customerCategory == 'Corporate Customer'
                                                      ? const ImageIcon(
                                                    AssetImage('assets/icons/corporate.png'),
                                                    color: blue3F9D,
                                                    size: 13,
                                                  )
                                                      : items.customerCategory == 'Shop'
                                                      ? const ImageIcon(
                                                    AssetImage('assets/icons/shop.png'),
                                                    color: blue3F9D,
                                                    size: 13,
                                                  )
                                                      : const ImageIcon(
                                                    AssetImage('assets/icons/watchman.png'),
                                                    color: blue3F9D,
                                                    size: 13,
                                                  ),
                                                ),
                                                Padding(
                                                  padding:
                                                  const EdgeInsets.only(top: 3, bottom: 3, left: 5),
                                                  child: Text_Widget(
                                                    text: items.customerCategory,
                                                    fontSize: font11,
                                                    color: blue3F9D,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                
                                        ],
                                      ),
                                      sizedBoxHT8,
                                      Row(
                                        children: [
                                          const Icon(
                                            Icons.corporate_fare_outlined,
                                            color: black0000,
                                            size: 24,
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.only(left: 8),
                                            child: SizedBox(
                                              width: width/1.35,
                                              child: Text_Widget(
                                                text: items.buildingName,
                                                fontSize: font14,
                                                fontweight: wt500,
                                              ),
                                            ),
                                          )
                                        ],
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(top: 10.0),
                                        child: Row(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Column(
                                              children: [
                                                Stack(
                                                  children: [
                                                    Container(
                                                      height: 60,
                                                      width: width / 5.5,
                                                      decoration: const BoxDecoration(
                                                        borderRadius: BorderRadius.only(
                                                          topLeft: Radius.circular(10),
                                                          topRight: Radius.circular(10),
                                                        ),
                                                        color: blue8ED0,
                                                      ),
                                                      child: Column(
                                                        mainAxisAlignment: MainAxisAlignment.center,
                                                        children: [
                                                          Text_Widget(
                                                            text: items.roomNumber.isNotEmpty
                                                                ? 'Room'
                                                                : 'Floor',
                                                            maxLine: 1,
                                                            textOverflow: TextOverflow.ellipsis,
                                                            fontSize: font14,
                                                            color: whiteFFFF,
                                                            fontweight: wt500,
                                                          ),
                                                          Builder(builder: (_) {
                                                            final displayText = items.roomNumber.isNotEmpty
                                                                ? items.roomNumber.toString()
                                                                : items.floor.toString();
                                                            final shortText = displayText.substring(
                                                                0, displayText.length.clamp(0, 5));
                                                            return  Text_Widget(
                                                              text: shortText,
                                                              fontSize: 20,
                                                              fontweight: wt700,
                                                              color: whiteFFFF,
                                                            );
                                                          }),
                                                        ],
                                                      ),
                                                    ),
                                                    Positioned(
                                                      top: -2,
                                                      left: 20,
                                                      right: 20,
                                                      child: ClipRRect(
                                                        borderRadius: const BorderRadius.only(
                                                            bottomLeft: Radius.circular(2),
                                                            bottomRight: Radius.circular(2)),
                                                        child: Container(
                                                          height: 4,
                                                          width: 15,
                                                          decoration: const BoxDecoration(
                                                            color: whiteFFFF,
                                                          ),
                                                        ),
                                                      ),
                                                    )
                                                  ],
                                                ),
                                                const SizedBox(
                                                  height: 10,
                                                ),
                                                Stack(
                                                  children: [
                                                    Container(
                                                      height: 28,
                                                      width: width / 5.5,
                                                      decoration: const BoxDecoration(
                                                        borderRadius: BorderRadius.only(
                                                          bottomLeft: Radius.circular(10),
                                                          bottomRight: Radius.circular(10),
                                                        ),
                                                        color: blue8ED0,
                                                      ),
                                                      child: Row(
                                                        mainAxisAlignment: MainAxisAlignment.center,
                                                        children: [
                                                          Image.asset(
                                                            "assets/icons/water_bottle.png",
                                                            scale: 3.5,
                                                          ),
                                                          sizedBoxWT5,
                                                          Text_Widget(
                                                            text:  items.dsrBottles.toString(),
                                                            fontSize: font16,
                                                            color: whiteFFFF,
                                                            fontweight: wt600,
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    Positioned(
                                                      bottom: -2,
                                                      left: 15,
                                                      right: 15,
                                                      child: ClipRRect(
                                                        borderRadius: const BorderRadius.only(
                                                            topLeft: Radius.circular(2),
                                                            topRight: Radius.circular(2)),
                                                        child: Container(
                                                          height: 4,
                                                          width: 20,
                                                          decoration: const BoxDecoration(
                                                            color: whiteFFFF,
                                                          ),
                                                        ),
                                                      ),
                                                    )
                                                  ],
                                                ),
                                              ],
                                            ),
                                            const SizedBox(
                                              width: 14,
                                            ),
                                            Expanded(
                                              child: Column(
                                                children: [
                                                  Container(
                                                    // width: width / 1.44,
                                                    decoration: BoxDecoration(
                                                      borderRadius: BorderRadius.circular(12),
                                                      color: const Color.fromARGB(125, 244, 244, 245),
                                                    ),
                                                    padding:
                                                    const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
                                                    child: Column(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        Text_Widget(
                                                            text: items.customerName,
                                                            color: black0000,
                                                            fontweight: wt500,
                                                            fontSize: font13),
                                                        sizedBoxHT5,
                                                        Row(
                                                          crossAxisAlignment: CrossAxisAlignment.end,
                                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                          children: [
                                                            Flexible(
                                                              child: Column(
                                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                                children: [
                                                                  Text_Widget(
                                                                    text: items.customerPhone,
                                                                    fontSize: font13,
                                                                    color: grey5A5A,
                                                                    textOverflow: TextOverflow
                                                                        .ellipsis, // Truncate with ellipsis if too long
                                                                  ),
                                                                  Text_Widget(
                                                                    text: items.customerId,
                                                                    fontSize: font13,
                                                                    color: grey5A5A,
                                                                    textOverflow: TextOverflow
                                                                        .ellipsis, // Truncate with ellipsis
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                            Text_Widget(
                                                              text:
                                                              "${items.customerPrice.toStringAsFixed(1)} AED",
                                                              fontSize: 13.5,
                                                              fontweight: wt600,
                                                              color: blue3F9D,
                                                            ),
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  const SizedBox(
                                                    height: 13,
                                                  ),
                                                  FittedBox(
                                                    child: Row(
                                                      mainAxisAlignment: MainAxisAlignment.start,
                                                      children: [
                                                        Container(
                                                          padding: const EdgeInsets.symmetric(
                                                              vertical: 5, horizontal: 8),
                                                          decoration: BoxDecoration(
                                                            borderRadius: BorderRadius.circular(12),
                                                            color: const Color.fromARGB(125, 244, 244, 245),
                                                          ),
                                                          child: Row(
                                                            children: [
                                                              const Icon(
                                                                Icons.corporate_fare_outlined,
                                                                color: black0000,
                                                                size: 14,
                                                              ),
                                                              const SizedBox(
                                                                width: 2,
                                                              ),
                                                              Text_Widget(
                                                                text: items.buildingNumber,
                                                                fontSize: font14,
                                                                fontweight: wt500,
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                        items.floor.isNotEmpty
                                                            ? Container(
                                                          margin: const EdgeInsets.only(left: 10),
                                                          padding: const EdgeInsets.symmetric(
                                                              vertical: 5, horizontal: 8),
                                                          decoration: BoxDecoration(
                                                            borderRadius: BorderRadius.circular(12),
                                                            color:
                                                            const Color.fromARGB(125, 244, 244, 245),
                                                          ),
                                                          child: Row(
                                                            children: [
                                                              Image.asset(
                                                                "assets/icons/stacks.png",
                                                                scale: 4,
                                                              ),
                                                              const SizedBox(
                                                                width: 2,
                                                              ),
                                                              Text_Widget(
                                                                text: items.floor.toString(),
                                                                fontSize: font14,
                                                                fontweight: wt500,
                                                              ),
                                                            ],
                                                          ),
                                                        )
                                                            : const SizedBox.shrink(),
                                                        const SizedBox(
                                                          width: 10,
                                                        ),
                                                        Container(
                                                          padding: const EdgeInsets.symmetric(
                                                              vertical: 4, horizontal: 8),
                                                          decoration: BoxDecoration(
                                                            borderRadius: BorderRadius.circular(12),
                                                            color: const Color.fromARGB(125, 244, 244, 245),
                                                          ),
                                                          child: Row(
                                                            children: [
                                                              Text_Widget(
                                                                text: 'Route',
                                                                fontSize: font14,
                                                                fontweight: wt500,
                                                              ),
                                                              const SizedBox(
                                                                width: 2,
                                                              ),
                                                              Text_Widget(
                                                                text: items.route,
                                                                fontSize: font14,
                                                                fontweight: wt500,
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  )
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            );
                
                          });
                    }
                ),
              ),
            ],
          ),
        ));
  }
}
