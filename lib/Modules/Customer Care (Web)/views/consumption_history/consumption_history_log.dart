import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Providers/ServiceAgrementProvider.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../Controllers/CustomerCareWebMainProvider.dart';
import '../../Controllers/activityLogsProvider.dart';
import '../../modalClass/modals.dart';

class ConsumptionHistoryLog extends StatelessWidget {
  final String customerId;
  const ConsumptionHistoryLog({super.key, required this.customerId});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    double baseFontSize = (screenWidth / 1920) * 14;
    double baseIconSize = (screenWidth / 1920) * 20;
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF4F4,
      body: Column(
        children: [
          sizedBoxHT16,

          Container(
            height: height / 10,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            decoration: BoxDecoration(
                color: whiteFFFF, borderRadius: BorderRadius.circular(30)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    MouseRegion(
                      cursor: SystemMouseCursors.click,
                      child:      InkWell(
                          onTap: () {
                            back(context);
                          },
                          child: const Icon(
                            Icons.arrow_back_ios_new,
                            color: grey4F4F,
                            size: 15,
                          )),),
                    const SizedBox(width: 10),
                    const Text_Widget(
                      text: "Consumption History",
                      fontSize: 14,
                      fontweight: FontWeight.w600,
                      color: black1111,
                    ),
                    const SizedBox(width: 10),

                    Consumer<CustomerCareWebMainProvider>(
                      builder: (context, provider, child) {
                        if (provider.dateRanges.isNotEmpty &&
                            !provider.dateRanges.contains(provider.selectedWeek)) {
                          WidgetsBinding.instance.addPostFrameCallback((_) {
                            provider.selectCusWeekDate(provider.dateRanges.first);
                          });
                        }
                        if (!["Select Month", "January", "February", "March", "April", "May", "June", "July", "August", "September", "October", "November", "December"]
                            .contains(provider.selectedMonth)) {
                          WidgetsBinding.instance.addPostFrameCallback((_) {
                            provider.selectMonth("Select Month");
                          });
                        }

                        return Row(
                          children: [
                            // Calendar Picker - same as your original code
                            Consumer<ServiceAgreementProvider>(
                              builder: (context, pendPro, child) {
                                return GestureDetector(
                                  onTap: () {
                                    showDialog(
                                      context: context,
                                      builder: (context) => AlertDialog(
                                        title: const Text(" Date "),
                                        content: SizedBox(
                                          height: 300,
                                          width: 300,
                                          child: SfDateRangePicker(
                                            maxDate: DateTime.now(),
                                            selectionMode:
                                            DateRangePickerSelectionMode
                                                .range,
                                            onSelectionChanged:
                                                (DateRangePickerSelectionChangedArgs
                                            args) {
                                              if (args.value
                                              is PickerDateRange) {
                                                pendPro
                                                    .setActivityAllDate(args);
                                              }
                                            },
                                            initialSelectedRange:
                                            PickerDateRange(
                                                pendPro.fromDate,
                                                pendPro.toDate),
                                          ),
                                        ),
                                        actions: [
                                          TextButton(
                                            onPressed: () =>
                                                Navigator.pop(context),
                                            child: const Text("OK"),
                                          ),
                                          TextButton(
                                            onPressed: () {
                                              pendPro.setActivityAllDateClear();
                                            },
                                            child: const Text("Clear"),
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                  child: Container(
                                    height: 40,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 8),
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                          color: Colors.grey.shade400),
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                    child: Row(
                                      children: [
                                        const Icon(Icons.calendar_month,
                                            size: 16, color: Colors.black26),
                                        const SizedBox(width: 5),
                                        Text(
                                          pendPro.fromDate != null &&
                                              pendPro.toDate != null
                                              ? "${pendPro.fromDate!.day}/${pendPro.fromDate!.month}/${pendPro.fromDate!.year} - ${pendPro.toDate!.day}/${pendPro.toDate!.month}/${pendPro.toDate!.year}"
                                              : " Date ",
                                          style: TextStyle(
                                            fontSize: 14,
                                            color: pendPro.fromDate != null &&
                                                pendPro.toDate != null
                                                ? Colors.black
                                                : grey9B9B,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                            sizedBoxWT10,

                            // Week Dropdown
                            // Container(
                            //   width: width / 9.3,
                            //   height: 35,
                            //   decoration: BoxDecoration(
                            //     color: Colors.white,
                            //     borderRadius: BorderRadius.circular(30),
                            //     border: Border.all(color: Color(0xfff9B9B9B)),
                            //   ),
                            //   child: Padding(
                            //     padding: const EdgeInsets.symmetric(horizontal: 10),
                            //     child: Center(
                            //       child: DropdownButtonHideUnderline(
                            //         child: DropdownButton2<dynamic>(
                            //           iconStyleData: IconStyleData(
                            //             icon: Icon(Icons.keyboard_arrow_down_outlined, color: cl000000, size: width / 123.42857),
                            //           ),
                            //           isExpanded: true,
                            //           items: provider.dateRanges.map((item) {
                            //             return DropdownMenuItem(
                            //               value: item,
                            //               child: Column(
                            //                 crossAxisAlignment: CrossAxisAlignment.start,
                            //                 children: [
                            //                   Text(item, style: TextStyle(fontSize: width / 125, color: cl000000)),
                            //                   const Divider(color: clF2F2F2, thickness: 1),
                            //                 ],
                            //               ),
                            //             );
                            //           }).toList(),
                            //           value: provider.dateRanges.contains(provider.selectedWeek)
                            //               ? provider.selectedWeek
                            //               : provider.dateRanges.isNotEmpty
                            //               ? provider.dateRanges.first
                            //               : null,
                            //           onChanged: (value) {
                            //             provider.selectCusWeekDate(value);
                            //             provider.weekClear();
                            //           },
                            //           buttonStyleData: ButtonStyleData(width: width / 8),
                            //           dropdownStyleData: DropdownStyleData(maxHeight: height / 3),
                            //           menuItemStyleData: MenuItemStyleData(height: height / 12),
                            //           selectedItemBuilder: (context) {
                            //             return provider.dateRanges.map((item) {
                            //               return Container(
                            //                 alignment: Alignment.centerLeft,
                            //                 child: Text(
                            //                   item,
                            //                   style: GoogleFonts.poppins(
                            //                     color: provider.selectedWeek == "Select Week" ? cl000000 : cl000000,
                            //                     fontWeight: FontWeight.w500,
                            //                     fontSize: width / 125,
                            //                   ),
                            //                 ),
                            //               );
                            //             }).toList();
                            //           },
                            //           onMenuStateChange: (isOpen) {},
                            //         ),
                            //       ),
                            //     ),
                            //   ),
                            // ),
                            // sizedBoxWT10,
                            //
                            // // Month Dropdown
                            // Container(
                            //   width: width / 9.3,
                            //   height: 35,
                            //   decoration: BoxDecoration(
                            //     color: Colors.white,
                            //     borderRadius: BorderRadius.circular(30),
                            //     border: Border.all(color: Color(0xfff9B9B9B)),
                            //   ),
                            //   child: Padding(
                            //     padding: const EdgeInsets.symmetric(horizontal: 10),
                            //     child: Center(
                            //       child: DropdownButtonHideUnderline(
                            //         child: DropdownButton2<dynamic>(
                            //           iconStyleData: IconStyleData(
                            //             icon: Icon(Icons.keyboard_arrow_down_outlined, color: cl000000, size: width / 120),
                            //           ),
                            //           isExpanded: true,
                            //           items: [
                            //             "Select Month",
                            //             "January",
                            //             "February",
                            //             "March",
                            //             "April",
                            //             "May",
                            //             "June",
                            //             "July",
                            //             "August",
                            //             "September",
                            //             "October",
                            //             "November",
                            //             "December"
                            //           ].map((item) {
                            //             return DropdownMenuItem(
                            //               value: item,
                            //               child: Column(
                            //                 crossAxisAlignment: CrossAxisAlignment.start,
                            //                 children: [
                            //                   Text(item, style: TextStyle(fontSize: width / 125, color: cl000000)),
                            //                   const Divider(color: clF2F2F2, thickness: 1),
                            //                 ],
                            //               ),
                            //             );
                            //           }).toList(),
                            //           value: [
                            //             "Select Month",
                            //             "January",
                            //             "February",
                            //             "March",
                            //             "April",
                            //             "May",
                            //             "June",
                            //             "July",
                            //             "August",
                            //             "September",
                            //             "October",
                            //             "November",
                            //             "December"
                            //           ].contains(provider.selectedMonth)
                            //               ? provider.selectedMonth
                            //               : "Select Month",
                            //           onChanged: (value) {
                            //             provider.selectMonth(value);
                            //             provider.monthClear();
                            //           },
                            //           buttonStyleData: ButtonStyleData(height: height / 5, width: width / 8),
                            //           dropdownStyleData: DropdownStyleData(maxHeight: height / 3),
                            //           menuItemStyleData: const MenuItemStyleData(),
                            //           selectedItemBuilder: (context) {
                            //             return [
                            //               "Select Month",
                            //               "January",
                            //               "February",
                            //               "March",
                            //               "April",
                            //               "May",
                            //               "June",
                            //               "July",
                            //               "August",
                            //               "September",
                            //               "October",
                            //               "November",
                            //               "December"
                            //             ].map((item) {
                            //               return Container(
                            //                 height: height / 18,
                            //                 alignment: Alignment.centerLeft,
                            //                 child: Text(
                            //                   item,
                            //                   style: GoogleFonts.poppins(
                            //                     color: provider.selectedMonth == "Select Month" ? cl000000 : cl000000,
                            //                     fontWeight: FontWeight.w500,
                            //                     fontSize: width / 125,
                            //                   ),
                            //                 ),
                            //               );
                            //             }).toList();
                            //           },
                            //           onMenuStateChange: (isOpen) {},
                            //         ),
                            //       ),
                            //     ),
                            //   ),
                            // ),
                            // sizedBoxWT10,
                          ],
                        );


                      },
                    ),
                  ],
                ),
                Consumer2<CustomerCareWebMainProvider,ServiceAgreementProvider>(
                    builder: (context, provider, servPro, child) {
                      return Row(children: [  ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          elevation: 0,
                          padding: EdgeInsets.zero,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                        ),
                        onPressed: () async {
                          print("search clicked...... provider.fromDate ${servPro.fromDate}");
                          // provider.filterConsumptionByDate(DateTimeRange(
                          //   start: servPro.fromDate!,
                          //   end: servPro.toDate ?? servPro.fromDate!,
                          // ));
                          await provider.fetchInitialConsumptionHistory(
                            customerId,
                            fromDate: servPro.fromDate!,
                            toDate: servPro.toDate ?? servPro.fromDate!,
                          );
                        },
                        child: Container(
                          width: width / 11.5,
                          height: 35,
                          decoration: BoxDecoration(
                            color: blue3F9D,
                            borderRadius: BorderRadius.circular(28),
                            boxShadow: [
                              BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                              BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                            ],
                          ),

                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.search, color: whiteFFFF, size: width / 50),
                              sizedBoxWT5,
                              Text_Widget(text: "Search", fontSize: width / 118, fontweight: wt500, color: Colors.white),
                            ],
                          ),
                        ),
                      ),
                        sizedBoxWT5,
                        // Reset Button
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            elevation: 0,
                            padding: EdgeInsets.zero,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                          ),
                          onPressed: () {
                            servPro.setActivityAllDateClear();
                            provider.resetConsumptionHistory(customerId);
                            // provider.resetAndFetchActivityLogProvider(provider.tabOptions[ provider. selectedTabIndex]['tab']);
                          },
                          child: Container(
                            width: width / 40,
                            height: height / 17,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: blue3F9D,
                              boxShadow: [
                                BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                                BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                              ],
                            ),
                            child: Icon(Icons.replay, color: whiteFFFF, size: width / 50),
                          ),
                        ),
                        sizedBoxWT20,
                        InkWell(
                          onTap: () {
                            provider.exportActivityReportToExcelForCunsumption("consumption history");
                          },
                          child: Container(
                            height: height / 17,
                            width:30,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(28),
                              boxShadow: [
                                BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                                BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset("assets/images/excel icon.png", scale: 4.5,color: Colors.black,),
                                // sizedBoxWT5,
                                // Text_Widget(text: "Download", fontSize: width / 108, fontweight: wt500, color: Colors.white),
                              ],
                            ),
                          ),
                        ),],);
                    }
                )
              ],
            ),
          ),
          sizedBoxHT16,
          Consumer2<CustomerCareWebMainProvider,ServiceAgreementProvider>(
            builder: (context11, provider, servPro, child) {
              // Defer state updates for dropdowns
              if (provider.dateRanges.isNotEmpty &&
                  !provider.dateRanges.contains(provider.selectedWeek)) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  provider.selectCusWeekDate(provider.dateRanges.first);
                });
              }
              if (![
                "Select Month",
                "January",
                "February",
                "March",
                "April",
                "May",
                "June",
                "July",
                "August",
                "September",
                "October",
                "November",
                "December"
              ].contains(provider.selectedMonth)) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  provider.selectMonth("Select Month");
                });
              }

              return Column(
                children: [

                  Container(
                    height: height / 1.2,
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), color: Colors.white),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Flexible(
                          fit: FlexFit.tight,
                          child: Consumer<CustomerCareWebMainProvider>(
                            builder: (context, val, child) {
                              return SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      decoration: BoxDecoration(color: tableblue, borderRadius: BorderRadius.circular(8)),
                                      height: 54,
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        children: [
                                          SizedBox(
                                            width: width / 9.5,
                                            child: Text("  SL.No", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                          ),
                                          SizedBox(
                                            width: width / 7,
                                            child: Text("Product", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                          ),
                                          SizedBox(
                                            width: width / 8,
                                            child: Text("Quantity", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                          ),

                                          SizedBox(
                                            width: width / 8,
                                            child: Text("Payment Type", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                          ),
                                          SizedBox(
                                            width: width / 8,
                                            child: Text("Amount", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                          ),
                                          SizedBox(
                                            width: width / 8,
                                            child: Text("Total Amount", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                          ),
                                          SizedBox(
                                            width: width / 8,
                                            child: Text("Date", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                          ),

                                          SizedBox(
                                            width: width / 8,
                                            child: Text("Time", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                          ),

                                        ],
                                      ),
                                    ),
                                    Flexible(
                                      fit: FlexFit.tight,
                                      child: SingleChildScrollView(
                                        scrollDirection: Axis.vertical,
                                        child: Consumer<CustomerCareWebMainProvider>(
                                          builder: (context, tValue, _) {

                                            if (tValue.isLoadingConsumption) {
                                              return Container(
                                                height: height / 2,
                                                width: width,
                                                alignment: Alignment.center,
                                                child: const Column(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  children: [
                                                    Center(
                                                      child: CircularProgressIndicator(color: Colors.blue,),
                                                    ),
                                                  ],
                                                ),
                                              );
                                            }
                                            else if (tValue.filterConsumptionList.isEmpty) {
                                              return Container(
                                                height: height / 2,
                                                width: width,
                                                alignment: Alignment.center,
                                                child: Column(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  children: [
                                                    Text(
                                                      "No records found",
                                                      style: GoogleFonts.poppins(
                                                        color: Colors.black54,
                                                        fontWeight: FontWeight.w500,
                                                        fontSize: width / 80,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              );
                                            } else {
                                              return Table(
                                                columnWidths: {
                                                  0: FixedColumnWidth(width / 12.5), // SL.No
                                                  1: FixedColumnWidth(width / 6), // Product
                                                  2: FixedColumnWidth(width / 8), // Quantity
                                                  3 : FixedColumnWidth(width / 8), // Payment Type
                                                  4 : FixedColumnWidth(width / 8), // Amount
                                                  5 : FixedColumnWidth(width / 8), // Total Amount
                                                  6 : FixedColumnWidth(width / 8), // Date
                                                  7 : FixedColumnWidth(width / 8), // Time

                                                  },
                                                children: List.generate(tValue.filterConsumptionList.length, (index) {
                                                  print(tValue.fiveGallonListNew.length.toString() +"kaakakakakakak");
                                                  var activity = tValue.filterConsumptionList[index];

                                                  // print("khkjkjhkj ${tValue.filterConsumptionList[index].productModel.first.productName}");
                                                  // print("11111111 ${tValue.filterConsumptionList[index].productModel.first.productID}");
                                                  //
                                                  // print(tValue.petBottlesListNew);
                                                  // print(tValue.fiveGallonListNew);
                                                  Color colorRow = index.isEven ? Colors.white : whiteF4F4;

                                                  final startIndex = tValue.consumptionCurrentPageIndex * tValue.consumptionPageSize;
                                                  // Collect all products with non-zero quantities
                                                  List<Map<String, dynamic>> productsList = [];
                                                  Map<String, dynamic> filledProductsList = {};
                                                  print("ioiuhjkj $productsList");
                                                  print("ioiuhjkasdasdj111111111 ${tValue.fiveGallonListNew.length.toString() +"kaakakakakakak"}");
                                                  print("iouyutttttttttttttt ${activity.filledFiveGallonCount}");

                                                  //filled five gallon
                                                  if(activity.filledFiveGallonCount !="" && activity.filledFiveGallonCount !='0'){
                                                    filledProductsList ={
                                                      'name': 'Filled Five Gallon Bottle',
                                                      'quantity': activity.filledFiveGallonCount.toString(),
                                                      'price': ((double.tryParse(activity.customerPrice)?? 0) * (double.tryParse(activity.filledFiveGallonCount)??0)),
                                                    };
                                                  }


                                                  // Accessories
                                                  for (var product in tValue.accessoriesListNew) {
                                                    var matchedProduct = activity.productModel.firstWhere(
                                                          (p) => p.productID == product.productId,
                                                      orElse: () => SelectedProduct(
                                                          productID: '',
                                                          productName: '',
                                                          productCategory: '',
                                                          price: '',
                                                          quantity: 0),
                                                    );
                                                    if (matchedProduct.quantity > 0) {
                                                      productsList.add({
                                                        'name': product.productName,
                                                        'quantity': matchedProduct.quantity.toString(),
                                                        'price': matchedProduct.price.toString(),
                                                      });
                                                    }
                                                  }


                                                  // Pet Bottles
                                                  for (var product in tValue.petBottlesListNew) {
                                                    print("ioiuhjkjsdsdfd $product");
                                                    var matchedProduct = activity.productModel.firstWhere(
                                                          (p) => p.productID == product.productId,
                                                      orElse: () => SelectedProduct(
                                                          productID: '',
                                                          productName: '',
                                                          productCategory: '',
                                                          price: '',
                                                          quantity: 0),
                                                    );
                                                    if (matchedProduct.quantity > 0) {
                                                      productsList.add({
                                                        'name': product.productName,
                                                        'quantity': matchedProduct.quantity.toString(),
                                                        'price': matchedProduct.price.toString(),
                                                      });
                                                    }
                                                  }

                                                  // Five Gallon
                                                  for (var product in tValue.fiveGallonListNew) {

                                                    print(activity.productModel.map((e) => e.productID+"from activity",));
                                                    print(product.productId+"from  total product");
                                                    print("product.productId");
                                                    var matchedProduct = activity.productModel.firstWhere(
                                                          (p) => p.productID == product.productId,
                                                      orElse: () => SelectedProduct(
                                                          productID: '',
                                                          productName: '',
                                                          productCategory: '',
                                                          price: '',
                                                          quantity: 0),
                                                    );
                                                    if (matchedProduct.quantity > 0) {
                                                      productsList.add({
                                                        'name': product.productName,
                                                        'quantity': matchedProduct.quantity.toString(),
                                                        'price': matchedProduct.price.toString(),
                                                      });
                                                    }
                                                  }


                                                  print("ioiuhjkjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjj $productsList");

                                                  return TableRow(
                                                    decoration: BoxDecoration(color: colorRow),
                                                    children: [

                                                      tableCellText("    ${startIndex + index + 1}", width, height, customHeight: height / 20),
                                                      /// Products Column
                                                      TableCell(
                                                        child: Container(
                                                          width: width / 6,
                                                          alignment: Alignment.centerLeft,
                                                          height: activity.productModel.isNotEmpty ? null : height,
                                                          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                          child: activity.productModel.isNotEmpty
                                                              ? Column(
                                                            crossAxisAlignment: CrossAxisAlignment.start,
                                                            children: [
                                                              filledProductsList.isNotEmpty?
                                                              Padding(
                                                                padding: EdgeInsets.symmetric(vertical: 2),
                                                                child: Text(
                                                                  filledProductsList['name'].toString(),
                                                                  style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 135),
                                                                  overflow: TextOverflow.ellipsis,
                                                                ),
                                                              ):
                                                               SizedBox(),
                                                              ...activity.productModel.map((product) {
                                                              return Padding(
                                                                padding: EdgeInsets.symmetric(vertical: 2),
                                                                child: Text(
                                                                  product.productName.toString(),
                                                                  style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 135),
                                                                  overflow: TextOverflow.ellipsis,
                                                                ),
                                                              );
                                                            }).toList()
                                                    ],
                                                          )
                                                              : Text(
                                                            "No Products",
                                                            style: GoogleFonts.poppins(
                                                              color: Colors.grey,
                                                              fontWeight: FontWeight.w400,
                                                              fontSize: width / 140,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      /// Quantity Column
                                                      TableCell(
                                                        child: Container(
                                                          width: width / 10,
                                                          alignment: Alignment.centerLeft,
                                                          height: activity.productModel.isNotEmpty ? null : height,
                                                          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                          child: activity.productModel.isNotEmpty
                                                              ? Column(
                                                            crossAxisAlignment: CrossAxisAlignment.start,
                                                            children:
                                                            [
                                                              filledProductsList.isNotEmpty?
                                                              Padding(
                                                                padding: EdgeInsets.symmetric(vertical: 2),
                                                                child: Text(
                                                                  filledProductsList['quantity'],
                                                                  style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 135),
                                                                  overflow: TextOverflow.ellipsis,
                                                                ),
                                                              ):
                                                              SizedBox(),
                                                              ...activity.productModel.map((product) {
                                                              return Padding(
                                                                padding: EdgeInsets.symmetric(vertical: 2),
                                                                child: Text(
                                                                  product.quantity.toString(),
                                                                  style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 135),
                                                                  textAlign: TextAlign.center,
                                                                ),
                                                              );
                                                            }).toList(),]
                                                          )
                                                              : Text(
                                                            "—",
                                                            style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 135),
                                                          ),
                                                        ),
                                                      ),
                                                      tableCellText(activity.paymentType, width, height), // Payment Type
                                                      /// Amount Column
                                                      TableCell(
                                                        child: Container(
                                                          width: width / 10,
                                                          alignment: Alignment.centerLeft,
                                                          height: activity.productModel.isNotEmpty ? null : height,
                                                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                          child: activity.productModel.isNotEmpty
                                                              ? Column(
                                                            crossAxisAlignment: CrossAxisAlignment.start,
                                                            children: [
                                                              filledProductsList.isNotEmpty
                                                                  ? Padding(
                                                                padding: const EdgeInsets.symmetric(vertical: 2),
                                                                child: Text(
                                                                  filledProductsList['price'].toString(),
                                                                  style: GoogleFonts.poppins(
                                                                    color: Colors.black,
                                                                    fontWeight: FontWeight.w500,
                                                                    fontSize: width / 135,
                                                                  ),
                                                                  overflow: TextOverflow.ellipsis,
                                                                ),
                                                              )
                                                                  : const SizedBox(),
                                                              ...activity.productModel.map((product) {
                                                                return Padding(
                                                                  padding: const EdgeInsets.symmetric(vertical: 2),
                                                                  child: Text(
                                                                    // ✅ Show 0.00 if productPlan is Facility
                                                                    product.productPlan == 'Facility'
                                                                        ? '0'
                                                                        : '${(product.quantity * product.productPrice).toStringAsFixed(0)}',
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w500,
                                                                      fontSize: width / 135,
                                                                    ),
                                                                    textAlign: TextAlign.center,
                                                                  ),
                                                                );
                                                              }).toList(),
                                                            ],
                                                          )
                                                              : Text(
                                                            "—",
                                                            style: GoogleFonts.poppins(
                                                              color: Colors.black,
                                                              fontWeight: FontWeight.w500,
                                                              fontSize: width / 135,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      tableCellText(activity.totalAmount.toString(), width, height), // Date Of Order
                                                      tableCellText(activity.date, width, height), // Date Of Order
                                                      tableCellText(activity.time, width, height), // Time Of Order

                                                    ],
                                                  );
                                                }),
                                              );
                                            }

                                          },
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                        // ---------------- PAGINATION ----------------
                        if (!provider.isLoadingConsumption)
                          Builder(
                            builder: (context) {
                              return Padding(
                                padding: const EdgeInsets.symmetric(vertical: 12),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    IconButton(
                                      onPressed: provider.hasPreviousPage
                                          ? () => provider.fetchPreviousConsumptionPage(customerId,
                                        fromDate: servPro.fromDate!,
                                        toDate: servPro.toDate ?? servPro.fromDate!,)
                                          : null,
                                      icon: const Icon(Icons.arrow_back_ios),
                                    ),
                                    Row(
                                      children: List.generate(
                                        provider.totalConsumptionPages,
                                            (index) => GestureDetector(
                                          onTap: () {
                                            provider.goToConsumptionPage(customerId,index + 1,
                                              fromDate: servPro.fromDate!,
                                              toDate: servPro.toDate ?? servPro.fromDate!, );
                                          },
                                          child: Container(
                                            margin:
                                            const EdgeInsets.symmetric(horizontal: 4.0),
                                            padding: const EdgeInsets.all(8.0),
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: provider.consumptionCurrentPageIndex == index + 1
                                                  ? Colors.blue
                                                  : Colors.grey[300],
                                            ),
                                            child: Text(
                                              "${index + 1}",
                                              style: TextStyle(
                                                color: provider.consumptionCurrentPageIndex == index + 1
                                                    ? Colors.white
                                                    : Colors.black,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    IconButton(
                                      onPressed: provider.hasNextPage
                                          ? () => provider.fetchNextConsumptionPage(customerId,
                                        fromDate: servPro.fromDate!,
                                        toDate: servPro.toDate ?? servPro.fromDate!,)
                                          : null,
                                      icon: const Icon(Icons.arrow_forward_ios),
                                    ),
                                  ],
                                ),
                              );
                            }
                          ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),

    );
  }
  Widget tableCellText(String text, double width, double height, {double? customHeight}) {
    return TableCell(
      child: Container(
        alignment: Alignment.centerLeft,
        height: customHeight ?? height / 15,
        child: Text(
          text,
          style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 135),
        ),
      ),
    );
  }
  String formatDate(DateTime? date) {
    return date != null ? "${date.day}/${date.month}/${date.year}" : "From Date";
  }
}



