import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class CouponsScreen extends StatelessWidget {
  CouponsScreen({super.key});
  List<String> offerList = [
    'assets/adminImages/offercard1.png',
    'assets/adminImages/offercard2.png',
    'assets/adminImages/offercard3.png',
    'assets/adminImages/offercard4.png',
    'assets/adminImages/offercard5.png',
    'assets/adminImages/offercard6.png',
  ];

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
    final provider = Provider.of<DashboardScreenControllerForAdmin>(context);
    return Container(
      child: Column(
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
                  text: "Coupon",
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
                        offset:
                            const Offset(0, 1), // changes position of shadow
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
                sizedBoxWT15,
                PrimaryButton_Widget(
                  text: 'Add Coupon',
                  fontSize: 19,
                  fontweight: wt500,
                  onPressed: () {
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

          GridView.builder(
            shrinkWrap: true,
            itemCount: offerList.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                mainAxisExtent: 150,
                crossAxisCount: 3,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16),
            itemBuilder: (context, index) =>

                //  Image.asset(
                //       offerList[index],
                //       scale: 4,
                //     )

                Container(
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  image: DecorationImage(
                      image: AssetImage(offerList[index]), fit: BoxFit.fill)),
            ),
          )
          // : _buildDataTable(allColumns, allRows, context)
        ],
      ),
    );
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
        Provider.of<DashboardScreenControllerForAdmin>(context);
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
