// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
//
// import '../Provider/DbProviderForStoreOperator.dart';
//
// class BottleTrackerTable extends StatelessWidget {
//   const BottleTrackerTable({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     final dbprovider = Provider.of<DbProviderForStoreOperator>(context, listen: false);
//     return Card(
//       elevation: 0,
//       margin: EdgeInsets.zero,
//       child: Column(
//         children: [
//           // 5 Gallon Bottle Header
//           Container(
//             width: double.infinity,
//             color: const Color(0xFF0099CC),
//             padding: const EdgeInsets.symmetric(vertical: 12.0),
//             child: const Text(
//               '5 Gallon Bottle',
//               style: TextStyle(
//                 color: Colors.white,
//                 fontWeight: FontWeight.bold,
//                 fontSize: 16.0,
//               ),
//               textAlign: TextAlign.center,
//             ),
//           ),
//
//           _buildDataRow('Total Loaded',
//               dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.totalLoadedCount.toString()),
//
//           _buildDataRow('Total Sales',
//               dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.totalSalesCount.toString()),
//
//           _buildDataRow('Damaged',
//               dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.damagedCount.toString()),
//
//           _buildDataRow('Balance',
//               dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.balance.toString()),
//
//           _buildDataRow('New Agreement',
//               dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.newAgreementCount.toString()),
//
//           _buildDataRow('Extra Agreement',
//               dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.extraAgreementCount.toString()),
//
//           _buildDataRow('Return Agreement',
//               dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.returnAgreementCount.toString()),
//
//           _buildDataRow('Cancel Agreement',
//               dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.cancelAgreementCount.toString()),
//
//           _buildDataRow('Loss Agreement',
//               dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.lostAgreementCount.toString()),
//
//           _buildDataRow('Short',
//               dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.shortageCount.toString()),
//
//           _buildDataRow('Add',
//               dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.excessCount.toString()),
//
//           _buildDataRow('Empty',
//               dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.totalEmptybottleCount.toString()),
//
//
//
//
//       dbprovider.dailyProductSummaryList.isEmpty
//           ? SizedBox()
//           : Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Accessory Header
//           Container(
//             color: const Color(0xFF0099CC),
//             child: Row(
//               children: const [
//                 Expanded(
//                   flex: 2,
//                   child: Padding(
//                     padding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 8.0),
//                     child: Text(
//                       'Accessories',
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontWeight: FontWeight.bold,
//                       ),
//                       textAlign: TextAlign.center,
//                     ),
//                   ),
//                 ),
//                 Expanded(
//                   child: Padding(
//                     padding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 8.0),
//                     child: Text(
//                       'Issued',
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontWeight: FontWeight.bold,
//                       ),
//                       textAlign: TextAlign.center,
//                     ),
//                   ),
//                 ),
//                 Expanded(
//                   child: Padding(
//                     padding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 8.0),
//                     child: Text(
//                       'Return',
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontWeight: FontWeight.bold,
//                       ),
//                       textAlign: TextAlign.center,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//
//           // Accessory Rows
//           ...dbprovider.dailyProductSummaryList.map((item) {
//             return _buildAccessoryRow(
//               item.name,
//               item.loaded.toString(),
//               item.unloaded.toString(),
//             );
//           }).toList(),
//         ],
//       ),
//
//         ],
//       ),
//     );
//   }
//
//   // Helper method for bottle data rows
//   Widget _buildDataRow(String label, String value) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         border: Border(
//           bottom: BorderSide(color: Colors.grey.shade300, width: 1.0),
//         ),
//       ),
//       child: Row(
//         children: [
//           Expanded(
//             flex: 3,
//             child: Padding(
//               padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
//               child: Text(
//                 label,
//                 style: const TextStyle(
//                   fontWeight: FontWeight.normal,
//                 ),
//               ),
//             ),
//           ),
//           Container(
//             width: 1.0,
//             height: 40.0,
//             color: Colors.grey.shade300,
//           ),
//           Expanded(
//             flex: 1,
//             child: Padding(
//               padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 8.0),
//               child: Text(
//                 value,
//                 textAlign: TextAlign.right,
//                 style: const TextStyle(
//                   fontWeight: FontWeight.normal,
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   // Helper method for accessory rows
//   Widget _buildAccessoryRow(String accessory, String issued, String returned) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         border: Border(
//           bottom: BorderSide(color: Colors.grey.shade300, width: 1.0),
//         ),
//       ),
//       child: Row(
//         children: [
//           Expanded(
//             flex: 2,
//             child: Padding(
//               padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
//               child: Text(
//                 accessory,
//                 style: const TextStyle(
//                   fontWeight: FontWeight.normal,
//                 ),
//               ),
//             ),
//           ),
//           Container(
//             width: 1.0,
//             height: 40.0,
//             color: Colors.grey.shade300,
//           ),
//           Expanded(
//             child: Padding(
//               padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 8.0),
//               child: Text(
//                 issued,
//                 textAlign: TextAlign.center,
//                 style: const TextStyle(
//                   fontWeight: FontWeight.normal,
//                 ),
//               ),
//             ),
//           ),
//           Container(
//             width: 1.0,
//             height: 40.0,
//             color: Colors.grey.shade300,
//           ),
//           Expanded(
//             child: Padding(
//               padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 8.0),
//               child: Text(
//                 returned,
//                 textAlign: TextAlign.center,
//                 style: const TextStyle(
//                   fontWeight: FontWeight.normal,
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import '../../../Constants/myColors.dart';
import '../Provider/DbProviderForStoreOperator.dart';

class BottleTrackerTable extends StatefulWidget {
  const BottleTrackerTable({Key? key}) : super(key: key);

  @override
  _BottleTrackerTableState createState() => _BottleTrackerTableState();
}

class _BottleTrackerTableState extends State<BottleTrackerTable> {
  // Add scroll controllers for Load section
  late ScrollController _loadHeaderScrollController;
  late ScrollController _loadContentScrollController;


  late ScrollController _unloadHeaderScrollController;
  late ScrollController _unloadContentScrollController;

  bool _isScrolling = false;

