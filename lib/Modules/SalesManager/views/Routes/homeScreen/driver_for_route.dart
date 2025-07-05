import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/SalesManager/controllers/driver_controller_for_salesmanager.dart';
import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Constants/my_functions.dart';
import '../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../Widgets/containerWidgets/bottleStatus_Widgets.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../drivers/views/driverInventory.dart';
import '../../drivers/views/driver_phone_order.dart';
import '../../drivers/views/salesman_assigned.dart';
import '../../drivers/views/stock_transfer.dart';
import 'edit_driver_for_route.dart';


class DriverForRoute extends StatelessWidget {
  String personName;
  List<String> routeNumber;
  DriverForRoute({super.key,required this.personName,required this.routeNumber});

  final List<String> petbottlesName = [
    '220 ml x 1 Carton',
    '330 ml x 24 Pcs',
    '500 ml x 24 Pcs',
    '1.5 Ltr x 12 Pcs',
  ];
  final List<String> petbottlesImg = [
    'assets/petBottles/220ml.png',
    'assets/petBottles/220ml.png',
    'assets/petBottles/220ml.png',
    'assets/petBottles/220ml.png',
    // 'assets/petBottles/b330ml.png',
    // 'assets/petBottles/b500ml.png',
    // 'assets/petBottles/b1.5l.png',
  ];
  final List<String> accessoriesName = [
    'Hot&Cool Dispenser',
    'Mini Water Dispenser',
    'Manual Pump',
    'Tissue 1x5 150 Doubly ply',
    'Bottle Rak',
  ];
  final List<String> accessoriesImg = [
    'assets/hot&Cool Dispenser.png',
    'assets/miniwaterdispenser.png',
    'assets/manual pump.png',
    'assets/Tissue.png',
    'assets/bottleRak.png',
  ];


