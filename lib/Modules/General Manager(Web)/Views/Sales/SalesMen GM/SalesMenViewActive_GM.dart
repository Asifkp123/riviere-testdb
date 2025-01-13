import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/branchControllers.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/dashboardScreenControllerForBM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/dashboardScreenControllerForGM.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Constants/my_functions.dart';
import '../../../../../Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Branch Manager (web)/views/sales/Sales Executives/Widgets/Pending cards.dart';
import '../../../../Branch Manager (web)/views/sales/Sales Executives/Widgets/cards.dart';
import '../../../Controllers/generalcontroller.dart';
import 'Widget/BuildingContainerSalesMenGM.dart';


class SalesMenActiveView_GM extends StatelessWidget {

  SalesMenActiveView_GM({super.key});



  List<String> listImages = [
    "assets/icons/personBlack.png",
    "assets/icons/callList.png",
    "assets/icons/buildingblackicon.png",
    "assets/icons/floor.png",
    "assets/icons/bedList.png",
    "assets/icons/bottleOutlined.png",
    "assets/icons/location.png",
    "assets/icons/routeIcon.png",
    "assets/icons/customer id.png",
    "assets/icons/price.png",
    "assets/icons/newgreenList.png",
    "assets/icons/dnd list.png",
    "assets/icons/vacation list.png",
  ];
  List<String> listNames = [
    "Customer Name",
    "Phone Number",
    "Building",
    "Floor",
    "Floor",
    "Bottle",
    "Region",
    "Route",
    "Customer ID",
    "Prize",
    "New",
    "DND",
    "Vacation",
  ];
  int selectedIndex = 1;


  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenControllerForGM>(context);
    String selectedCategory = "Inventory Out";
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<GeneralController>(
        builder: (context,generalValue,child) {
          return Consumer<BranchController>(builder: (context, branchValue, child) {
            return Scaffold(
                backgroundColor: Colors.white,
                body: SingleChildScrollView(
                  child: Column(
                    children: [
                      sizedBoxHT16,
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 17),
                        child: Container(
                          height: 65,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                              color: Colors.transparent,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                  color: CupertinoColors.inactiveGray
                                      .withOpacity(0.34))),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(3.0),
                                child: InkWell( onTap: () {
                              provider.backToPreviousScreen();
                            },
                                  child: Container(
                                      decoration: BoxDecoration(
                                          color: Colors.white,
                                          border: Border.all(
                                              color: CupertinoColors.inactiveGray
                                                  .withOpacity(0.34)),
                                          shape: BoxShape.circle),
                                      child: IconButton(
                                        icon: Center(
                                          child: Icon(
                                            Icons.arrow_back_ios_new,
                                            color: grey4F4F,
                                            size: 16,
                                          ),
                                        ),
                                        onPressed: () {
                                       provider.backToPreviousScreen();
                                        },
                                      )),
                                ),
                              ),
                              sizedBoxWT15,
                              Text_Widget(
                                text: "Sales Men",
                                fontSize: 18,
                                fontweight: FontWeight.w600,
                                color: black1111,
                              ),
                            ],
                          ),
                        ),
                      ),
                      sizedBoxHT13,
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 4,
                        ),
                        child: Container(
                          width: width,
                          height: height,
                          decoration: BoxDecoration(
                              color: Colors.transparent,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                  color: CupertinoColors.inactiveGray
                                      .withOpacity(0.34))),
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 12),
                            child: SingleChildScrollView(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // view container...............
                                  sizedBoxHT16,
                                  SizedBox(
                                    height: 180,
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        // Left Profile Container
                                        Expanded(
                                          flex: 2,
                                          child: Container(
                                            width: 650,
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.circular(10),
                                              border: Border.all(
                                                color: CupertinoColors.inactiveGray
                                                    .withOpacity(0.34),
                                              ),
                                            ),
                                            child: Padding(
                                              padding: const EdgeInsets.all(15),
                                              child: Column(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  // Profile Info Row
                                                  Row(
                                                    crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                    children: [
                                                      // Profile Image
                                                      Container(
                                                        height: 85,
                                                        width: 85,
                                                        decoration: BoxDecoration(
                                                          borderRadius:
                                                          BorderRadius.circular(
                                                              20),
                                                          image: DecorationImage(
                                                            image: AssetImage(
                                                                "assets/images/personimg.png"),
                                                            fit: BoxFit.cover,
                                                          ),
                                                        ),
                                                      ),
                                                      const SizedBox(width: 15),
                                                      // Profile Details
                                                      Expanded(
                                                        child: Column(
                                                          crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                          children: [
                                                            Row(
                                                              mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .spaceBetween,
                                                              children: [
                                                                Text(
                                                                  "Ahsan Abdullah",
                                                                  style: TextStyle(
                                                                    fontSize: 14,
                                                                    fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                                    color:
                                                                    Colors.black,
                                                                  ),
                                                                ),
                                                                InkWell(
                                                                  onTap: () {},
                                                                  child: Image.asset(
                                                                    "assets/images/edits.png",
                                                                    height: 24,
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                            const SizedBox(height: 8),
                                                            RichText(
                                                              text: TextSpan(
                                                                children: [
                                                                  TextSpan(
                                                                    text: "EMP ID ",
                                                                    style: GoogleFonts
                                                                        .poppins(
                                                                      fontSize: 10,
                                                                      color:
                                                                      Colors.grey,
                                                                      fontWeight:
                                                                      FontWeight
                                                                          .w400,
                                                                    ),
                                                                  ),
                                                                  TextSpan(
                                                                    text: "1030",
                                                                    style: GoogleFonts
                                                                        .poppins(
                                                                      fontSize: 12,
                                                                      color:
                                                                      Colors.blue,
                                                                      fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                            const SizedBox(height: 4),
                                                            Text(
                                                              "055 7483347",
                                                              style: TextStyle(
                                                                fontSize: 10,
                                                                fontWeight:
                                                                FontWeight.w400,
                                                                color: Colors.grey,
                                                              ),
                                                            ),
                                                            const SizedBox(height: 4),
                                                            Text(
                                                              "EID 784 9876 12345671",
                                                              style: TextStyle(
                                                                fontSize: 10,
                                                                fontWeight:
                                                                FontWeight.w400,
                                                                color: Colors.grey,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  const SizedBox(height: 15),
                                                  // Route Info Row
                                                  Row(
                                                    children: [
                                                      // In charge Route Container
                                                      Container(
                                                        padding: EdgeInsets.symmetric(
                                                            horizontal: 15,
                                                            vertical: 6),
                                                        decoration: BoxDecoration(
                                                          color: Color(0xFFDBF3FF),
                                                          borderRadius:
                                                          BorderRadius.only(
                                                            topRight:
                                                            Radius.circular(26),
                                                            bottomRight:
                                                            Radius.circular(26),
                                                          ),
                                                        ),
                                                        child: Row(
                                                          children: [
                                                            Text(
                                                              "In charge Route",
                                                              style: TextStyle(
                                                                fontSize: 10,
                                                                color:
                                                                Color(0xFF2C3F7E),
                                                                fontWeight:
                                                                FontWeight.w400,
                                                              ),
                                                            ),
                                                            const SizedBox(width: 5),
                                                            Container(
                                                              padding: EdgeInsets
                                                                  .symmetric(
                                                                  horizontal: 10,
                                                                  vertical: 4),
                                                              decoration:
                                                              BoxDecoration(
                                                                color: Colors.white,
                                                                borderRadius:
                                                                BorderRadius
                                                                    .circular(18),
                                                              ),
                                                              child: Text(
                                                                "102",
                                                                style: TextStyle(
                                                                  fontSize: 12,
                                                                  fontWeight:
                                                                  FontWeight.w400,
                                                                  color: Colors.black,
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      const Spacer(),
                                                      // Communication Buttons
                                                      Row(
                                                        children: [
                                                          Image.asset(
                                                            'assets/whatsAppButton.png',
                                                            height: 32,
                                                          ),
                                                          const SizedBox(width: 8),
                                                          Image.asset(
                                                            'assets/callButton.png',
                                                            height: 32,
                                                          ),
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 40),
                                        // Right Side Containers
                                        Expanded(
                                            flex: 1,
                                            child: GridView(
                                              shrinkWrap: true,
                                              gridDelegate:
                                              SliverGridDelegateWithFixedCrossAxisCount(
                                                  crossAxisCount: 2,
                                                  mainAxisExtent: 80,
                                                  crossAxisSpacing: 10,
                                                  mainAxisSpacing: 10),
                                              children: [
                                                buildColumn(
                                                    "Sales Report",
                                                    "assets/icons/report.png",
                                                    double.infinity,
                                                    context,
                                                        () {}),
                                                buildColumn(
                                                    "Customers",
                                                    "assets/icons/report.png",
                                                    double.infinity,
                                                    context,
                                                        () {}),
                                                buildColumn(
                                                    "Phone Orders",
                                                    "assets/icons/phoneorder.png",
                                                    double.infinity,
                                                    context,
                                                        () {}),
                                              ],
                                            )),
                                      ],
                                    ),
                                  ),
                                  Row(
                                    children: [
                                      Expanded(
                                        flex: 4,
                                        child: Container(
                                            height: 110,
                                            child: Expanded(
                                                child: HorizontalCalendar())),
                                      ),
                                      SizedBox(width: 23,),
                                      Expanded(
                                        flex: 1,
                                        child: Column(
                                          children: [
                                            InkWell(
                                              onTap: () => generalValue
                                                  .fromDatePickerSalesGM(
                                                  context),
                                              child: Container(
                                                // width: 170,
                                                padding: const EdgeInsets.symmetric(
                                                    vertical: 13, horizontal: 16),
                                                decoration: BoxDecoration(
                                                    color: Colors.transparent,
                                                    borderRadius:
                                                    BorderRadius.circular(14),
                                                    border: Border.all(
                                                        color: CupertinoColors
                                                            .inactiveGray
                                                            .withOpacity(0.34),
                                                        width: 1)),
                                                child: Row(
                                                  mainAxisAlignment:
                                                  MainAxisAlignment.spaceBetween,
                                                  children: [
                                                    generalValue.selectedFromDateSalesGM !=
                                                        null
                                                        ? Text(DateFormat(
                                                        'dd/MM/yyyy')
                                                        .format(generalValue
                                                        .selectedFromDateSalesGM!))
                                                        : Text("From Date",
                                                        style:
                                                        GoogleFonts.poppins(
                                                          color: grey5454,
                                                          fontWeight:
                                                          FontWeight.w400,
                                                          fontSize: 14,
                                                        )),
                                                    const Icon(
                                                      Icons.calendar_month,
                                                      color: grey5454,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                            sizedBoxHT15,
                                            InkWell(
                                              onTap: () => generalValue
                                                  .toDatePickerSalesGM(context),
                                              child: Container(
                                                // width: 170,
                                                padding: const EdgeInsets.symmetric(
                                                    vertical: 13, horizontal: 16),
                                                decoration: BoxDecoration(
                                                    color: Colors.transparent,
                                                    borderRadius:
                                                    BorderRadius.circular(14),
                                                    border: Border.all(
                                                        color: CupertinoColors
                                                            .inactiveGray
                                                            .withOpacity(0.34),
                                                        width: 1)),
                                                child: Row(
                                                  mainAxisAlignment:
                                                  MainAxisAlignment.spaceBetween,
                                                  children: [
                                                    generalValue.selectedToDateSalesGM !=
                                                        null
                                                        ? Text(DateFormat(
                                                        'dd/MM/yyyy')
                                                        .format(generalValue
                                                        .selectedToDateSalesGM!))
                                                        : Text("To Date",
                                                        style:
                                                        GoogleFonts.poppins(
                                                          color: grey5454,
                                                          fontWeight:
                                                          FontWeight.w400,
                                                          fontSize: 14,
                                                        )),
                                                    const Icon(
                                                      Icons.calendar_month,
                                                      color: grey5454,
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
                                  Row(
                                    children: [
                                      Container(
                                        width: 450,
                                        height: 60,
                                        decoration: BoxDecoration(
                                            color: Colors.transparent,
                                            borderRadius: BorderRadius.circular(10),
                                            border: Border.all(
                                                color: CupertinoColors.inactiveGray
                                                    .withOpacity(0.34))),
                                        child: Center(
                                          child: Row(
                                            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              const SizedBox(width: 13),
                                              _buildToggleButton(
                                                  context, 0, 'Pending',
                                                  count: 50),
                                              const SizedBox(width: 25),
                                              _buildToggleButton(
                                                  context, 1, 'Completed',
                                                  count: 50),
                                              const SizedBox(width: 25),
                                              _buildToggleButton(
                                                  context, 2, 'Cancelled',
                                                  count: 50),
                                            ],
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 20,),
                                      Flexible(
                                        child: Row(
                                          children: [
                                            Container(
                                              width: width / 2.99,
                                              height: height / 18,
                                              decoration: BoxDecoration(
                                                color: Colors.transparent,
                                                borderRadius: BorderRadius.circular(15),
                                                border:
                                                Border.all(color: Color(0xFF9B9B9B).withOpacity(0.20)),
                                              ),
                                              child: TextField(
                                                decoration: InputDecoration(
                                                  prefixIcon: Icon(Icons.search,
                                                      color: grey9B9B, size: 20),
                                                  hintText:
                                                  "Search Name, Phone Number , ID, Building Name ",
                                                  hintStyle: TextStyle(
                                                      color: grey9B9B, fontSize: 14),
                                                  filled: true,
                                                  fillColor: Colors.transparent,
                                                  contentPadding:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 0, horizontal: 16),
                                                  alignLabelWithHint: true,
                                                  border: OutlineInputBorder(
                                                    borderRadius:
                                                    BorderRadius.circular(30),
                                                    borderSide: BorderSide.none,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),

                                    ],
                                  ),
                                  Container(
                                    height: 37,
                                    child: ListView.builder(
                                      scrollDirection: Axis
                                          .horizontal, // Set scroll direction to horizontal
                                      itemCount: listImages.length,
                                      itemBuilder: (context, index) {
                                        return Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal:
                                              8.0), // Adds space between items
                                          child: Row(
                                            children: [
                                              Image.asset(
                                                listImages[index],
                                                width: 15,
                                                height: 15,
                                              ),
                                              SizedBox(width: 10),
                                              Text(
                                                listNames[index],
                                                style: TextStyle(fontSize: 12),
                                              ),
                                            ],
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                  sizedBoxHT18,
                                  BuildingContainersSalesMen_GM(context),

                                  // // Conditional Rendering of Widgets
                                  // if (generalValue.selectedToggleIndex == 0)
                                  //   SalesExecutiveEnquiriesList(), // Enquiry Page Widget
                                  // if (generalValue.selectedToggleIndex == 1)
                                  //   SalesExecutiveEnquiriesList(), // Sales Page Widget
                                  // if (generalValue.selectedToggleIndex == 2)
                                  //   SalesExecutiveEnquiriesList(), // Follow-Up Page Widget
                                  //
                                  // const SizedBox(height: 20),
                                ],
                              ),
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ));
          });
        }
    );
  }
  Widget _buildToggleButton(BuildContext context, int index, String text,
      {int? count}) {
    final generalController = Provider.of<GeneralController>(context);
    final isSelected = generalController.selectedToggleIndex == index;

    return GestureDetector(
      onTap: () {
        generalController.updateToggleIndex(index);
      },
      child: Container(
        height: 45,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF3F51B5) : Colors.grey[100],
          borderRadius: BorderRadius.circular(9),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              text,
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: isSelected ? Colors.white : Colors.black,
                fontWeight: FontWeight.w400,
              ),
            ),
            // Display count only if it's selected
            if (isSelected && count != null) ...[
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  count.toString(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }}
