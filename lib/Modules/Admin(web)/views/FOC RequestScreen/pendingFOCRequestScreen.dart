import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_web_controller.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/views/customersScreen/customerDetailScreenForAdmin.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class Pendingfocrequestscreen extends StatelessWidget {
  Pendingfocrequestscreen({super.key});
  List<String> customerNames = [
    'Muhammed Irfan',
    'Omar Khalid',
    'Zainab Ali',
  ];
  List<String> enquiryBy = [
    'Sales Executive',
    'Call Center',
    'Sales Man',
  ];
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenProviderForAdmin>(context);

    final dateProvider = Provider.of<AdminProviderTwo>(context);
    return ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: provider.customersCount,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: InkWell(
              onTap: () {
                callNext(CustomerDetailsForAdmin(adminName: '',adminPhone: '',), context);
              },
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: whiteEBEB)),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Image.asset(
                                      'assets/icons/personWithCircle.png',
                                      width: 25),
                                  sizedBoxWT10,
                                  Text(customerNames[index],
                                      style: GoogleFonts.poppins(
                                          textStyle: TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w500,
                                              color: black0000))),
                                ],
                              ),
                              sizedBoxHT10,
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Image.asset(
                                          'assets/icons/buildingblackicon.png',
                                          width: 25),
                                      sizedBoxWT10,
                                      Text('Shadiya Building',
                                          style: GoogleFonts.poppins(
                                              textStyle: TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: wt600,
                                                  color: black1111))),
                                    ],
                                  ),
                                ],
                              ),
                              sizedBoxHT10,
                              SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  children: _buildDetailsRow(),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Column(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                  color: blueF3FF,
                                  borderRadius: BorderRadius.circular(15)),
                              padding: EdgeInsets.symmetric(
                                  vertical: 5, horizontal: 10),
                              child: Row(
                                children: [
                                  Icon(
                                    size: 14,
                                    Icons.person_outline,
                                    color: blue3F9D,
                                  ),
                                  Text('  Residence Customer',
                                      style: GoogleFonts.poppins(
                                          textStyle: TextStyle(
                                              fontSize: 11, color: blue3F9D))),
                                ],
                              ),
                            ),
                            sizedBoxHT25,
                            Row(
                              children: [
                                Image.asset(
                                  'assets/mapButton.png',
                                  scale: 2.5,
                                ),
                                sizedBoxWT8,
                                Image.asset(
                                  'assets/whatsAppButton.png',
                                  scale: 2.5,
                                ),
                                sizedBoxWT8,
                                Image.asset(
                                  'assets/callButton.png',
                                  scale: 2.5,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                    sizedBoxHT20,
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Expanded(
                                child: Column(
                                  children: [
                                    Row(
                                      children: [
                                        Expanded(
                                          flex: 1,
                                          child: Text_Widget(
                                              text: 'Complaint',
                                              fontSize: 16,
                                              fontweight: wt400,
                                              color: grey5454),
                                        ),
                                        Expanded(
                                          flex: 2,
                                          child: Text_Widget(
                                            text: 'Leak',
                                            fontSize: 16,
                                            fontweight: wt500,
                                          ),
                                        )
                                      ],
                                    ),
                                    sizedBoxHT25,
                                    Row(
                                      children: [
                                        Expanded(
                                          flex: 1,
                                          child: Text_Widget(
                                              text: 'Complaint Brief',
                                              fontSize: 16,
                                              fontweight: wt400,
                                              color: grey5454),
                                        ),
                                        Expanded(
                                          flex: 2,
                                          child: Text_Widget(
                                            text: 'The Bottle Bottom Leaking',
                                            fontSize: 16,
                                            fontweight: wt500,
                                          ),
                                        )
                                      ],
                                    ),
                                    sizedBoxHT25,
                                    Row(
                                      children: [
                                        Expanded(
                                          flex: 1,
                                          child: Text_Widget(
                                              text: 'Requested By',
                                              fontSize: 16,
                                              fontweight: wt400,
                                              color: grey5454),
                                        ),
                                        Expanded(
                                          flex: 2,
                                          child: Row(
                                            children: [
                                              Text_Widget(
                                                text: 'CC Agent',
                                                fontSize: 16,
                                                fontweight: wt500,
                                              ),
                                              sizedBoxWT15,
                                              Text_Widget(
                                                text: 'Rahman',
                                                fontSize: 16,
                                                fontweight: wt400,
                                              ),
                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              sizedBoxWT15,
                              Text_Widget(
                                text: '20/05/2024/10:56 AM',
                                fontSize: 14,
                                fontweight: wt500,
                              )
                            ],
                          ),
                        ),
                        sizedBoxWT20,
                        Expanded(
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text_Widget(
                                    text: 'Five Gallon Bottle',
                                    fontSize: 16,
                                    fontweight: wt600,
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      // Decrement Button
                                      ElevatedButton(
                                        onPressed: () =>
                                            provider.decrement(index),
                                        style: ElevatedButton.styleFrom(
                                          shape: const CircleBorder(),
                                          backgroundColor: blueF3FF,
                                          foregroundColor: blue3F9D,
                                        ),
                                        child: const Icon(Icons.remove),
                                      ),
                                      const SizedBox(width: 5),
                                      // Counter Display
                                      Text(
                                        '${provider.getCounter(index)}', // Display the counter at the index
                                        style: const TextStyle(fontSize: 24),
                                      ),
                                      const SizedBox(width: 5),
                                      // Increment Button
                                      ElevatedButton(
                                        onPressed: () =>
                                            provider.increment(index),
                                        style: ElevatedButton.styleFrom(
                                          shape: const CircleBorder(),
                                          backgroundColor: blueF3FF,
                                          foregroundColor: blue3F9D,
                                        ),
                                        child: const Icon(Icons.add),
                                      ),
                                    ],
                                  )
                                ],
                              ),
                              sizedBoxHT20,
                              PrimaryButton_Widget(
                                  backgroundColor: blue8ED0,
                                  width: double.maxFinite,
                                  text: 'Approve',
                                  onPressed: () {})
                            ],
                          ),
                        )
                      ],
                    )
                  ],
                ),
              ),
            ),
          );
        });
  }

  List<Widget> _buildDetailsRow() {
    final List<Map<String, dynamic>> details = [
      {
        'icon': 'assets/icons/call.png',
        'text': '055 748 3347',
        'isBlue': false
      },
      {
        'icon': 'assets/icons/emptyGallonBottleNew.png',
        'text': '2',
        'isBlue': false
      },
      {'icon': 'assets/icons/floor.png', 'text': '5', 'isBlue': false},
      {'icon': 'assets/images/bed.png', 'text': '306', 'isBlue': false},
      {'icon': 'assets/images/location.png', 'text': 'Ajman', 'isBlue': true},
      {'icon': 'assets/icons/routeIcon.png', 'text': '109', 'isBlue': false},
      {
        'icon': 'assets/icons/customer id.png',
        'text': '987654',
        'isBlue': false
      },
      {'icon': 'assets/icons/price.png', 'text': '6.5 AED', 'isBlue': false},
    ];

    return details
        .expand((detail) => [
              Image.asset(
                detail['icon'],
                width: 25,
                color: detail['isBlue'] ? blue8ED0 : null,
              ),
              sizedBoxWT5,
              Text(detail['text'],
                  style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: detail['isBlue'] ? blue8ED0 : black1111,
                    ),
                  )),
              sizedBoxWT10,
            ])
        .toList();
  }
}
