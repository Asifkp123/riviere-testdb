import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../Provider/DbProviderForStoreOperator.dart';

class BottleTrackerTable extends StatelessWidget {
  const BottleTrackerTable({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final dbprovider = Provider.of<DbProviderForStoreOperator>(context, listen: false);
    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      child: Column(
        children: [
          // 5 Gallon Bottle Header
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


          // _buildDataRow('Total Loaded', dbprovider.totalLoadedCount.toString()),
          // _buildDataRow('Total Sales', dbprovider.totalSalesCount.toString()),
          // _buildDataRow('Damaged',dbprovider.damagedCount.toString() ),
          // _buildDataRow('Balance', dbprovider.balance.toString()),
          // _buildDataRow('New Agreement', dbprovider.newAgreementCount.toString()),
          // _buildDataRow('Extra Agreement', dbprovider.extraAgreementCount.toString()),
          // _buildDataRow('Return Agreement', dbprovider.returnAgreementCount.toString()),
          // _buildDataRow('Cancel Agreement', dbprovider.cancelAgreementCount.toString()),
          // _buildDataRow('Loss Agreement', dbprovider.lostAgreementCount.toString()),
          // _buildDataRow('Short', dbprovider.shortageCount.toString()),
          // _buildDataRow('Add',  dbprovider.excessCount.toString()),
          // _buildDataRow('Empty', dbprovider.totalEmptybottleCount.toString()),


          _buildDataRow('Total Loaded',
              dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.totalLoadedCount.toString()),

          _buildDataRow('Total Sales',
              dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.totalSalesCount.toString()),

          _buildDataRow('Damaged',
              dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.damagedCount.toString()),

          _buildDataRow('Balance',
              dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.balance.toString()),

          _buildDataRow('New Agreement',
              dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.newAgreementCount.toString()),

          _buildDataRow('Extra Agreement',
              dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.extraAgreementCount.toString()),

          _buildDataRow('Return Agreement',
              dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.returnAgreementCount.toString()),

          _buildDataRow('Cancel Agreement',
              dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.cancelAgreementCount.toString()),

          _buildDataRow('Loss Agreement',
              dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.lostAgreementCount.toString()),

          _buildDataRow('Short',
              dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.shortageCount.toString()),

          _buildDataRow('Add',
              dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.excessCount.toString()),

          _buildDataRow('Empty',
              dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.totalEmptybottleCount.toString()),




      dbprovider.dailyProductSummaryList.isEmpty
          ? SizedBox(height: 10)
          : Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Accessory Header
          Container(
            color: const Color(0xFF0099CC),
            child: Row(
              children: const [
                Expanded(
                  flex: 2,
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 8.0),
                    child: Text(
                      'Accessories',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 8.0),
                    child: Text(
                      'Issued',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 8.0),
                    child: Text(
                      'Return',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Accessory Rows
          ...dbprovider.dailyProductSummaryList.map((item) {
            return _buildAccessoryRow(
              item.name,
              item.loaded.toString(),
              item.unloaded.toString(),
            );
          }).toList(),
        ],
      ),

          // // Accessory Header
          // Container(
          //   color: const Color(0xFF0099CC),
          //   child: Row(
          //     children: const [
          //       Expanded(
          //         flex: 2,
          //         child: Padding(
          //           padding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 8.0),
          //           child: Text(
          //             'Accessories',
          //             style: TextStyle(
          //               color: Colors.white,
          //               fontWeight: FontWeight.bold,
          //             ),
          //             textAlign: TextAlign.center,
          //           ),
          //         ),
          //       ),
          //       Expanded(
          //         child: Padding(
          //           padding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 8.0),
          //           child: Text(
          //             'Issued',
          //             style: TextStyle(
          //               color: Colors.white,
          //               fontWeight: FontWeight.bold,
          //             ),
          //             textAlign: TextAlign.center,
          //           ),
          //         ),
          //       ),
          //       Expanded(
          //         child: Padding(
          //           padding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 8.0),
          //           child: Text(
          //             'Return',
          //             style: TextStyle(
          //               color: Colors.white,
          //               fontWeight: FontWeight.bold,
          //             ),
          //             textAlign: TextAlign.center,
          //           ),
          //         ),
          //       ),
          //     ],
          //   ),
          // ),
          //
          // // Accessory rows
          // Column(
          //   crossAxisAlignment: CrossAxisAlignment.start,
          //   children: dbprovider.dailyProductSummaryList.map((item) {
          //     return _buildAccessoryRow(
          //       item.name,
          //       item.loaded.toString(),
          //       item.unloaded.toString(),
          //     );
          //   }).toList(),
          // )

        ],
      ),
    );
  }

  // Helper method for bottle data rows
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
              padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
              child: Text(
                label,
                style: const TextStyle(
                  fontWeight: FontWeight.normal,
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
              padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 8.0),
              child: Text(
                value,
                textAlign: TextAlign.right,
                style: const TextStyle(
                  fontWeight: FontWeight.normal,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Helper method for accessory rows
  Widget _buildAccessoryRow(String accessory, String issued, String returned) {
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
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
              child: Text(
                accessory,
                style: const TextStyle(
                  fontWeight: FontWeight.normal,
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
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 8.0),
              child: Text(
                issued,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.normal,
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
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 8.0),
              child: Text(
                returned,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.normal,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}