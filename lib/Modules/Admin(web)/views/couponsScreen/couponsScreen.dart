import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/views/couponsScreen/rearrangeCouponsScreen.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class CouponsScreen extends StatefulWidget {
  const CouponsScreen({super.key});

  @override
  State<CouponsScreen> createState() => _CouponsScreenState();
}

class _CouponsScreenState extends State<CouponsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<AdminProvider>(context, listen: false).fetchAdminCoupons();
    });
  }

  List<String> allColumns = [
    'Coupon Books',
    'Sold',
    'Allocated To Route',
    'Allocated To Cashier',
    'Available',
    'Total'
  ];
  List<List<String>> allRows = [
    ['Coupon 375 AED', '500', '200', '300', '1000', '2000'],
    ['Coupon 320 AED', '500', '200', '300', '1000', '2000'],
    ['Coupon 160 AED', '500', '200', '300', '1000', '2000'],
    ['Coupon 65 AED', '500', '200', '300', '1000', '2000'],
  ];
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenProviderForAdmin>(context);
    final adminProvider = Provider.of<AdminProvider>(context);
    final coupons = adminProvider.adminCouponsList;
    final Map<String, List<Map<String, dynamic>>> groupedCoupons = {};
    for (final coupon in coupons) {
      final region = (coupon['REGION'] ?? 'Unknown Region').toString();
      groupedCoupons.putIfAbsent(region, () => []);
      groupedCoupons[region]!.add(coupon);
    }
    final groupedEntries = groupedCoupons.entries.toList();
    return Column(
      children: [
        Container(
          padding: EdgeInsets.symmetric(vertical: 12, horizontal: 8),
          decoration: BoxDecoration(
            color: whiteFFFF,
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.1),
                spreadRadius: 1,
                blurRadius: 2,
                offset: const Offset(0, 4), // changes position of shadow
              ),
            ],
          ),
          child: Row(
            children: [
              Text_Widget(
                text: "Coupons",
                fontSize: 22,
                fontweight: wt500,
              ),
              Spacer(),
              Container(
                width: 200,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.all(
                    Radius.circular(30.0),
                  ),
                  // color: whiteFFFF,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.5),
                      spreadRadius: 1,
                      blurRadius: 2,
                      offset: const Offset(0, 1), // changes position of shadow
                    ),
                  ],
                ),
                child: const TextField(
                  decoration: InputDecoration(
                    fillColor: whiteFFFF,
                    filled: true,
                    hintText: 'Search Here...',
                    prefixIcon: Padding(
                      padding: EdgeInsets.only(left: 10.0),
                      child: Icon(Icons.search),
                    ),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: grey5454),
                      borderRadius: BorderRadius.all(
                        Radius.circular(30.0),
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: grey5454),
                      borderRadius: BorderRadius.all(
                        Radius.circular(30.0),
                      ),
                    ),
                    disabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: grey5454),
                      borderRadius: BorderRadius.all(
                        Radius.circular(30.0),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(30.0)),
                    ),
                  ),
                ),
              ),
              // sizedBoxWT15,
              // PrimaryButton_Widget(
              //   text: 'Cleanup Stock Coupons',
              //   fontSize: 16,
              //   fontweight: wt500,
              //   onPressed: () async {
              //     final confirm = await showDialog<bool>(
              //       context: context,
              //       builder: (_) => AlertDialog(
              //         title: const Text('Cleanup Orphaned Coupons'),
              //         content: const Text(
              //             'This will search all STOCKS[PRODUCTS] subcollections and remove any coupon products that no longer exist in the COUPONS collection. Continue?'),
              //         actions: [
              //           TextButton(
              //             onPressed: () => Navigator.pop(context, false),
              //             child: const Text('Cancel'),
              //           ),
              //           TextButton(
              //             onPressed: () => Navigator.pop(context, true),
              //             child: const Text('Run Cleanup',
              //                 style: TextStyle(color: Colors.red)),
              //           ),
              //         ],
              //       ),
              //     );
              //     if (confirm == true) {
              //       ScaffoldMessenger.of(context).showSnackBar(
              //         const SnackBar(
              //             content: Text(
              //                 'Starting cleanup loop in background... Check console for logs.')),
              //       );
              //       await adminProvider.cleanupOrphanedStockCoupons();
              //       if (context.mounted) {
              //         ScaffoldMessenger.of(context).showSnackBar(
              //           const SnackBar(
              //               content: Text('Cleanup completed successfully!')),
              //         );
              //       }
              //     }
              //   },
              //   height: 50,
              // ),
              sizedBoxWT15,
              SecondaryButton_Widget(
                text: adminProvider.isImportingLegacyBooks
                    ? 'Importing Books...'
                    : 'Import Sold Books (Excel)',
                fontSize: 16,
                height: 50,
                onPressed: adminProvider.isImportingLegacyBooks
                    ? () {}
                    : () =>
                        adminProvider.importLegacySoldCouponBooksExcel(context),
              ),
              sizedBoxWT15,
              if (adminProvider.canAdd('coupons'))
                PrimaryButton_Widget(
                  text: 'Add Coupon',
                  fontSize: 19,
                  fontweight: wt500,
                  onPressed: () {
                    adminProvider.clearCoupon();
                    provider.showAddCouponScreen();
                  },
                  height: 50,
                )
            ],
          ),
        ),
        // sizedBoxHT10,
        // Container(
        //   padding: EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        //   decoration: BoxDecoration(
        //     color: whiteFFFF,
        //     boxShadow: [
        //       BoxShadow(
        //         color: Colors.grey.withOpacity(0.1),
        //         spreadRadius: 1,
        //         blurRadius: 2,
        //         offset: const Offset(0, 4), // changes position of shadow
        //       ),
        //     ],
        //   ),
        //   child: Row(
        //     mainAxisAlignment: MainAxisAlignment.start,
        //     children: [TabButtons()],
        //   ),
        // ),
        sizedBoxHT15,
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: adminProvider.isLoadingAdminCoupons
                ? const Center(
                    child: CircularProgressIndicator(),
                  )
                : groupedEntries.isEmpty
                    ? Center(
                        child: Text_Widget(
                          text: 'No coupons found',
                          fontSize: 16,
                          fontweight: wt500,
                          color: grey5454,
                        ),
                      )
                    : ListView.builder(
                        itemCount: groupedEntries.length,
                        itemBuilder: (context, regionIndex) {
                          final regionName = groupedEntries[regionIndex].key;
                          final regionCoupons =
                              groupedEntries[regionIndex].value;

                          // Sort coupons strictly according to index
                          regionCoupons.sort((a, b) {
                            final rawA = a['INDEX'];
                            final rawB = b['INDEX'];
                            final idxA = rawA is num
                                ? rawA.toInt()
                                : (rawA is String
                                    ? int.tryParse(rawA) ?? 999
                                    : 999);
                            final idxB = rawB is num
                                ? rawB.toInt()
                                : (rawB is String
                                    ? int.tryParse(rawB) ?? 999
                                    : 999);
                            return idxA.compareTo(idxB);
                          });

                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding:
                                    const EdgeInsets.only(bottom: 8, top: 6),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text_Widget(
                                      text: regionName,
                                      fontSize: 18,
                                      fontweight: wt600,
                                      color: black1111,
                                    ),
                                    InkWell(
                                      onTap: () {
                                        adminProvider.initRearrangeCoupons(
                                          regionName,
                                          regionCoupons,
                                        );
                                        callNext(
                                          const RearrangeCouponsScreen(),
                                          context,
                                        );
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 12, vertical: 6),
                                        decoration: BoxDecoration(
                                          color: blue3F9D.withOpacity(0.08),
                                          borderRadius:
                                              BorderRadius.circular(20),
                                          border: Border.all(
                                              color: blue3F9D.withOpacity(0.3)),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            const Icon(Icons.swap_vert,
                                                size: 16, color: blue3F9D),
                                            const SizedBox(width: 6),
                                            Text_Widget(
                                              text: "Rearrange Order",
                                              fontSize: 13,
                                              fontweight: wt500,
                                              color: blue3F9D,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: 210,
                                child: ListView.separated(
                                  scrollDirection: Axis.horizontal,
                                  itemCount: regionCoupons.length,
                                  separatorBuilder: (_, __) =>
                                      const SizedBox(width: 12),
                                  itemBuilder: (context, index) {
                                    final coupon = regionCoupons[index];
                                    final imageUrl =
                                        (coupon['COUPON_IMAGE'] ?? '')
                                            .toString();
                                    final name =
                                        (coupon['NAME'] ?? '').toString();
                                    final series =
                                        (coupon['SERIAL_NUMBER'] ?? '')
                                            .toString();
                                    final leafCount =
                                        (coupon['LEAF_COUNT'] ?? 0).toString();
                                    final symbol =
                                        (coupon['SYMBOL'] ?? 'AED').toString();
                                    final couponPrice =
                                        (coupon['COUPON_PRICE'] ?? 0)
                                            .toString();
                                    final docId =
                                        (coupon['DOC_ID'] ?? '').toString();
                                    final itemCode =
                                        (coupon['ITEM_CODE'] ?? '').toString();

                                    return SizedBox(
                                      width: 250,
                                      child: Stack(
                                        children: [
                                          Container(
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(15),
                                              color: whiteFFFF,
                                              boxShadow: [
                                                BoxShadow(
                                                  color: Colors.grey
                                                      .withOpacity(0.12),
                                                  spreadRadius: 1,
                                                  blurRadius: 3,
                                                  offset: const Offset(0, 2),
                                                ),
                                              ],
                                            ),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Expanded(
                                                  child: ClipRRect(
                                                    borderRadius:
                                                        const BorderRadius
                                                            .vertical(
                                                      top: Radius.circular(15),
                                                    ),
                                                    child: imageUrl.isNotEmpty
                                                        ? Image.network(
                                                            imageUrl.replaceAll('https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/', ''),
                                                            width:
                                                                double.infinity,
                                                            fit: BoxFit.cover,
                                                            loadingBuilder:
                                                                (context, child,
                                                                    progress) {
                                                              if (progress ==
                                                                  null)
                                                                return child;
                                                              return Container(
                                                                color:
                                                                    whiteF5F5,
                                                                alignment:
                                                                    Alignment
                                                                        .center,
                                                                child: const CircularProgressIndicator(
                                                                    strokeWidth:
                                                                        2),
                                                              );
                                                            },
                                                            errorBuilder: (context,
                                                                    error,
                                                                    stackTrace) =>
                                                                Container(
                                                              color: whiteF5F5,
                                                              alignment:
                                                                  Alignment
                                                                      .center,
                                                              child: const Icon(
                                                                  Icons
                                                                      .image_not_supported,
                                                                  color:
                                                                      grey5454),
                                                            ),
                                                          )
                                                        : Container(
                                                            color: whiteF5F5,
                                                            alignment: Alignment
                                                                .center,
                                                            child: const Icon(
                                                              Icons.image,
                                                              color: grey5454,
                                                            ),
                                                          ),
                                                  ),
                                                ),
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.all(8.0),
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        name.isEmpty
                                                            ? 'Unnamed Coupon'
                                                            : name,
                                                        maxLines: 1,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        style: const TextStyle(
                                                          fontSize: 14,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          color: black1111,
                                                        ),
                                                      ),
                                                      if (series.isNotEmpty)
                                                        Text(
                                                          'Serial: $series',
                                                          maxLines: 1,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                          style:
                                                              const TextStyle(
                                                            fontSize: 12,
                                                            color: grey5454,
                                                          ),
                                                        ),
                                                      if (itemCode.isNotEmpty)
                                                        Text(
                                                          'Item Code: $itemCode',
                                                          maxLines: 1,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                          style:
                                                              const TextStyle(
                                                            fontSize: 12,
                                                            color: grey5454,
                                                          ),
                                                        ),
                                                      Text(
                                                        'Leaf: $leafCount  $symbol $couponPrice',
                                                        maxLines: 1,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        style: const TextStyle(
                                                          fontSize: 12,
                                                          color: grey5454,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Positioned(
                                            bottom: 8,
                                            right: 8,
                                            child: Column(
                                              children: [
                                                if (adminProvider
                                                    .canEdit('coupons'))
                                                  Container(
                                                    decoration: BoxDecoration(
                                                      color: whiteFFFF,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              20),
                                                      boxShadow: [
                                                        BoxShadow(
                                                          color: Colors.black
                                                              .withOpacity(
                                                                  0.08),
                                                          blurRadius: 4,
                                                          offset: const Offset(
                                                              0, 1),
                                                        ),
                                                      ],
                                                    ),
                                                    child: IconButton(
                                                      iconSize: 16,
                                                      padding:
                                                          const EdgeInsets.all(
                                                              8),
                                                      constraints:
                                                          const BoxConstraints(
                                                        minWidth: 36,
                                                        minHeight: 36,
                                                      ),
                                                      visualDensity:
                                                          const VisualDensity(
                                                        horizontal: -2,
                                                        vertical: -2,
                                                      ),
                                                      icon: const Icon(
                                                        Icons.edit_outlined,
                                                        color: black1111,
                                                      ),
                                                      tooltip: 'Edit',
                                                      onPressed: () {
                                                        adminProvider
                                                            .startCouponEdit(
                                                                coupon);
                                                        provider
                                                            .showAddCouponScreen();
                                                      },
                                                    ),
                                                  ),
                                                const SizedBox(height: 4),
                                                if (adminProvider
                                                    .canDelete('coupons'))
                                                  Container(
                                                    decoration: BoxDecoration(
                                                      color: Colors.red
                                                          .withOpacity(0.08),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8),
                                                      border: Border.all(
                                                        color: Colors.red
                                                            .withOpacity(0.2),
                                                        width: 1,
                                                      ),
                                                    ),
                                                    child: IconButton(
                                                      padding:
                                                          const EdgeInsets.all(
                                                              8),
                                                      constraints:
                                                          const BoxConstraints(
                                                        minWidth: 36,
                                                        minHeight: 36,
                                                      ),
                                                      visualDensity:
                                                          const VisualDensity(
                                                        horizontal: -2,
                                                        vertical: -2,
                                                      ),
                                                      icon: const Icon(
                                                        Icons.delete_outline,
                                                        color: Colors.red,
                                                      ),
                                                      iconSize: 16,
                                                      tooltip: 'Delete',
                                                      onPressed: () {
                                                        _showDeleteCouponDialog(
                                                          context,
                                                          adminProvider,
                                                          coupon,
                                                        );
                                                      },
                                                    ),
                                                  ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                ),
                              ),
                              const SizedBox(height: 16),
                            ],
                          );
                        },
                      ),
          ),
        )
        // : _buildDataTable(allColumns, allRows, context)
      ],
    );
  }

  Future<void> _showDeleteCouponDialog(BuildContext context,
      AdminProvider adminProvider, Map<String, dynamic> coupon) async {
    final docId = (coupon['DOC_ID'] ?? '').toString();
    final couponName = (coupon['NAME'] ?? 'this coupon').toString();
    final shouldDelete = await showDialog<bool>(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text('Delete Coupon'),
            content: Text('Are you sure you want to delete "$couponName"?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('Cancel'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context, true),
                child:
                    const Text('Delete', style: TextStyle(color: Colors.red)),
              ),
            ],
          ),
        ) ??
        false;

    if (!shouldDelete) return;

    await adminProvider.deleteCouponByDocId(docId, couponData: coupon);
  }

  Widget _buildDataTable(
      List<String> columns, List<List<String>> rows, BuildContext context) {
    final double tableWidth = MediaQuery.of(context).size.width - 32;

    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: ConstrainedBox(
          constraints: BoxConstraints(minWidth: tableWidth),
          child: Theme(
            data: Theme.of(context).copyWith(
              dataTableTheme: DataTableThemeData(
                headingTextStyle: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
                dataTextStyle: const TextStyle(fontSize: 14),
                horizontalMargin: 12,
                columnSpacing: 20,
                dividerThickness: 0.5,
                headingRowColor: MaterialStateProperty.all(blueF3FF),
              ),
            ),
            child: DataTable(
              border: TableBorder.all(
                color: Colors.white,
                width: 1.5,
              ),
              decoration: const BoxDecoration(
                color: Colors.white,
              ),
              columns: [
                const DataColumn(
                  label: Text(
                    'SL',
                    style: TextStyle(
                        color: black1111,
                        fontSize: 14,
                        fontWeight: FontWeight.w600),
                  ),
                ),
                ...columns.map((column) => DataColumn(
                      label: Text(
                        column,
                        style: const TextStyle(
                            color: black1111,
                            fontSize: 14,
                            fontWeight: FontWeight.w600),
                      ),
                    )),
              ],
              rows: List.generate(
                rows.length,
                (index) => DataRow(
                  color: MaterialStateProperty.all(
                    index.isEven ? Colors.white : whiteF5F5,
                  ),
                  cells: [
                    DataCell(Text(
                      '${index + 1}',
                      style: const TextStyle(
                          color: Color(0xFF545454),
                          fontSize: 14,
                          fontWeight: FontWeight.w600),
                    )),
                    ...rows[index].map((cell) => DataCell(Text(
                          cell,
                          style: const TextStyle(
                              color: Color(0xFF545454),
                              fontSize: 14,
                              fontWeight: FontWeight.w600),
                        ))),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class TabButtons extends StatelessWidget {
  TabButtons({
    Key? key,
  }) : super(key: key);

  final List<String> tabs = [
    'Coupons',
    'Coupon Book Reports',
  ];

  @override
  Widget build(BuildContext context) {
    final filterProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context);
    return Row(
      children: tabs.map((tab) {
        return Padding(
          padding: const EdgeInsets.only(right: 8),
          child: GestureDetector(
            onTap: () {
              filterProvider.setSelectedTab(tab);
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                border: Border.all(
                    color: filterProvider.selectedTab == tab
                        ? blue3F9D
                        : Colors.grey,
                    width: 1),
                color:
                    filterProvider.selectedTab == tab ? blue3F9D : Colors.white,
              ),
              child: Center(
                child: Text(
                  tab,
                  style: TextStyle(
                    color: filterProvider.selectedTab == tab
                        ? Colors.white
                        : Colors.black,
                  ),
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