  @override
  void initState() {
    super.initState();

    // Initialize Load scroll controllers
    _loadHeaderScrollController = ScrollController();
    _loadContentScrollController = ScrollController();

    // Initialize Unload scroll controllers
    _unloadHeaderScrollController = ScrollController();
    _unloadContentScrollController = ScrollController();

    // Sync Load header and content scrolling
    _loadHeaderScrollController.addListener(() {
      if (!_isScrolling && _loadContentScrollController.hasClients) {
        _isScrolling = true;
        _loadContentScrollController.jumpTo(_loadHeaderScrollController.offset);
        _isScrolling = false;
      }
    });

    _loadContentScrollController.addListener(() {
      if (!_isScrolling && _loadHeaderScrollController.hasClients) {
        _isScrolling = true;
        _loadHeaderScrollController.jumpTo(_loadContentScrollController.offset);
        _isScrolling = false;
      }
    });

    // Sync Unload header and content scrolling
    _unloadHeaderScrollController.addListener(() {
      if (!_isScrolling && _unloadContentScrollController.hasClients) {
        _isScrolling = true;
        _unloadContentScrollController.jumpTo(_unloadHeaderScrollController.offset);
        _isScrolling = false;
      }
    });

    _unloadContentScrollController.addListener(() {
      if (!_isScrolling && _unloadHeaderScrollController.hasClients) {
        _isScrolling = true;
        _unloadHeaderScrollController.jumpTo(_unloadContentScrollController.offset);
        _isScrolling = false;
      }
    });
  }