  final List<String> petBottleCount = [
    '20',
    '40',
    '50',
    '80',
  ];
  final List<String> accessoriesCount = [
    '2',
    '3',
    '10',
    '20',
    '20'
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: const Appbar_Widget(title: "Drivers"),
      backgroundColor: whiteF4F4,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildDriverInfoCard(context, width,height),
            const SizedBox(height: 15),
            _buildActionButtons(context),
            const SizedBox(height: 15),
            const Bottlestatus_Widget(
              showDamagedSection: true,
              title: '5 Gallon Bottles - 50',
              filledCount: '30',
              emptyCount: '20',
              damagedCount: '0',
            ),
            const SizedBox(height: 10),
            _buildSectionTitle('Pet Bottles'),
            _buildList(petbottlesName, petbottlesImg, width, height,petBottleCount),
            const SizedBox(height: 10),
            _buildSectionTitle('Accessories'),
            _buildList(accessoriesName, accessoriesImg, width, height,accessoriesCount),
          ],
        ),
      ),
    );
  }

  Widget _buildDriverInfoCard(BuildContext context, double width,double height) {
    return Container(
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(14),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
      child: Column(
        children: [
          Row(
            children: [
              _buildDriverImage(width,height),
              const SizedBox(width: 5),
              _buildDriverDetails(width,context),
            ],
          ),
          const SizedBox(height: 10),
          _buildDriverRouteActions(),
        ],
      ),
    );
  }

  Widget _buildDriverImage(double width,double height) {
    return Container(
      height: height / 10,
      width: width / 4,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        image: const DecorationImage(
          image: AssetImage("assets/images/Ahsan.png"),
          fit: BoxFit.fill,
        ),
      ),
    );
  }

  Widget _buildDriverDetails(double width,BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text_Widget(
                    text: personName,
                    fontSize: 14,
                    fontweight: FontWeight.w500,
                    color: black1111,
                  ),
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: "EMP ID ",
                          style: GoogleFonts.poppins(
                            fontSize: 10,
                            color: grey5454,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        TextSpan(
                          text: "1030",
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            color: blue008E,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text_Widget(
                    text: "055 7483347",
                    fontSize: 10,
                    fontweight: FontWeight.w400,
                    color: grey5454,
                  ),
                  Text_Widget(
                    text: "EID 784 9876 1234567 1",
                    fontSize: 10,
                    fontweight: FontWeight.w400,
                    color: grey5454,
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  InkWell(
                    onTap: (){
                      callNext(const EditDriverForRoute(), context);
                    },
                    child: Image.asset(
                      "assets/images/edits.png",
                      scale: 3.5,
                    ),
                  ),
                  sizedBoxHT10,
                  Consumer<DriverProviderForSalesManager>(
                      builder: (context,lValue,child) {
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            InkWell(
                              onTap: () {
                                lValue.launchGoogleMaps();
                              },
                              child: Image.asset(
                                'assets/mapButton.png',
                                scale: 3,
                              ),
                            ),
                          SizedBox(width: 3,),
                            InkWell(
                              onTap: () {
                                lValue.launchWhatsApp();
                              },
                              child: Image.asset(
                                'assets/whatsAppButton.png',
                                scale: 3,
                              ),
                            ),
                            SizedBox(width: 3,),
                            InkWell(
                              onTap: () {
                                lValue.launchPhoneDialer();
                              },
                              child: Image.asset(
                                'assets/callButton.png',
                                scale: 3,
                              ),
                            ),
                          ],
                        );
                      }
                  ),
                ],
              ),

            ],
          ),

        ],
      ),
    );
  }

  Widget _buildDriverRouteActions() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          padding: const EdgeInsets.only(top: 1, left: 6, right: 6, bottom: 1),
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.only(
              topRight: Radius.circular(26),
              bottomRight: Radius.circular(26),
            ),
            color: blueDBF3,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text_Widget(
                text: "In charge Route",
                fontSize: 10,
                fontweight: FontWeight.w400,
                color: blue2C3F,
              ),
              sizedBoxWT5,
              ...routeNumber.map((route) {
                return  Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius:
                      BorderRadius.circular(18)),
                  child:  Center(
                    child: Text_Widget(
                      text: route,
                      fontSize: 12,
                      fontweight: FontWeight.w400,
                      color: Colors.black,
                    ),
                  ),
                );
              },).toList(),
            ],
          ),
        ),


      ],
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    final List<Map<String, dynamic>> actions = [
      {'icon': 'assets/icons/forward.png', 'label': 'Stock \nTransfer', 'page': const StockTransfer()},
      {'icon': Icons.phone, 'label': 'Phone \nOrders', 'page':  DriverPhoneOrder(userName: '',route: '',
        userDesignation: '',userPhone: '',userId:'' ,

      )},
      {'icon': 'assets/icons/user-switch.png', 'label': 'Salesman \nAssigned', 'page': const SalesmanAssigned()},
      {'icon': Icons.library_books, 'label': 'Inventory', 'page': DriverInventory()},
    ];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: whiteFFFF,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: actions.map((action) {
          return _buildActionButton(context, action);
        }).toList(),
      ),
    );
  }

  Widget _buildActionButton(BuildContext context, Map<String, dynamic> action) {
    return Column(
      children: [
        InkWell(
          onTap: () => callNext(action['page'], context),
          child: Container(
            height: 46,
            width: 46,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: blue008E,
            ),
            child: action['icon'] is IconData
                ? Icon(action['icon'], color: whiteFFFF)
                : Image.asset(action['icon'], scale: 3.5),
          ),
        ),
        const SizedBox(height: 5),
        Text_Widget(
          text: action['label'],
          fontSize: 11,
          fontweight: FontWeight.w400,
          color: black1111,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text_Widget(
      text: title,
      fontSize: font14,
      fontweight: wt600,
    );
  }

  Widget _buildList(List<String> names, List<String> images, double width, double height,List<String> count) {
    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: names.length,
      itemBuilder: (context, index) {

        return Container(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
          margin: const EdgeInsets.symmetric(vertical: 5),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: whiteFFFF,
          ),
          child: Row(
            children: [
              Container(
                height: height / 19,
                width: width / 8,
                margin: const EdgeInsets.only(right: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: whiteFFFF,
                  boxShadow: const [BoxShadow(color: grey0D0D, blurRadius: 1.5, offset: Offset(1, 2))],
                  image: DecorationImage(
                    image: AssetImage(images[index]),
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              Expanded(
                child: Text_Widget(
                  text: names[index],
                  fontSize: 12,
                  fontweight: wt400,
                  color: black1111,
                ),
              ),
              const Spacer(),
             Text_Widget(text:count[index], fontSize: 16,fontweight: wt600,color: black1111,),
            ],
          ),
        );
      },
    );
  }
}
