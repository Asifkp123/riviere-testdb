import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:flutter/cupertino.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../SalesManager/Widgets/custom_autocomplete_search.dart';
import '../Branch Controller/serviceAgreementProvider.dart';

class ServiceAgreementWithLost extends StatelessWidget {
  const ServiceAgreementWithLost({super.key});

  @override
  Widget build(BuildContext context) {
    // Create a ValueNotifier to track the expanded index
    ValueNotifier<int> expandedIndex = ValueNotifier<int>(-1);

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteFFFF,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            children: [
              sizedBoxHT20,
              Consumer<ServiceArgmntProvider>(
                  builder: (context, servicePro, child) {
                return Row(
                  children: [
                    Container(
                      width: width / 2.3,
                      height: 48,
                      decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: whiteEBEB),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.1),
                              spreadRadius: 1,
                              blurRadius: 2,
                              offset: const Offset(
                                  0, 4), // Changes position of shadow
                            ),
                          ]),
                      child: TextField(
                        decoration: InputDecoration(
                          prefixIcon:
                              Icon(Icons.search, color: grey9B9B, size: 20),
                          hintText: "Search Customer ",
                          hintStyle: TextStyle(color: grey9B9B, fontSize: 16),
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: const EdgeInsets.symmetric(
                              vertical: 0, horizontal: 16),
                          alignLabelWithHint: true,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                    sizedBoxWT20,
                    SizedBox(
                      width: 300, // Fixed width for Route 109
                      child: CustomAutocomplete(
                        showTitle: false,
                        title: "",
                        hintText: "Route 109",
                        hintTextWeight: FontWeight.w400,
                        hintTextSize: 16,
                        hintTextColor: black5454,
                        options: const [
                          '101',
                          '102',
                          '103',
                          '104',
                          '105',
                          '106',
                          '109',
                        ],
                        onSelected: (String selection) {},
                        borderRadius: 12,
                        borderColor: whiteEBEB,
                      ),
                    ),
                    sizedBoxWT20,
                    Expanded(
                      child: SizedBox(
                        width: 300,
                        // Fixed width for FromDate
                        height: 48,
                        child: InkWell(
                          onTap: () {
                            servicePro.selectFromDate(context);
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: Colors.white,
                              border: Border.all(color: whiteEBEB),
                              boxShadow: [
                                // BoxShadow(
                                //   color: whiteEBEB,
                                //   blurRadius: 4,
                                //   offset: const Offset(0, 2),
                                // ),
                                BoxShadow(
                                  color: whiteEBEB,
                                  blurRadius: 6,
                                  spreadRadius: -0.25,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.calendar_month_outlined,
                                    color: Colors.black, size: 18),
                                SizedBox(width: 5),
                                Text(
                                  "From Date",
                                  // inventoryPro.formattedSelectedToDate,
                                  style: TextStyle(fontSize: 15),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    sizedBoxWT20,
                    Expanded(
                      child: SizedBox(
                        width: 300,
                        // Fixed width for FromDate
                        height: 48,
                        child: InkWell(
                          onTap: () {
                            servicePro.selectToDate(context);
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: Colors.white,
                              border: Border.all(color: whiteEBEB),
                              boxShadow: [
                                // BoxShadow(
                                //   color: whiteEBEB,
                                //   blurRadius: 4,
                                //   offset: const Offset(0, 2),
                                // ),
                                BoxShadow(
                                  color: whiteEBEB,
                                  blurRadius: 6,
                                  spreadRadius: -0.25,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.calendar_month_outlined,
                                    color: Colors.black, size: 18),
                                SizedBox(width: 5),
                                Text(
                                  "To Date",
                                  // inventoryPro.formattedSelectedToDate,
                                  style: TextStyle(fontSize: 15),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              }),
              sizedBoxHT25,
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                    width: width / 4.3,
                    padding: EdgeInsets.all(width / 91.42),
                    decoration: BoxDecoration(
                        color: blueDAEE,
                        borderRadius: BorderRadius.circular(width / 128)),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.asset(
                          "assets/icons/user-group.png",
                          width: width / 38.78,
                          height: width / 38.78,
                          color: blue008E,
                        ),
                        sizedBoxWT10,
                        Flexible(
                          // Added Flexible
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("4",
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.inter(
                                    color: black1111,
                                    fontWeight: FontWeight.w600,
                                    fontSize: width / 80,
                                  )),
                              Text("Customers",
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.inter(
                                    color: grey5454,
                                    fontWeight: FontWeight.w500,
                                    fontSize: width / 142.22,
                                  )),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                  sizedBoxWT10,
                  Container(
                    width: width / 4.3,
                    padding: EdgeInsets.all(width / 91.42),
                    decoration: BoxDecoration(
                        color: blueDAEE,
                        borderRadius: BorderRadius.circular(width / 128)),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.asset(
                          "assets/web/icons/emptyGallonBottleNew.png",
                          width: width / 38.78,
                          height: width / 38.78,
                          color: blue008E,
                        ),
                        sizedBoxWT10,
                        Flexible(
                          // Added Flexible
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("8",
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.inter(
                                    color: black1111,
                                    fontWeight: FontWeight.w600,
                                    fontSize: width / 80,
                                  )),
                              Text("5 Gallon Bottles",
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.inter(
                                    color: grey5454,
                                    fontWeight: FontWeight.w500,
                                    fontSize: width / 142.22,
                                  )),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                ],
              ),
              sizedBoxHT15,
              ValueListenableBuilder<int>(
                valueListenable: expandedIndex,
                builder: (context, _expandedIndex, child) {
                  return MasonryGridView.count(
                    shrinkWrap: true,
                    crossAxisCount: 2,
                    mainAxisSpacing: 18,
                    crossAxisSpacing: 25,
                    itemCount: 6,
                    itemBuilder: (context, index) {
                      bool isExpanded = _expandedIndex == index;

                      return GestureDetector(
                        onTap: () {
                          expandedIndex.value = isExpanded ? -1 : index;
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            border: Border.all(color: whiteEBEB),
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.white,
                          ),
                          padding: const EdgeInsets.all(8.0),
                          // height: isExpanded ? 300 : 120,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    "Five Gallon Bottle",
                                    style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.blue),
                                  ),
                                  Text(
                                    "6.5 AED / Bottle",
                                    style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.blue),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text_Widget(
                                    text: "Lost",
                                    fontSize: 14,
                                    fontweight: FontWeight.w600,
                                  ),
                                  Row(
                                    children: [
                                      isExpanded
                                          ? RichText(
                                              text: TextSpan(
                                                children: [
                                                  TextSpan(
                                                    text: '40 AED ',
                                                    style: TextStyle(
                                                      fontSize: 14,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      color: red3B30,
                                                    ),
                                                  ),
                                                  TextSpan(
                                                    text: '- 40 AED ',
                                                    style: TextStyle(
                                                      fontSize: 14,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      color: greenC759,
                                                    ),
                                                  ),
                                                  TextSpan(
                                                    text: '= 0 AED',
                                                    style: TextStyle(
                                                      fontSize: 14,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      color: Colors.black,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            )
                                          : Row(
                                              children: [
                                                Text(
                                                  '2',
                                                  style: TextStyle(
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.w600,
                                                    color: Colors.black,
                                                  ),
                                                ),
                                                const SizedBox(width: 10),
                                                const Text(" | ",
                                                    style: TextStyle(
                                                        color: Colors.grey)),
                                                const SizedBox(width: 5),
                                                Text_Widget(
                                                  text: '- 20 AED',
                                                  fontSize: 14,
                                                  fontweight: FontWeight.w500,
                                                  color: red3B30,
                                                ),
                                              ],
                                            ),
                                    ],
                                  ),
                                ],
                              ),
                              if (isExpanded) // Show expanded content conditionally
                                Column(
                                  children: [
                                    sizedBoxHT10,
                                    Row(
                                      children: [
                                        Image.asset(
                                          "assets/images/user.png",
                                          scale: 4,
                                        ),
                                        SizedBox(
                                          width: 5,
                                        ),
                                        Text_Widget(
                                          text: "Rahman Ali",
                                          fontSize: font12,
                                          color: Colors.black,
                                        )
                                      ],
                                    ),
                                    Divider(
                                      color: Colors.grey,
                                      endIndent: 3,
                                      indent: 3,
                                      thickness: 0.5,
                                    ),
                                    Row(
                                      children: [
                                        Image.asset(
                                          "assets/images/user 2.png",
                                          scale: 3,
                                        ),
                                        SizedBox(
                                          width: 5,
                                        ),
                                        Text_Widget(
                                          text: "Muhammed Irfan",
                                          fontSize: font12,
                                          color: Colors.black,
                                        )
                                      ],
                                    ),
                                    sizedBoxHT5,
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.call_outlined,
                                          size: 18,
                                        ),
                                        SizedBox(
                                          width: 5,
                                        ),
                                        Text_Widget(
                                          text: "7896755432",
                                          fontSize: font12,
                                          color: Colors.black,
                                        )
                                      ],
                                    ),
                                    sizedBoxHT5,
                                    Row(
                                      children: [
                                        Image.asset(
                                          "assets/images/corporate_fare.png",
                                          scale: 3,
                                        ),
                                        SizedBox(
                                          width: 5,
                                        ),
                                        Text_Widget(
                                          text: "Shadiya building - 101 A",
                                          fontSize: font12,
                                          color: Colors.black,
                                          fontweight: wt400,
                                        )
                                      ],
                                    ),
                                    sizedBoxHT5,
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceAround,
                                          children: [
                                            Row(
                                              children: [
                                                Image.asset(
                                                  "assets/web/icons/emptyGallonBottleNew.png",
                                                  scale: 8,
                                                ),
                                                SizedBox(
                                                  width: 5,
                                                ),
                                                Text_Widget(
                                                  text: "2",
                                                  fontSize: font12,
                                                  color: Colors.black,
                                                  fontweight: wt400,
                                                )
                                              ],
                                            ),
                                            SizedBox(
                                              width: 4,
                                            ),
                                            Row(
                                              children: [
                                                Image.asset(
                                                  "assets/images/iconservice.png",
                                                  scale: 4,
                                                ),
                                                SizedBox(
                                                  width: 5,
                                                ),
                                                Text_Widget(
                                                  text: "5",
                                                  fontSize: font12,
                                                  color: Colors.black,
                                                  fontweight: wt400,
                                                )
                                              ],
                                            ),
                                            SizedBox(
                                              width: 4,
                                            ),
                                            Row(
                                              children: [
                                                Image.asset(
                                                  "assets/images/bed.png",
                                                  scale: 4,
                                                ),
                                                SizedBox(
                                                  width: 5,
                                                ),
                                                Text_Widget(
                                                  text: "306",
                                                  fontSize: font12,
                                                  color: Colors.black,
                                                  fontweight: wt400,
                                                )
                                              ],
                                            ),
                                            SizedBox(
                                              width: 4,
                                            ),
                                            Row(
                                              children: [
                                                Image.asset(
                                                  "assets/images/location.png",
                                                  scale: 4,
                                                ),
                                                SizedBox(
                                                  width: 5,
                                                ),
                                                Text_Widget(
                                                  text: "Ajman",
                                                  fontSize: font12,
                                                  color: Colors.black,
                                                  fontweight: wt400,
                                                )
                                              ],
                                            ),
                                            SizedBox(
                                              width: 4,
                                            ),
                                            Row(
                                              children: [
                                                Image.asset(
                                                  "assets/images/Frame 15893.png",
                                                  scale: 4,
                                                ),
                                                SizedBox(
                                                  width: 5,
                                                ),
                                                Text_Widget(
                                                  text: "109",
                                                  fontSize: font12,
                                                  color: Colors.black,
                                                  fontweight: wt400,
                                                )
                                              ],
                                            ),
                                          ],
                                        ),
                                        // sizedBoxWT50,
                                        Text_Widget(
                                          text: "05-07-2024",
                                          fontSize: font12,
                                          fontweight: wt400,
                                          color: black1111,
                                        ),
                                      ],
                                    ),
                                    sizedBoxHT16,
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Container(
                                            height: height / 19,
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              border: Border.all(
                                                  color: Colors.black,
                                                  width: 0.5),
                                            ),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Image.asset(
                                                  "assets/images/export.png",
                                                  scale: 3,
                                                ),
                                                SizedBox(
                                                  width: 7,
                                                ),
                                                Text_Widget(
                                                  text: "Agrement PDF",
                                                  fontSize: 13,
                                                  fontweight: wt500,
                                                )
                                              ],
                                            ),
                                          ),
                                        ),
                                        sizedBoxWT10,
                                        Expanded(
                                          child: GestureDetector(
                                            onTap: () {
                                              _showDialog(context);
                                            },
                                            child: Container(
                                              height: height / 19,
                                              decoration: BoxDecoration(
                                                color: blue8ED0,
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                              ),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  Icon(
                                                    Icons
                                                        .add_circle_outline_outlined,
                                                    color: Colors.white,
                                                  ),
                                                  SizedBox(
                                                    width: 7,
                                                  ),
                                                  Text_Widget(
                                                    text: "Adjust",
                                                    fontSize: 13,
                                                    fontweight: wt500,
                                                    color: Colors.white,
                                                  )
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                              Center(
                                child: Container(
                                  width: width / 8,
                                  margin: const EdgeInsets.only(top: 8),
                                  padding: const EdgeInsets.all(4),
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(16),
                                    color: Colors.grey.shade300,
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        isExpanded ? 'Show Less' : 'Show More',
                                        style: TextStyle(
                                          fontSize: 9,
                                          fontWeight: FontWeight.w500,
                                          color: Colors.black,
                                        ),
                                      ),
                                      Icon(
                                        isExpanded
                                            ? Icons.keyboard_arrow_up_outlined
                                            : Icons
                                                .keyboard_arrow_down_outlined,
                                        size: 15,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}

void _showDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Row(
        children: [
          const Text_Widget(
            text: "Send Lost Adjustment Request",
            fontSize: 13,
            fontweight: FontWeight.w600,
          ),
          sizedBoxWT10,
          IconTheme(
            data: IconThemeData(
              size: 16, // Adjust the size here
              color: Colors.black, // You can also change the color if needed
            ),
            child: Icon(Icons.close),
          ),
          sizedBoxHT20,
        ],
      ),
      content: SingleChildScrollView(
        // Allow scrolling if content overflows
        child: Column(
          mainAxisSize: MainAxisSize.min, // Minimizes dialog size
          children: [
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: '13 AED - 6.5 AED = ',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: grey5454,
                    ),
                  ),
                  TextSpan(
                    text: '6.5 AED',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: grey5454,
                    ),
                  ),
                ],
              ),
            ),
            sizedBoxHT10,
            Container(
              height: 50,
              width: double.infinity, // Use full width available
              color: whiteFFFF,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    // Use Flexible to prevent overflow
                    child: Text_Widget(
                      text: "Five Gallon Bottle",
                      fontSize: 14,
                      // overflow: TextOverflow.ellipsis,  // Truncate text if needed
                    ),
                  ),
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 15,
                        backgroundColor: blueDBF3,
                        child: Text_Widget(text: "-", fontSize: 12),
                      ),
                      sizedBoxWT10,
                      Text_Widget(text: "1", fontSize: 14),
                      sizedBoxWT10,
                      CircleAvatar(
                        backgroundColor: blueDBF3,
                        radius: 15,
                        child: Text_Widget(text: "+", fontSize: 12),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      actions: [
        Row(
          children: [
            Expanded(
              child: TextButton(
                style: TextButton.styleFrom(
                  backgroundColor: whiteFFFF,
                  side: BorderSide(
                      color: violet3F9D,
                      width: 1), // Add border color and width
                ),
                onPressed: () => Navigator.of(context).pop(),
                child: const Text_Widget(
                  text: "Cancel",
                  fontSize: 14,
                  color: violet3F9D,
                ),
              ),
            ),
            sizedBoxWT10,
            Expanded(
              child: TextButton(
                style: TextButton.styleFrom(
                  backgroundColor: violet3F9D,
                ),
                onPressed: () => Navigator.of(context).pop(),
                child: const Text_Widget(
                  text: "Submit",
                  fontSize: 14,
                  color: whiteFFFF,
                ),
              ),
            ),
          ],
        ),
      ],
    ),
  );
}