  @override
  void dispose() {
    _loadHeaderScrollController.dispose();
    _loadContentScrollController.dispose();
    _unloadHeaderScrollController.dispose();
    _unloadContentScrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dbprovider =
    Provider.of<DbProviderForStoreOperator>(context, listen: false);
    bool hasLoadData = _hasLoadData(dbprovider);
    bool hasUnloadData = _hasUnloadData(dbprovider);

    return Column(
      children: [
        Container(
            child: Card(
              color: whiteF7F7,
              elevation: 0,
              child: Column(children: [
                /// Load Section
                if (hasLoadData) ...[
                  _buildLoadSection(dbprovider),
                  sizedBoxHT15,
                ],

                /// Unload Section
                if (hasUnloadData) _buildUnloadSection(dbprovider),

                if (!hasLoadData && !hasUnloadData)
                  Container(
                    padding: EdgeInsets.all(20),
                    child: Text(
                      'No transfer data available',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey[600],
                      ),
                    ),
                  ),
                sizedBoxHT15,

                /// sale............
                Card(
                  elevation: 2,
                  margin: EdgeInsets.symmetric(vertical: 6),
                  child: Column(
                    children: [
                      // Header
                      Container(
                        child: Column(
                          children: [
                            Container(
                              height: 50,
                              child: Row(
                                children: [
                                  Expanded(
                                    flex: 2,
                                    child: Container(
                                      color: const Color(0xFF0099CC),
                                      child: const Center(
                                        child: Text(
                                          'Sale',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16.0,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 1,
                                    child: Container(
                                      color: const Color(0xFF0099CC),
                                      child: const Center(
                                        child: Text(
                                          'Facility',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16.0,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ), // Quantity header
                                  Expanded(
                                    flex: 1,
                                    child: Container(
                                      color: const Color(0xFF0099CC),
                                      child: const Center(
                                        child: Text(
                                          'Sale',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16.0,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ), // Quantity header
                                  Expanded(
                                    flex: 1,
                                    child: Container(
                                      color: const Color(0xFF0099CC),
                                      child: const Center(
                                        child: Text(
                                          'Price',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16.0,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // Data rows
                            dbprovider.salesDataList.isEmpty
                                ? Container(
                              height: 60,
                              child: Center(
                                child: Text(
                                  'No sales data available',
                                  style: TextStyle(
                                    color: Colors.grey.shade600,
                                    fontSize: 14.0,
                                  ),
                                ),
                              ),
                            )
                                : Column(
                              children: List.generate(
                                dbprovider.salesDataList.length,
                                    (index) {
                                  final salesItem = dbprovider.salesDataList[index];
                                  return Container(
                                    height: 40,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      border: Border(
                                        left: BorderSide(color: Colors.grey.shade300, width: 1.0),
                                        right: BorderSide(color: Colors.grey.shade300, width: 1.0),
                                        bottom: BorderSide(color: Colors.grey.shade300, width: 1.0),
                                      ),
                                    ),
                                    child: Row(
                                      children: [
                                        // Product name
                                        Expanded(
                                          flex: 2,
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                            decoration: BoxDecoration(
                                              border: Border(
                                                right: BorderSide(
                                                  color: Colors.grey.shade300,
                                                  width: 1.0,
                                                ),
                                              ),
                                            ),
                                            child: Align(
                                              alignment: Alignment.centerLeft,
                                              child: Text(
                                                salesItem['productName'] ?? '',
                                                style: const TextStyle(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w600,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 1,
                                          child: Center(
                                            child: Text(
                                              salesItem['facilityQuantity'].toString(),
                                              style: const TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w900,
                                                color: Colors.black,
                                              ),
                                            ),
                                          ),
                                        ),Expanded(
                                          flex: 1,
                                          child: Center(
                                            child: Text(
                                              salesItem['normalQuantity'].toString(),
                                              style: const TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w900,
                                                color: Colors.black,
                                              ),
                                            ),
                                          ),
                                        ), Expanded(
                                          flex: 1,
                                          child: Container(
                                            child: Center(
                                              child: Text(
                                                (salesItem['totalAmount'] ?? 0.0).toStringAsFixed(2),

                                                style: const TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w900,
                                                    color: Colors.black
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),

                    ],
                  ),
                ),

                /// 5 gallon ..........
                sizedBoxHT15,
                Card(
                  elevation: 0,
                  margin: EdgeInsets.zero,
                  child: Column(
                    children: [
                      Container(
                        width: double.infinity,
                        color: const Color(0xFF0099CC),
                        padding: const EdgeInsets.symmetric(vertical: 12.0),
                        child: const Text(
                          '5 Gallon Bottle',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16.0,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),

                      // _buildDataRow('Total Loaded',
                      //     dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.totalLoadedCount.toString()),
                      //
                      // _buildDataRow('Total Sales',
                      //     dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.totalSalesCount.toString()),
                      //
                      // _buildDataRow('Balance',
                      //     dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.balance.toString()),

                      _buildDataRow(
                          'New Customer',
                          dbprovider.isLoadingDailyClosingRoute
                              ? 'Loading...'
                              : dbprovider.newCustomerCount.toString()),
                     _buildDataRow(
                          'New Agreement',
                          dbprovider.isLoadingDailyClosingRoute
                              ? 'Loading...'
                              : dbprovider.newAgreementCount.toString()),

                      _buildDataRow(
                          'Extra Agreement',
                          dbprovider.isLoadingDailyClosingRoute
                              ? 'Loading...'
                              : dbprovider.extraAgreementCount.toString()),
                      _buildDataRow(
                          'Deposit Bottles',
                          dbprovider.isLoadingDailyClosingRoute
                              ? 'Loading...'
                              : dbprovider.depositBottlesCount.toString()),
                      _buildDataRow(
                          'Canceled Foc Bottles',
                          dbprovider.isLoadingDailyClosingRoute
                              ? 'Loading...'
                              : dbprovider.cancelFocBottle.toString()),
                      _buildDataRow(
                          'Return Agreement',
                          dbprovider.isLoadingDailyClosingRoute
                              ? 'Loading...'
                              : dbprovider.returnAgreementCount.toString()),

                      _buildDataRow(
                          'Cancel Agreement',
                          dbprovider.isLoadingDailyClosingRoute
                              ? 'Loading...'
                              : dbprovider.cancelAgreementCount.toString()),

                      _buildDataRow(
                          'Loss Agreement',
                          dbprovider.isLoadingDailyClosingRoute
                              ? 'Loading...'
                              : dbprovider.lostAgreementCount.toString()),

                      _buildDataRow(
                          'Deposit Return',
                          dbprovider.isLoadingDailyClosingRoute
                              ? 'Loading...'
                              : dbprovider.totalDepositCount.toString()),

                      _buildDataRow(
                          'Short',
                          dbprovider.isLoadingDailyClosingRoute
                              ? 'Loading...'
                              : dbprovider.shortageCount.toString()),

                      _buildDataRow(
                          'Additional',
                          dbprovider.isLoadingDailyClosingRoute
                              ? 'Loading...'
                              : dbprovider.excessCount.toString()),

                      _buildDataRow(
                          'Damaged',
                          dbprovider.isLoadingDailyClosingRoute
                              ? 'Loading...'
                              : dbprovider.damagedCount.toString()),
                      //

                      // _buildDataRow('Empty',
                      //     dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.totalEmptybottleCount.toString()),
                    ],
                  ),
                )
              ]
              ),
            )
        )
      ],
    );
  }

  Widget _buildLoadSection(DbProviderForStoreOperator dbprovider) {
    List<int> visibleProductIndices = _getVisibleLoadProductIndices(dbprovider);
    int visibleProductCount = visibleProductIndices.length;

    double headerHeight = 50;
    double rowHeight = 40;
    double totalHeight = headerHeight + (visibleProductCount * rowHeight);

    return Container(
      height: totalHeight,
      child: Column(
        children: [
          // Header Row
          Container(
            height: headerHeight,
            child: Row(
              children: [
                // Fixed "Load" header
                Container(
                  width: 150,
                  color: const Color(0xFF0099CC),
                  child: const Center(
                    child: Text(
                      'Load',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16.0,
                      ),
                    ),
                  ),
                ),
                // Scrollable headers
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    controller: _loadHeaderScrollController,
                    child: Row(
                      children: [
                        // Dynamic headers
                        ...List.generate(
                          dbprovider.loadedTransfers.length > 0
                              ? dbprovider.loadedTransfers.length
                              : 1,
                              (index) => Container(
                            width: 80,
                            color: const Color(0xFF0099CC),
                            child: Center(
                              child: Text(
                                _getColumnHeader(index + 1),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14.0,
                                ),
                              ),
                            ),
                          ),
                        ),
                        // Fixed Total header
                        Container(
                          width: 80,
                          color: const Color(0xFF0099CC),
                          child: const Center(
                            child: Text(
                              'Total',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16.0,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Content
          Expanded(
            child: Row(
              children: [
                // Fixed product names column
                Container(
                  width: 150,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Column(
                    children: visibleProductIndices.map((index) {
                      return Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border(
                              bottom: BorderSide(
                                  color: Colors.grey.shade300, width: 1.0),
                            ),
                          ),
                          child: Padding(
                            padding:
                            const EdgeInsets.symmetric(horizontal: 8.0),
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                _getLoadProductName(index, dbprovider),
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                // Scrollable data columns
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    controller: _loadContentScrollController,
                    child: Row(
                      children: [
                        // Data columns
                        ...List.generate(
                          dbprovider.loadedTransfers.length > 0
                              ? dbprovider.loadedTransfers.length
                              : 1,
                              (columnIndex) => Container(
                            width: 80,
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey.shade300),
                            ),
                            child: Column(
                              children:
                              visibleProductIndices.map((productIndex) {
                                return Expanded(
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      border: Border(
                                        bottom: BorderSide(
                                            color: Colors.grey.shade300,
                                            width: 1.0),
                                      ),
                                    ),
                                    child: Center(
                                      child: Text(
                                        _getLoadColumnValue(productIndex,
                                            columnIndex, dbprovider)
                                            .toString(),
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                        ),
                        // Fixed Total column
                        Container(
                          width: 80,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey.shade300),
                          ),
                          child: Column(
                            children: visibleProductIndices.map((index) {
                              return Expanded(
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    border: Border(
                                      bottom: BorderSide(
                                          color: Colors.grey.shade300,
                                          width: 1.0),
                                    ),
                                  ),
                                  child: Center(
                                    child: Text(
                                      _getLoadTotalValue(index, dbprovider)
                                          .toString(),
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w900,
                                        color: Color(0xff2C3F9D),
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUnloadSection(DbProviderForStoreOperator dbprovider) {
    List<int> visibleProductIndices =
    _getVisibleUnloadProductIndices(dbprovider);
    int visibleProductCount = visibleProductIndices.length;

    double headerHeight = 50;
    double rowHeight = 40;
    double totalHeight = headerHeight + (visibleProductCount * rowHeight);

    return Container(
      height: totalHeight,
      child: Column(
        children: [
          // Header Row
          Container(
            height: headerHeight,
            child: Row(
              children: [
                // Fixed "Unload" header
                Container(
                  width: 150,
                  color: const Color(0xFF0099CC),
                  child: const Center(
                    child: Text(
                      'Unload',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16.0,
                      ),
                    ),
                  ),
                ),
                // Scrollable headers
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    controller: _unloadHeaderScrollController,
                    child: Row(
                      children: [
                        // Dynamic headers
                        ...List.generate(
                          dbprovider.unloadedTransfers.length > 0
                              ? dbprovider.unloadedTransfers.length
                              : 1,
                              (index) => Container(
                            width: 80,
                            color: const Color(0xFF0099CC),
                            child: Center(
                              child: Text(
                                _getColumnHeader(index + 1),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14.0,
                                ),
                              ),
                            ),
                          ),
                        ),
                        // Fixed Total header
                        Container(
                          width: 80,
                          color: const Color(0xFF0099CC),
                          child: const Center(
                            child: Text(
                              'Total',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16.0,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Content
          Expanded(
            child: Row(
              children: [
                Container(
                  width: 150,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Column(
                    children: visibleProductIndices.map((index) {
                      return Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border(
                              bottom: BorderSide(
                                  color: Colors.grey.shade300, width: 1.0),
                            ),
                          ),
                          child: Padding(
                            padding:
                            const EdgeInsets.symmetric(horizontal: 8.0),
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                _getUnloadProductName(index, dbprovider),
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                // Scrollable data columns
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    controller: _unloadContentScrollController,
                    child: Row(
                      children: [
                        // Data columns
                        ...List.generate(
                          dbprovider.unloadedTransfers.length > 0
                              ? dbprovider.unloadedTransfers.length
                              : 1,
                              (columnIndex) => Container(
                            width: 80,
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey.shade300),
                            ),
                            child: Column(
                              children:
                              visibleProductIndices.map((productIndex) {
                                return Expanded(
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      border: Border(
                                        bottom: BorderSide(
                                            color: Colors.grey.shade300,
                                            width: 1.0),
                                      ),
                                    ),
                                    child: Center(
                                      child: Text(
                                        _getUnloadColumnValue(productIndex,
                                            columnIndex, dbprovider)
                                            .toString(),
                                        style: const TextStyle(
                                          color: Colors.black,
                                          fontWeight: FontWeight.w600,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                        ),
                        // Fixed Total column
                        Container(
                          width: 80,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey.shade300),
                          ),
                          child: Column(
                            children: visibleProductIndices.map((index) {
                              return Expanded(
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    border: Border(
                                      bottom: BorderSide(
                                          color: Colors.grey.shade300,
                                          width: 1.0),
                                    ),
                                  ),
                                  child: Center(
                                    child: Text(
                                      _getUnloadTotalValue(index, dbprovider)
                                          .toString(),
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w900,
                                        color: Color(0xff2C3F9D),
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  bool _hasLoadData(DbProviderForStoreOperator dbprovider) {
    return dbprovider.loadedTransfers.isNotEmpty &&
        _getVisibleLoadProductIndices(dbprovider).isNotEmpty;
  }

  bool _hasUnloadData(DbProviderForStoreOperator dbprovider) {
    return dbprovider.unloadedTransfers.isNotEmpty &&
        _getVisibleUnloadProductIndices(dbprovider).isNotEmpty;
  }

  List<int> _getVisibleLoadProductIndices(
      DbProviderForStoreOperator dbprovider) {
    List<int> visibleIndices = [];
    int totalProductCount = _getLoadProductCount(dbprovider);

    for (int i = 0; i < totalProductCount; i++) {
      int totalValue = _getLoadTotalValue(i, dbprovider);
      if (totalValue > 0) {
        visibleIndices.add(i);
      }
    }

    return visibleIndices;
  }

  List<int> _getVisibleUnloadProductIndices(
      DbProviderForStoreOperator dbprovider) {
    List<int> visibleIndices = [];
    int totalProductCount = _getUnloadProductCount(dbprovider);

    for (int i = 0; i < totalProductCount; i++) {
      int totalValue = _getUnloadTotalValue(i, dbprovider);
      if (totalValue > 0) {
        visibleIndices.add(i);
      }
    }

    return visibleIndices;
  }

  int _getLoadProductCount(DbProviderForStoreOperator dbprovider) {
    return 2 +
        dbprovider.dailyProductSummaryList
            .length;
  }


  String _getLoadProductName(int index, DbProviderForStoreOperator dbprovider) {
    if (index == 0) {
      return "Filled Five Gallon Bottle";
    } else if (index == 1) {
      return "Empty Five Gallon Bottle";
    } else {
      int productIndex = index - 2;
      if (productIndex < dbprovider.dailyProductSummaryList.length) {
        return dbprovider.dailyProductSummaryList[productIndex].name;
      }
    }
    return "";
  }

  int _getUnloadProductCount(DbProviderForStoreOperator dbprovider) {
    return 2 +
        dbprovider.dailyProductSummaryList
            .length;
  }


  String _getUnloadProductName(
      int index, DbProviderForStoreOperator dbprovider) {
    if (index == 0) {
      return "Filled Five Gallon Bottle";
    } else if (index == 1) {
      return "Empty Five Gallon Bottle";
    } else {
      int productIndex = index - 2;
      if (productIndex < dbprovider.dailyProductSummaryList.length) {
        return dbprovider.dailyProductSummaryList[productIndex].name;
      }
    }
    return "";
  }

  String _getColumnHeader(int columnIndex) {
    switch (columnIndex) {
      case 1:
        return "1st";
      case 2:
        return "2nd";
      case 3:
        return "3rd";
      default:
        return "${columnIndex}th";
    }
  }

  int _getLoadColumnValue(int productIndex, int columnIndex,
      DbProviderForStoreOperator dbprovider) {
    if (productIndex == 0) {
      return dbprovider.getLoadedProductCount(
          "Filled Five Gallon Bottle", columnIndex);
    } else if (productIndex == 1) {
      return dbprovider.getLoadedProductCount(
          "Empty Five Gallon Bottle", columnIndex);
    } else {
      int listIndex = productIndex - 2;
      if (listIndex < dbprovider.dailyProductSummaryList.length) {
        String productName = dbprovider.dailyProductSummaryList[listIndex].name;
        return dbprovider.getLoadedProductCount(productName, columnIndex);
      }
    }
    return 0;
  }

  int _getLoadTotalValue(
      int productIndex, DbProviderForStoreOperator dbprovider) {
    if (productIndex == 0) {
      return dbprovider.getTotalProductCount(
          "Filled Five Gallon Bottle", "LOADED");
    } else if (productIndex == 1) {
      return dbprovider.getTotalProductCount(
          "Empty Five Gallon Bottle", "LOADED");
    } else {
      int listIndex = productIndex - 2;
      if (listIndex < dbprovider.dailyProductSummaryList.length) {
        return dbprovider.dailyProductSummaryList[listIndex].loaded;
      }
    }
    return 0;
  }

  int _getUnloadColumnValue(int productIndex, int columnIndex,
      DbProviderForStoreOperator dbprovider) {
    if (productIndex == 0) {
      return dbprovider.getUnloadedProductCount(
          "Filled Five Gallon Bottle", columnIndex);
    } else if (productIndex == 1) {
      return dbprovider.getUnloadedProductCount(
          "Empty Five Gallon Bottle", columnIndex);
    } else {
      int listIndex = productIndex - 2;
      if (listIndex < dbprovider.dailyProductSummaryList.length) {
        String productName = dbprovider.dailyProductSummaryList[listIndex].name;
        return dbprovider.getUnloadedProductCount(productName, columnIndex);
      }
    }
    return 0;
  }

  int _getUnloadTotalValue(
      int productIndex, DbProviderForStoreOperator dbprovider) {
    if (productIndex == 0) {
      return dbprovider.getTotalProductCount(
          "Filled Five Gallon Bottle", "UNLOADED");
    } else if (productIndex == 1) {
      return dbprovider.getTotalProductCount(
          "Empty Five Gallon Bottle", "UNLOADED");
    } else {
      int listIndex = productIndex - 2;
      if (listIndex < dbprovider.dailyProductSummaryList.length) {
        return dbprovider.dailyProductSummaryList[listIndex].unloaded;
      }
    }
    return 0;
  }

  Widget _buildDataRow(String label, String value) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(color: Colors.grey.shade300, width: 1.0),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Padding(
              padding:
              const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          Container(
            width: 1.0,
            height: 40.0,
            color: Colors.grey.shade300,
          ),
          Expanded(
            flex: 1,
            child: Padding(
              padding:
              const EdgeInsets.symmetric(vertical: 12.0, horizontal: 8.0),
              child: Text(
                value,
                textAlign: TextAlign.right,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}





class BottleTrackerTableExecutive extends StatefulWidget {
  const BottleTrackerTableExecutive({Key? key}) : super(key: key);

  @override
  _BottleTrackerTableExecutiveState createState() => _BottleTrackerTableExecutiveState();
}

class _BottleTrackerTableExecutiveState extends State<BottleTrackerTableExecutive> {
  late ScrollController _loadHeaderScrollController;
  late ScrollController _loadContentScrollController;

  late ScrollController _unloadHeaderScrollController;
  late ScrollController _unloadContentScrollController;

  bool _isScrolling = false;

  @override
  void initState() {
    super.initState();

    // Initialize Load scroll controllers
    _loadHeaderScrollController = ScrollController();
    _loadContentScrollController = ScrollController();

    // Initialize Unload scroll controllers
    _unloadHeaderScrollController = ScrollController();
    _unloadContentScrollController = ScrollController();

    // Sync Load header and content scrolling
    _loadHeaderScrollController.addListener(() {
      if (!_isScrolling && _loadContentScrollController.hasClients) {
        _isScrolling = true;
        _loadContentScrollController.jumpTo(_loadHeaderScrollController.offset);
        _isScrolling = false;
      }
    });

    _loadContentScrollController.addListener(() {
      if (!_isScrolling && _loadHeaderScrollController.hasClients) {
        _isScrolling = true;
        _loadHeaderScrollController.jumpTo(_loadContentScrollController.offset);
        _isScrolling = false;
      }
    });

    // Sync Unload header and content scrolling
    _unloadHeaderScrollController.addListener(() {
      if (!_isScrolling && _unloadContentScrollController.hasClients) {
        _isScrolling = true;
        _unloadContentScrollController.jumpTo(_unloadHeaderScrollController.offset);
        _isScrolling = false;
      }
    });

    _unloadContentScrollController.addListener(() {
      if (!_isScrolling && _unloadHeaderScrollController.hasClients) {
        _isScrolling = true;
        _unloadHeaderScrollController.jumpTo(_unloadContentScrollController.offset);
        _isScrolling = false;
      }
    });
  }

  @override
  void dispose() {
    _loadHeaderScrollController.dispose();
    _loadContentScrollController.dispose();
    _unloadHeaderScrollController.dispose();
    _unloadContentScrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dbprovider =
    Provider.of<DbProviderForStoreOperator>(context, listen: false);
    bool hasLoadData = _hasLoadData(dbprovider);
    bool hasUnloadData = _hasUnloadData(dbprovider);

    return Column(
      children: [
        Container(
            child: Card(
              color: whiteF7F7,
              elevation: 0,
              child: Column(children: [
                /// Load Section
                if (hasLoadData) ...[
                  _buildLoadSection(dbprovider),
                  sizedBoxHT15,
                ],

                /// Unload Section
                if (hasUnloadData) _buildUnloadSection(dbprovider),

                if (!hasLoadData && !hasUnloadData)
                  Container(
                    padding: EdgeInsets.all(20),
                    child: Text(
                      'No transfer data available',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey[600],
                      ),
                    ),
                  ),
                sizedBoxHT15,

                /// sale............
                Card(
                  elevation: 2,
                  margin: EdgeInsets.symmetric(vertical: 6),
                  child: Column(
                    children: [
                      // Header
                      Container(
                        child: Column(
                          children: [
                            Container(
                              height: 50,
                              child: Row(
                                children: [
                                  Expanded(
                                    flex: 2,
                                    child: Container(
                                      color: const Color(0xFF0099CC),
                                      child: const Center(
                                        child: Text(
                                          'Sale',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16.0,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 1,
                                    child: Container(
                                      color: const Color(0xFF0099CC),
                                      child: const Center(
                                        child: Text(
                                          'Facility',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16.0,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ), // Quantity header
                                  Expanded(
                                    flex: 1,
                                    child: Container(
                                      color: const Color(0xFF0099CC),
                                      child: const Center(
                                        child: Text(
                                          'Sale',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16.0,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ), // Quantity header
                                  Expanded(
                                    flex: 1,
                                    child: Container(
                                      color: const Color(0xFF0099CC),
                                      child: const Center(
                                        child: Text(
                                          'Price',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16.0,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // Data rows
                            dbprovider.salesDataList.isEmpty
                                ? Container(
                              height: 60,
                              child: Center(
                                child: Text(
                                  'No sales data available',
                                  style: TextStyle(
                                    color: Colors.grey.shade600,
                                    fontSize: 14.0,
                                  ),
                                ),
                              ),
                            )
                                : Column(
                              children: List.generate(
                                dbprovider.salesDataList.length,
                                    (index) {
                                  final salesItem = dbprovider.salesDataList[index];
                                  return Container(
                                    height: 40,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      border: Border(
                                        left: BorderSide(color: Colors.grey.shade300, width: 1.0),
                                        right: BorderSide(color: Colors.grey.shade300, width: 1.0),
                                        bottom: BorderSide(color: Colors.grey.shade300, width: 1.0),
                                      ),
                                    ),
                                    child: Row(
                                      children: [
                                        // Product name
                                        Expanded(
                                          flex: 2,
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                            decoration: BoxDecoration(
                                              border: Border(
                                                right: BorderSide(
                                                  color: Colors.grey.shade300,
                                                  width: 1.0,
                                                ),
                                              ),
                                            ),
                                            child: Align(
                                              alignment: Alignment.centerLeft,
                                              child: Text(
                                                salesItem['productName'] ?? '',
                                                style: const TextStyle(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w600,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 1,
                                          child: Center(
                                            child: Text(
                                              salesItem['facilityQuantity'].toString(),
                                              style: const TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w900,
                                                color: Colors.black,
                                              ),
                                            ),
                                          ),
                                        ),Expanded(
                                          flex: 1,
                                          child: Center(
                                            child: Text(
                                              salesItem['normalQuantity'].toString(),
                                              style: const TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w900,
                                                color: Colors.black,
                                              ),
                                            ),
                                          ),
                                        ), Expanded(
                                          flex: 1,
                                          child: Container(
                                            child: Center(
                                              child: Text(
                                                (salesItem['totalAmount'] ?? 0.0).toStringAsFixed(2),

                                                style: const TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w900,
                                                    color: Colors.black
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),

                    ],
                  ),
                ),

                /// 5 gallon ..........
                sizedBoxHT15,
                Card(
                  elevation: 0,
                  margin: EdgeInsets.zero,
                  child: Column(
                    children: [
                      Container(
                        width: double.infinity,
                        color: const Color(0xFF0099CC),
                        padding: const EdgeInsets.symmetric(vertical: 12.0),
                        child: const Text(
                          '5 Gallon Bottle',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16.0,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),

                      // _buildDataRow('Total Loaded',
                      //     dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.totalLoadedCount.toString()),
                      //
                      // _buildDataRow('Total Sales',
                      //     dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.totalSalesCount.toString()),
                      //
                      // _buildDataRow('Balance',
                      //     dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.balance.toString()),

                      _buildDataRow(
                          'New Customer',
                          dbprovider.isLoadingDailyClosingRoute
                              ? 'Loading...'
                              : dbprovider.newCustomerCount.toString()),

                      _buildDataRow(
                          'New Agreement',
                          dbprovider.isLoadingDailyClosingRoute
                              ? 'Loading...'
                              : dbprovider.newAgreementCount.toString()),

                      // _buildDataRow(
                      //     'Extra Agreement',
                      //     dbprovider.isLoadingDailyClosingRoute
                      //         ? 'Loading...'
                      //         : dbprovider.extraAgreementCount.toString()),
                      //
                      // _buildDataRow(
                      //     'Return Agreement',
                      //     dbprovider.isLoadingDailyClosingRoute
                      //         ? 'Loading...'
                      //         : dbprovider.returnAgreementCount.toString()),
                      //
                      // _buildDataRow(
                      //     'Cancel Agreement',
                      //     dbprovider.isLoadingDailyClosingRoute
                      //         ? 'Loading...'
                      //         : dbprovider.cancelAgreementCount.toString()),
                      //
                      // _buildDataRow(
                      //     'Loss Agreement',
                      //     dbprovider.isLoadingDailyClosingRoute
                      //         ? 'Loading...'
                      //         : dbprovider.lostAgreementCount.toString()),
                      _buildDataRow(
                          'Deposit Bottles',
                          dbprovider.isLoadingDailyClosingRoute
                              ? 'Loading...'
                              : dbprovider.depositBottlesCount.toString()),
                      _buildDataRow(
                          'Short',
                          dbprovider.isLoadingDailyClosingRoute
                              ? 'Loading...'
                              : dbprovider.shortageCount.toString()),

                      _buildDataRow(
                          'Additional',
                          dbprovider.isLoadingDailyClosingRoute
                              ? 'Loading...'
                              : dbprovider.excessCount.toString()),

                      _buildDataRow(
                          'Damaged',
                          dbprovider.isLoadingDailyClosingRoute
                              ? 'Loading...'
                              : dbprovider.damagedCount.toString()),
                      //

                      // _buildDataRow('Empty',
                      //     dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.totalEmptybottleCount.toString()),
                    ],
                  ),
                )
              ]
              ),
            )
        )
      ],
    );
  }

  Widget _buildLoadSection(DbProviderForStoreOperator dbprovider) {
    List<int> visibleProductIndices = _getVisibleLoadProductIndices(dbprovider);
    int visibleProductCount = visibleProductIndices.length;

    double headerHeight = 50;
    double rowHeight = 40;
    double totalHeight = headerHeight + (visibleProductCount * rowHeight);

    return Container(
      height: totalHeight,
      child: Column(
        children: [
          // Header Row
          Container(
            height: headerHeight,
            child: Row(
              children: [
                // Fixed "Load" header
                Container(
                  width: 150,
                  color: const Color(0xFF0099CC),
                  child: const Center(
                    child: Text(
                      'Load',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16.0,
                      ),
                    ),
                  ),
                ),
                // Scrollable headers
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    controller: _loadHeaderScrollController,
                    child: Row(
                      children: [
                        // Dynamic headers
                        ...List.generate(
                          dbprovider.loadedTransfers.length > 0
                              ? dbprovider.loadedTransfers.length
                              : 1,
                              (index) => Container(
                            width: 80,
                            color: const Color(0xFF0099CC),
                            child: Center(
                              child: Text(
                                _getColumnHeader(index + 1),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14.0,
                                ),
                              ),
                            ),
                          ),
                        ),
                        // Fixed Total header
                        Container(
                          width: 80,
                          color: const Color(0xFF0099CC),
                          child: const Center(
                            child: Text(
                              'Total',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16.0,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Content
          Expanded(
            child: Row(
              children: [
                // Fixed product names column
                Container(
                  width: 150,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Column(
                    children: visibleProductIndices.map((index) {
                      return Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border(
                              bottom: BorderSide(
                                  color: Colors.grey.shade300, width: 1.0),
                            ),
                          ),
                          child: Padding(
                            padding:
                            const EdgeInsets.symmetric(horizontal: 8.0),
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                _getLoadProductName(index, dbprovider),
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                // Scrollable data columns
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    controller: _loadContentScrollController,
                    child: Row(
                      children: [
                        // Data columns
                        ...List.generate(
                          dbprovider.loadedTransfers.length > 0
                              ? dbprovider.loadedTransfers.length
                              : 1,
                              (columnIndex) => Container(
                            width: 80,
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey.shade300),
                            ),
                            child: Column(
                              children:
                              visibleProductIndices.map((productIndex) {
                                return Expanded(
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      border: Border(
                                        bottom: BorderSide(
                                            color: Colors.grey.shade300,
                                            width: 1.0),
                                      ),
                                    ),
                                    child: Center(
                                      child: Text(
                                        _getLoadColumnValue(productIndex,
                                            columnIndex, dbprovider)
                                            .toString(),
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                        ),
                        // Fixed Total column
                        Container(
                          width: 80,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey.shade300),
                          ),
                          child: Column(
                            children: visibleProductIndices.map((index) {
                              return Expanded(
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    border: Border(
                                      bottom: BorderSide(
                                          color: Colors.grey.shade300,
                                          width: 1.0),
                                    ),
                                  ),
                                  child: Center(
                                    child: Text(
                                      _getLoadTotalValue(index, dbprovider)
                                          .toString(),
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w900,
                                        color: Color(0xff2C3F9D),
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUnloadSection(DbProviderForStoreOperator dbprovider) {
    List<int> visibleProductIndices =
    _getVisibleUnloadProductIndices(dbprovider);
    int visibleProductCount = visibleProductIndices.length;

    double headerHeight = 50;
    double rowHeight = 40;
    double totalHeight = headerHeight + (visibleProductCount * rowHeight);

    return Container(
      height: totalHeight,
      child: Column(
        children: [
          // Header Row
          Container(
            height: headerHeight,
            child: Row(
              children: [
                // Fixed "Unload" header
                Container(
                  width: 150,
                  color: const Color(0xFF0099CC),
                  child: const Center(
                    child: Text(
                      'Unload',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16.0,
                      ),
                    ),
                  ),
                ),
                // Scrollable headers
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    controller: _unloadHeaderScrollController,
                    child: Row(
                      children: [
                        // Dynamic headers
                        ...List.generate(
                          dbprovider.unloadedTransfers.length > 0
                              ? dbprovider.unloadedTransfers.length
                              : 1,
                              (index) => Container(
                            width: 80,
                            color: const Color(0xFF0099CC),
                            child: Center(
                              child: Text(
                                _getColumnHeader(index + 1),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14.0,
                                ),
                              ),
                            ),
                          ),
                        ),
                        // Fixed Total header
                        Container(
                          width: 80,
                          color: const Color(0xFF0099CC),
                          child: const Center(
                            child: Text(
                              'Total',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16.0,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Content
          Expanded(
            child: Row(
              children: [
                Container(
                  width: 150,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Column(
                    children: visibleProductIndices.map((index) {
                      return Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border(
                              bottom: BorderSide(
                                  color: Colors.grey.shade300, width: 1.0),
                            ),
                          ),
                          child: Padding(
                            padding:
                            const EdgeInsets.symmetric(horizontal: 8.0),
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                _getUnloadProductName(index, dbprovider),
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                // Scrollable data columns
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    controller: _unloadContentScrollController,
                    child: Row(
                      children: [
                        // Data columns
                        ...List.generate(
                          dbprovider.unloadedTransfers.length > 0
                              ? dbprovider.unloadedTransfers.length
                              : 1,
                              (columnIndex) => Container(
                            width: 80,
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey.shade300),
                            ),
                            child: Column(
                              children:
                              visibleProductIndices.map((productIndex) {
                                return Expanded(
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      border: Border(
                                        bottom: BorderSide(
                                            color: Colors.grey.shade300,
                                            width: 1.0),
                                      ),
                                    ),
                                    child: Center(
                                      child: Text(
                                        _getUnloadColumnValue(productIndex,
                                            columnIndex, dbprovider)
                                            .toString(),
                                        style: const TextStyle(
                                          color: Colors.black,
                                          fontWeight: FontWeight.w600,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                        ),
                        // Fixed Total column
                        Container(
                          width: 80,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey.shade300),
                          ),
                          child: Column(
                            children: visibleProductIndices.map((index) {
                              return Expanded(
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    border: Border(
                                      bottom: BorderSide(
                                          color: Colors.grey.shade300,
                                          width: 1.0),
                                    ),
                                  ),
                                  child: Center(
                                    child: Text(
                                      _getUnloadTotalValue(index, dbprovider)
                                          .toString(),
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w900,
                                        color: Color(0xff2C3F9D),
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  bool _hasLoadData(DbProviderForStoreOperator dbprovider) {
    return dbprovider.loadedTransfers.isNotEmpty &&
        _getVisibleLoadProductIndices(dbprovider).isNotEmpty;
  }

  bool _hasUnloadData(DbProviderForStoreOperator dbprovider) {
    return dbprovider.unloadedTransfers.isNotEmpty &&
        _getVisibleUnloadProductIndices(dbprovider).isNotEmpty;
  }

  List<int> _getVisibleLoadProductIndices(
      DbProviderForStoreOperator dbprovider) {
    List<int> visibleIndices = [];
    int totalProductCount = _getLoadProductCount(dbprovider);

    for (int i = 0; i < totalProductCount; i++) {
      int totalValue = _getLoadTotalValue(i, dbprovider);
      if (totalValue > 0) {
        visibleIndices.add(i);
      }
    }

    return visibleIndices;
  }

  List<int> _getVisibleUnloadProductIndices(
      DbProviderForStoreOperator dbprovider) {
    List<int> visibleIndices = [];
    int totalProductCount = _getUnloadProductCount(dbprovider);

    for (int i = 0; i < totalProductCount; i++) {
      int totalValue = _getUnloadTotalValue(i, dbprovider);
      if (totalValue > 0) {
        visibleIndices.add(i);
      }
    }

    return visibleIndices;
  }

  int _getLoadProductCount(DbProviderForStoreOperator dbprovider) {
    return 2 +
        dbprovider.dailyProductSummaryList
            .length;
  }


  String _getLoadProductName(int index, DbProviderForStoreOperator dbprovider) {
    if (index == 0) {
      return "Filled Five Gallon Bottle";
    } else if (index == 1) {
      return "Empty Five Gallon Bottle";
    } else {
      int productIndex = index - 2;
      if (productIndex < dbprovider.dailyProductSummaryList.length) {
        return dbprovider.dailyProductSummaryList[productIndex].name;
      }
    }
    return "";
  }

  int _getUnloadProductCount(DbProviderForStoreOperator dbprovider) {
    return 2 +
        dbprovider.dailyProductSummaryList
            .length;
  }


  String _getUnloadProductName(
      int index, DbProviderForStoreOperator dbprovider) {
    if (index == 0) {
      return "Filled Five Gallon Bottle";
    } else if (index == 1) {
      return "Empty Five Gallon Bottle";
    } else {
      int productIndex = index - 2;
      if (productIndex < dbprovider.dailyProductSummaryList.length) {
        return dbprovider.dailyProductSummaryList[productIndex].name;
      }
    }
    return "";
  }

  String _getColumnHeader(int columnIndex) {
    switch (columnIndex) {
      case 1:
        return "1st";
      case 2:
        return "2nd";
      case 3:
        return "3rd";
      default:
        return "${columnIndex}th";
    }
  }

  int _getLoadColumnValue(int productIndex, int columnIndex,
      DbProviderForStoreOperator dbprovider) {
    if (productIndex == 0) {
      return dbprovider.getLoadedProductCount(
          "Filled Five Gallon Bottle", columnIndex);
    } else if (productIndex == 1) {
      return dbprovider.getLoadedProductCount(
          "Empty Five Gallon Bottle", columnIndex);
    } else {
      int listIndex = productIndex - 2;
      if (listIndex < dbprovider.dailyProductSummaryList.length) {
        String productName = dbprovider.dailyProductSummaryList[listIndex].name;
        return dbprovider.getLoadedProductCount(productName, columnIndex);
      }
    }
    return 0;
  }

  int _getLoadTotalValue(
      int productIndex, DbProviderForStoreOperator dbprovider) {
    if (productIndex == 0) {
      return dbprovider.getTotalProductCount(
          "Filled Five Gallon Bottle", "LOADED");
    } else if (productIndex == 1) {
      return dbprovider.getTotalProductCount(
          "Empty Five Gallon Bottle", "LOADED");
    } else {
      int listIndex = productIndex - 2;
      if (listIndex < dbprovider.dailyProductSummaryList.length) {
        return dbprovider.dailyProductSummaryList[listIndex].loaded;
      }
    }
    return 0;
  }

  int _getUnloadColumnValue(int productIndex, int columnIndex,
      DbProviderForStoreOperator dbprovider) {
    if (productIndex == 0) {
      return dbprovider.getUnloadedProductCount(
          "Filled Five Gallon Bottle", columnIndex);
    } else if (productIndex == 1) {
      return dbprovider.getUnloadedProductCount(
          "Empty Five Gallon Bottle", columnIndex);
    } else {
      int listIndex = productIndex - 2;
      if (listIndex < dbprovider.dailyProductSummaryList.length) {
        String productName = dbprovider.dailyProductSummaryList[listIndex].name;
        return dbprovider.getUnloadedProductCount(productName, columnIndex);
      }
    }
    return 0;
  }

  int _getUnloadTotalValue(
      int productIndex, DbProviderForStoreOperator dbprovider) {
    if (productIndex == 0) {
      return dbprovider.getTotalProductCount(
          "Filled Five Gallon Bottle", "UNLOADED");
    } else if (productIndex == 1) {
      return dbprovider.getTotalProductCount(
          "Empty Five Gallon Bottle", "UNLOADED");
    } else {
      int listIndex = productIndex - 2;
      if (listIndex < dbprovider.dailyProductSummaryList.length) {
        return dbprovider.dailyProductSummaryList[listIndex].unloaded;
      }
    }
    return 0;
  }

  Widget _buildDataRow(String label, String value) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(color: Colors.grey.shade300, width: 1.0),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Padding(
              padding:
              const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          Container(
            width: 1.0,
            height: 40.0,
            color: Colors.grey.shade300,
          ),
          Expanded(
            flex: 1,
            child: Padding(
              padding:
              const EdgeInsets.symmetric(vertical: 12.0, horizontal: 8.0),
              child: Text(
                value,
                textAlign: TextAlign.right,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}