import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart'; // Ensure provider is imported
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/generalcontroller.dart';
import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

class SalesphoneordesGeneral extends StatelessWidget {
  SalesphoneordesGeneral({super.key});

  List<String> listImages = [
    "assets/web/icons/personBlack.png",
    "assets/web/icons/callList.png",
    "assets/icons/buildingblackicon.png",
    "assets/icons/floor.png",
    "assets/web/icons/bedList.png",
    "assets/icons/bottleOutlined.png",
    "assets/icons/location.png",
    "assets/icons/routeIcon.png",
    "assets/web/icons/customer id.png",
    "assets/web/icons/price.png",
    "assets/web/icons/newgreenList.png",
    "assets/web/icons/dnd list.png",
    "assets/web/icons/vacation list.png",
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

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
          child: Column(
            children: [
              Container(
                height: 65,
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                        color: CupertinoColors.inactiveGray.withOpacity(0.34))),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    InkWell(
                      onTap: () {},
                      child: Padding(
                        padding: const EdgeInsets.all(3.0),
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
                              onPressed: () {},
                            )),
                      ),
                    ),
                    sizedBoxWT15,
                    Text_Widget(
                      text: "Phone Orders",
                      fontSize: 18,
                      fontweight: FontWeight.w600,
                      color: black1111,
                    ),
                  ],
                ),
              ),
              sizedBoxHT15,
              Container(
                width: width,
                height: height,
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: CupertinoColors.inactiveGray.withOpacity(0.34),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        sizedBoxHT15,
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Expanded(
                              child: Container(
                                padding: EdgeInsets.symmetric(horizontal: 8),
                                // width:490,
                                height: 55,
                                decoration: BoxDecoration(
                                    color: Colors.transparent,
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                        color: CupertinoColors.inactiveGray
                                            .withOpacity(0.34))),
                                child: Center(
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: _buildToggleButton(
                                          context,
                                          0,
                                          'Pending',
                                          count: 15,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: _buildToggleButton(
                                          context,
                                          1,
                                          'Delivered',
                                          count: 15,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: _buildToggleButton(
                                          context,
                                          2,
                                          'Cancelled',
                                          count: 15,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            sizedBoxWT15,
                            Expanded(
                              child: Container(
                                width: width / 1.8,
                                height: height / 15,
                                decoration: BoxDecoration(
                                  color: Colors.transparent,
                                  borderRadius: BorderRadius.circular(15),
                                  border: Border.all(
                                      color:
                                          Color(0xFF9B9B9B).withOpacity(0.20)),
                                ),
                                child: TextField(
                                  decoration: InputDecoration(
                                    prefixIcon: Icon(Icons.search,
                                        color: grey9B9B, size: 20),
                                    hintText:
                                        "Search Name, Phone Number , ID, Building Name",
                                    hintStyle: TextStyle(
                                        color: grey9B9B, fontSize: 14),
                                    filled: true,
                                    fillColor: Colors.transparent,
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
                            ),
                          ],
                        ),
                        sizedBoxHT15,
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
                                      style: GoogleFonts.poppins(
                                          fontSize: 12,
                                          color: grey8181,
                                          fontWeight: FontWeight.w400),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                        Consumer<GeneralProvider>(
                          builder: (context, gmValue, _) {
                            final selectedIndex =
                                gmValue.selectedSalesIndexPhoneOrder;
                            if (selectedIndex == 0) {
                              return PendingOrders(context);
                            } else if (selectedIndex == 1) {
                              return PendingOrders(context);
                            } else if (selectedIndex == 2) {
                              return cancelledOrders(context);
                            }
                            return const SizedBox();
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildToggleButton(BuildContext context, int index, String text,
      {int? count}) {
    final branchController = Provider.of<GeneralProvider>(context);
    final isSelected = branchController.selectedSalesIndexPhoneOrder == index;

    return GestureDetector(
      onTap: () {
        branchController.updateSelectedSalesIndexPhoneOrder(index);
      },
      child: Container(
        height: 40,
        // width: 150,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF3F51B5) : Colors.grey[100],
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              text,
              style: TextStyle(
                  color: isSelected ? Colors.white : Colors.black,
                  fontWeight: FontWeight.w500,
                  fontSize: 14),
            ),
            if (count != null) ...[
              const SizedBox(width: 8),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 15, vertical: 2),
                decoration: BoxDecoration(
                  color: isSelected
                      ? Colors.white.withOpacity(0.2)
                      : Colors.grey[300],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  count.toString(),
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.black,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

Widget PendingOrders(BuildContext context) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  return ListView.builder(
    shrinkWrap: true,
    itemCount: 6,
    itemBuilder: (context, index) {
      return Container(
        margin: EdgeInsets.only(bottom: 10),
        padding: EdgeInsets.all(width / 160),
        decoration: BoxDecoration(
            color: whiteFFFF,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: greyEBEB)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 180,
                  padding: EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                  decoration: BoxDecoration(
                      color: blueF3FF,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: whiteEBEB)),
                  child: Row(
                    children: [
                      Icon(CupertinoIcons.person, color: blue3F9D, size: 12),
                      SizedBox(
                        width: width / 192,
                      ),
                      Text_Widget(
                          text: 'Residence Costumer',
                          fontSize: 10,
                          color: blue3F9D)
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                  decoration: BoxDecoration(
                    color: blueF3FF,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Row(
                    children: [
                      Image.asset(
                        "assets/web/icons/acute.png",
                        scale: 4,
                      ),
                      SizedBox(
                        width: width / 192,
                      ),
                      Text_Widget(
                        text: '12:30 PM',
                        fontSize: 10,
                        color: black1111,
                        fontweight: FontWeight.w400,
                      )
                    ],
                  ),
                )
              ],
            ),
            SizedBox(
              height: height / 94,
            ),
            Row(
              children: [
                Image(
                  image: AssetImage('assets/icons/person2_Icon.png'),
                  width: 12,
                ),
                SizedBox(
                  width: width / 192,
                ),
                Text_Widget(
                  text: 'Muhammed Irfan',
                  fontSize: 16,
                  fontweight: wt500,
                )
              ],
            ),
            SizedBox(
              height: height / 75,
            ),
            Row(
              children: [
                Icon(
                  Icons.corporate_fare_outlined,
                  color: black0000,
                  size: 12,
                ),
                SizedBox(
                  width: width / 192,
                ),
                Text_Widget(
                  text: 'Shadiya Buliding - 101 A',
                  fontSize: 16,
                  fontweight: wt500,
                ),
              ],
            ),
            SizedBox(
              height: height / 75,
            ),
            Row(
              children: [
                Icon(
                  Icons.phone_outlined,
                  color: black0000,
                  size: 12,
                ),
                SizedBox(
                  width: width / 192,
                ),
                Text_Widget(
                  text: '055 748 3347',
                  fontSize: 16,
                  fontweight: wt500,
                ),
              ],
            ),
            SizedBox(
              height: height / 95,
            ),
            Row(
              children: [
                Expanded(
                  child: Row(
                    children: [
                      SizedBox(
                        child: Row(
                          children: [
                            Image(
                              image: AssetImage('assets/web/icons/idIcon.png'),
                              width: 12,
                            ),
                            SizedBox(
                              width: width / 192,
                            ),
                            Text_Widget(
                              text: 'ID987654',
                              fontSize: 16,
                              fontweight: wt500,
                            )
                          ],
                        ),
                      ),
                      SizedBox(
                        width: width / 60,
                      ),
                      SizedBox(
                        child: Row(
                          children: [
                            Image(
                              image: AssetImage('assets/icons/img.png'),
                              width: 12,
                            ),
                            SizedBox(
                              width: width / 192,
                            ),
                            Text_Widget(
                              text: '6.5 AED',
                              fontSize: 16,
                              fontweight: wt500,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                //SizedBox(width: width / 80,),
                Expanded(
                  child: SizedBox(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Image.asset(
                              'assets/mapButton.png',
                              scale: 3,
                            ),
                            sizedBoxWT20,
                            Image.asset(
                              'assets/whatsAppButton.png',
                              scale: 3,
                            ),
                            sizedBoxWT20,
                            Image.asset(
                              'assets/callButton.png',
                              scale: 3,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
            SizedBox(
              height: height / 75,
            ),
            Row(
              children: [
                SizedBox(
                  child: Row(
                    children: [
                      Image(
                        image: AssetImage('assets/icons/bottleOutlined.png'),
                        width: 10,
                      ),
                      SizedBox(
                        width: width / 192,
                      ),
                      Text_Widget(
                        text: '2',
                        fontSize: 14,
                        fontweight: wt500,
                      )
                    ],
                  ),
                ),
                SizedBox(
                  width: width / 80,
                ),
                SizedBox(
                  child: Row(
                    children: [
                      Icon(
                        CupertinoIcons.square_stack_3d_up,
                        color: black0000,
                        size: 12,
                      ),
                      SizedBox(
                        width: width / 192,
                      ),
                      Text_Widget(
                        text: '5',
                        fontSize: 14,
                        fontweight: wt500,
                      )
                    ],
                  ),
                ),
                SizedBox(
                  width: width / 80,
                ),
                SizedBox(
                  child: Row(
                    children: [
                      Icon(
                        Icons.bed_outlined,
                        color: black0000,
                        size: 12,
                      ),
                      SizedBox(
                        width: width / 192,
                      ),
                      Text_Widget(
                        text: '306',
                        fontSize: 14,
                        fontweight: wt500,
                      )
                    ],
                  ),
                ),
                SizedBox(
                  width: width / 80,
                ),
                SizedBox(
                  child: Row(
                    children: [
                      Image(
                        image: AssetImage('assets/icons/location.png'),
                        width: 12,
                      ),
                      SizedBox(
                        width: width / 192,
                      ),
                      Text_Widget(
                        text: 'Ajman',
                        fontSize: 14,
                        fontweight: wt500,
                      )
                    ],
                  ),
                ),
                SizedBox(
                  width: width / 80,
                ),
                SizedBox(
                  child: Row(
                    children: [
                      Image(
                        image: AssetImage('assets/icons/route-03New.png'),
                        color: black0000,
                        width: 12,
                      ),
                      SizedBox(
                        width: width / 192,
                      ),
                      Text_Widget(
                        text: '2',
                        fontSize: 14,
                        fontweight: wt500,
                      )
                    ],
                  ),
                ),
                SizedBox(
                  width: width / 80,
                ),
                Spacer(),
                Text_Widget(
                  text: '05-07-2024',
                  fontSize: 14,
                  fontweight: wt500,
                )
              ],
            ),
          ],
        ),
      );
    },
  );
}

Widget cancelledOrders(BuildContext context) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  return ListView.builder(
    shrinkWrap: true,
    itemCount: 6,
    itemBuilder: (context, index) {
      return Container(
        margin: EdgeInsets.only(bottom: 10),
        padding: EdgeInsets.all(width / 160),
        decoration: BoxDecoration(
            color: whiteFFFF,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: greyEBEB)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 180,
                  padding: EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                  decoration: BoxDecoration(
                      color: blueF3FF,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: whiteEBEB)),
                  child: Row(
                    children: [
                      Icon(CupertinoIcons.person, color: blue3F9D, size: 12),
                      SizedBox(
                        width: width / 192,
                      ),
                      Text_Widget(
                          text: 'Residence Costumer',
                          fontSize: 10,
                          color: blue3F9D)
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                  decoration: BoxDecoration(
                    color: blueF3FF,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Row(
                    children: [
                      Image.asset(
                        "assets/web/icons/acute.png",
                        scale: 4,
                      ),
                      SizedBox(
                        width: width / 192,
                      ),
                      Text_Widget(
                        text: '12:30 PM',
                        fontSize: 10,
                        color: black1111,
                        fontweight: FontWeight.w400,
                      )
                    ],
                  ),
                )
              ],
            ),
            SizedBox(
              height: height / 100,
            ),
            Text_Widget(
              text: 'Cancelled Reason',
              fontSize: 9,
              fontweight: wt400,
              color: grey5454,
            ),
            Text_Widget(
              text: 'The product failed quality checks before dispatch.',
              fontSize: 9,
              fontweight: wt400,
              color: redFF0000,
            ),
            SizedBox(
              height: height / 150,
            ),
            Row(
              children: [
                Image(
                  image: AssetImage('assets/icons/person2_Icon.png'),
                  width: 12,
                ),
                SizedBox(
                  width: width / 192,
                ),
                Text_Widget(
                  text: 'Muhammed Irfan',
                  fontSize: 16,
                  fontweight: wt500,
                )
              ],
            ),
            SizedBox(
              height: height / 75,
            ),
            Row(
              children: [
                Icon(
                  Icons.corporate_fare_outlined,
                  color: black0000,
                  size: 12,
                ),
                SizedBox(
                  width: width / 192,
                ),
                Text_Widget(
                  text: 'Shadiya Buliding - 101 A',
                  fontSize: 16,
                  fontweight: wt500,
                ),
              ],
            ),
            SizedBox(
              height: height / 75,
            ),
            Row(
              children: [
                Icon(
                  Icons.phone_outlined,
                  color: black0000,
                  size: 12,
                ),
                SizedBox(
                  width: width / 192,
                ),
                Text_Widget(
                  text: '055 748 3347',
                  fontSize: 16,
                  fontweight: wt500,
                ),
              ],
            ),
            SizedBox(
              height: height / 95,
            ),
            Row(
              children: [
                Expanded(
                  child: Row(
                    children: [
                      SizedBox(
                        child: Row(
                          children: [
                            Image(
                              image: AssetImage('assets/web/icons/idIcon.png'),
                              width: 12,
                            ),
                            SizedBox(
                              width: width / 192,
                            ),
                            Text_Widget(
                              text: 'ID987654',
                              fontSize: 16,
                              fontweight: wt500,
                            )
                          ],
                        ),
                      ),
                      SizedBox(
                        width: width / 60,
                      ),
                      SizedBox(
                        child: Row(
                          children: [
                            Image(
                              image: AssetImage('assets/icons/img.png'),
                              width: 12,
                            ),
                            SizedBox(
                              width: width / 192,
                            ),
                            Text_Widget(
                              text: '6.5 AED',
                              fontSize: 16,
                              fontweight: wt500,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                //SizedBox(width: width / 80,),
                Expanded(
                  child: SizedBox(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Image.asset(
                              'assets/mapButton.png',
                              scale: 3,
                            ),
                            sizedBoxWT20,
                            Image.asset(
                              'assets/whatsAppButton.png',
                              scale: 3,
                            ),
                            sizedBoxWT20,
                            Image.asset(
                              'assets/callButton.png',
                              scale: 3,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
            SizedBox(
              height: height / 75,
            ),
            Row(
              children: [
                SizedBox(
                  child: Row(
                    children: [
                      Image(
                        image: AssetImage('assets/icons/bottleOutlined.png'),
                        width: 10,
                      ),
                      SizedBox(
                        width: width / 192,
                      ),
                      Text_Widget(
                        text: '2',
                        fontSize: 14,
                        fontweight: wt500,
                      )
                    ],
                  ),
                ),
                SizedBox(
                  width: width / 80,
                ),
                SizedBox(
                  child: Row(
                    children: [
                      Icon(
                        CupertinoIcons.square_stack_3d_up,
                        color: black0000,
                        size: 12,
                      ),
                      SizedBox(
                        width: width / 192,
                      ),
                      Text_Widget(
                        text: '5',
                        fontSize: 14,
                        fontweight: wt500,
                      )
                    ],
                  ),
                ),
                SizedBox(
                  width: width / 80,
                ),
                SizedBox(
                  child: Row(
                    children: [
                      Icon(
                        Icons.bed_outlined,
                        color: black0000,
                        size: 12,
                      ),
                      SizedBox(
                        width: width / 192,
                      ),
                      Text_Widget(
                        text: '306',
                        fontSize: 14,
                        fontweight: wt500,
                      )
                    ],
                  ),
                ),
                SizedBox(
                  width: width / 80,
                ),
                SizedBox(
                  child: Row(
                    children: [
                      Image(
                        image: AssetImage('assets/icons/location.png'),
                        width: 12,
                      ),
                      SizedBox(
                        width: width / 192,
                      ),
                      Text_Widget(
                        text: 'Ajman',
                        fontSize: 14,
                        fontweight: wt500,
                      )
                    ],
                  ),
                ),
                SizedBox(
                  width: width / 80,
                ),
                SizedBox(
                  child: Row(
                    children: [
                      Image(
                        image: AssetImage('assets/icons/route-03New.png'),
                        color: black0000,
                        width: 12,
                      ),
                      SizedBox(
                        width: width / 192,
                      ),
                      Text_Widget(
                        text: '2',
                        fontSize: 14,
                        fontweight: wt500,
                      )
                    ],
                  ),
                ),
                SizedBox(
                  width: width / 80,
                ),
                Spacer(),
                Text_Widget(
                  text: '05-07-2024',
                  fontSize: 14,
                  fontweight: wt500,
                )
              ],
            ),
          ],
        ),
      );
    },
  );
}
