import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../controllers/dashboardScreenControllerForAdmin.dart';

class Lostadjustmenttabscreen extends StatelessWidget {
  const Lostadjustmenttabscreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenProviderForAdmin>(context);
    return Container(
      child: Column(
        children: [
          _getMissingTabScreen(
              provider.selectedCompanyAdjustmentTabTwo, context)
        ],
      ),
    );
  }
}

Widget _getMissingTabScreen(String category, BuildContext context) {
  switch (category) {
    case "Pending":
      return PendingLostAdjustmentScreen();
    case "Approved":
      return ApprovedLostAdjustmentScreen();
    case "Rejected":
      return RejectedLostAdjustmentScreen();
    default:
      return const Center(child: Text("No Data Available"));
  }
}

class RejectedLostAdjustmentScreen extends StatelessWidget {
  const RejectedLostAdjustmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenProviderForAdmin>(context);
    var width = MediaQuery.of(context).size.width;
    var amount = 40;
    var lostAmount = 40;
    var totalAmount = amount - lostAmount;
    return Column(
      children: [
        LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
          return ListView.builder(
            itemCount: 3,
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: whiteEBEB),
                    color: whiteFFFF,
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Text_Widget(
                            text: '20 AED / Bottle',
                            color: blue3F9D,
                            fontSize: 16,
                            fontweight: wt500,
                          ),
                          Spacer(),
                          Text_Widget(
                            text: '$amount AED',
                            color: Colors.red,
                            fontSize: 14,
                            fontweight: wt400,
                          ),
                          Text_Widget(
                            text: ' - ',
                            color: grey5454,
                            fontSize: 14,
                            fontweight: wt400,
                          ),
                          Text_Widget(
                            text: '$lostAmount AED ',
                            color: Colors.green,
                            fontSize: 14,
                            fontweight: wt400,
                          ),
                          Text_Widget(
                            text: '= $totalAmount AED',
                            color: grey5454,
                            fontSize: 14,
                            fontweight: wt400,
                          )
                        ],
                      ),
                      sizedBoxHT10,
                      Row(
                        children: [
                          Row(
                            children: [
                              Image.asset(
                                'assets/images/location.png',
                                width: 24,
                                height: 24,
                                color: black1111,
                              ),
                              sizedBoxWT5,
                              Text_Widget(
                                text: 'Dubai',
                                fontSize: 14,
                                fontweight: wt600,
                                color: black1111,
                              )
                            ],
                          ),
                          sizedBoxWT15,
                          Row(
                            children: [
                              Image.asset(
                                'assets/icons/routeIcon.png',
                                width: 24,
                                height: 24,
                                color: black1111,
                              ),
                              sizedBoxWT5,
                              Text_Widget(
                                text: 'Route 109',
                                fontSize: 14,
                                fontweight: wt600,
                                color: black1111,
                              )
                            ],
                          ),
                          sizedBoxWT15,
                          Row(
                            children: [
                              Image.asset(
                                'assets/icons/person.png',
                                scale: 1.6,
                                width: 24,
                                height: 24,
                                color: black1111,
                              ),
                              sizedBoxWT5,
                              Text_Widget(
                                text: 'Rahman Ali',
                                fontSize: 14,
                                fontweight: wt600,
                                color: black1111,
                              )
                            ],
                          ),
                          Spacer(),
                          Row(
                            children: _buildDetailsRowSmall(),
                          ),
                        ],
                      ),
                      sizedBoxHT10,
                      Row(
                        children: [
                          Expanded(
                            child: Row(
                              children: _buildDetailsRow(),
                            ),
                          ),
                          Expanded(
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                vertical: 8.5,
                                horizontal: 92.5,
                              ),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  border:
                                      Border.all(color: grey5454, width: 0.6)),
                              child: Center(
                                  child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    'assets/images/pdf_Img.png',
                                    scale: 1.5,
                                  ),
                                  sizedBoxWT15,
                                  Text_Widget(
                                    text: 'Agreement PDF',
                                    fontSize: 14,
                                    fontweight: wt600,
                                  ),
                                ],
                              )),
                            ),
                          ),
                        ],
                      ),
                      sizedBoxHT10,
                      Row(
                        children: [
                          Text_Widget(
                            text: 'Remark : ',
                            fontSize: 14,
                            fontweight: wt500,
                            color: grey5454,
                          ),
                          Text_Widget(
                            text: 'Remark Content ........................',
                            fontSize: 14,
                            fontweight: wt500,
                          )
                        ],
                      )
                    ],
                  ),
                ),
              );
            },
          );
        })
      ],
    );
  }

  List<Widget> _buildDetailsRowSmall() {
    final List<Map<String, dynamic>> details = [
      {
        'icon': 'assets/web/icons/personWithCircle.png',
        'text': 'Muhammed Ali',
        'isBlue': false
      },
      {
        'icon': 'assets/icons/call.png',
        'text': '055 748 3347',
        'isBlue': false
      },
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

  List<Widget> _buildDetailsRow() {
    final List<Map<String, dynamic>> details = [
      {
        'icon': 'assets/icons/buildingblackicon.png',
        'text': 'Shadiya Building - 101A',
        'isBlue': false
      },
      {
        'icon': 'assets/web/icons/emptyGallonBottleNew.png',
        'text': '2',
        'isBlue': false
      },
      {'icon': 'assets/icons/routeIcon.png', 'text': '109', 'isBlue': false},
      {'icon': 'assets/icons/floor.png', 'text': '5', 'isBlue': false},
      {'icon': 'assets/images/bed.png', 'text': '306', 'isBlue': false},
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
              sizedBoxWT25,
            ])
        .toList();
  }
}

class PendingLostAdjustmentScreen extends StatelessWidget {
  const PendingLostAdjustmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenProviderForAdmin>(context);
    var width = MediaQuery.of(context).size.width;
    var amount = 40;
    var lostAmount = 40;
    var totalAmount = amount - lostAmount;
    return Column(
      children: [
        LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
          return ListView.builder(
            itemCount: 3,
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: whiteEBEB),
                    color: whiteFFFF,
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Text_Widget(
                            text: '20 AED / Bottle',
                            color: blue3F9D,
                            fontSize: 16,
                            fontweight: wt500,
                          ),
                          Spacer(),
                          Text_Widget(
                            text: '$amount AED',
                            color: Colors.red,
                            fontSize: 14,
                            fontweight: wt400,
                          ),
                          Text_Widget(
                            text: ' - ',
                            color: grey5454,
                            fontSize: 14,
                            fontweight: wt400,
                          ),
                          Text_Widget(
                            text: '$lostAmount AED ',
                            color: Colors.green,
                            fontSize: 14,
                            fontweight: wt400,
                          ),
                          Text_Widget(
                            text: '= $totalAmount AED',
                            color: grey5454,
                            fontSize: 14,
                            fontweight: wt400,
                          )
                        ],
                      ),
                      sizedBoxHT10,
                      Row(
                        children: [
                          Row(
                            children: [
                              Image.asset(
                                'assets/images/location.png',
                                width: 24,
                                height: 24,
                                color: black1111,
                              ),
                              sizedBoxWT5,
                              Text_Widget(
                                text: 'Dubai',
                                fontSize: 14,
                                fontweight: wt600,
                                color: black1111,
                              )
                            ],
                          ),
                          sizedBoxWT15,
                          Row(
                            children: [
                              Image.asset(
                                'assets/icons/routeIcon.png',
                                width: 24,
                                height: 24,
                                color: black1111,
                              ),
                              sizedBoxWT5,
                              Text_Widget(
                                text: 'Route 109',
                                fontSize: 14,
                                fontweight: wt600,
                                color: black1111,
                              )
                            ],
                          ),
                          sizedBoxWT15,
                          Row(
                            children: [
                              Image.asset(
                                'assets/icons/person.png',
                                scale: 1.6,
                                width: 24,
                                height: 24,
                                color: black1111,
                              ),
                              sizedBoxWT5,
                              Text_Widget(
                                text: 'Rahman Ali',
                                fontSize: 14,
                                fontweight: wt600,
                                color: black1111,
                              )
                            ],
                          ),
                          Spacer(),
                          Row(
                            children: _buildDetailsRowSmall(),
                          ),
                        ],
                      ),
                      sizedBoxHT10,
                      Row(
                        children: _buildDetailsRow(),
                      ),
                      sizedBoxHT10,
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                vertical: 8.5,
                                horizontal: 92.5,
                              ),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  border:
                                      Border.all(color: grey5454, width: 0.6)),
                              child: Center(
                                  child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    'assets/images/pdf_Img.png',
                                    scale: 1.5,
                                  ),
                                  sizedBoxWT15,
                                  Text_Widget(
                                    text: 'Agreement PDF',
                                    fontSize: 14,
                                    fontweight: wt600,
                                  ),
                                ],
                              )),
                            ),
                          ),
                          SizedBox(width: 25),
                          Expanded(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                      vertical: 8.5,
                                      horizontal: 92.5,
                                    ),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(28),
                                        border: Border.all(
                                            color: grey5454, width: 0.6)),
                                    child: Center(
                                        child: Text_Widget(
                                      text: 'Reject',
                                      fontSize: 14,
                                      fontweight: wt600,
                                      color: red3B30,
                                    )),
                                  ),
                                ),
                                SizedBox(width: 25),
                                Expanded(
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                      vertical: 8.5,
                                      horizontal: 92.5,
                                    ),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(28),
                                        border: Border.all(
                                            color: grey5454, width: 0.6)),
                                    child: Center(
                                        child: Text_Widget(
                                      text: 'Approve',
                                      fontSize: 14,
                                      fontweight: wt600,
                                      color: greenC759,
                                    )),
                                  ),
                                )
                              ],
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              );
            },
          );
        })
      ],
    );
  }

  List<Widget> _buildDetailsRowSmall() {
    final List<Map<String, dynamic>> details = [
      {
        'icon': 'assets/web/icons/personWithCircle.png',
        'text': 'Muhammed Ali',
        'isBlue': false
      },
      {
        'icon': 'assets/icons/call.png',
        'text': '055 748 3347',
        'isBlue': false
      },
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

  List<Widget> _buildDetailsRow() {
    final List<Map<String, dynamic>> details = [
      {
        'icon': 'assets/icons/buildingblackicon.png',
        'text': 'Shadiya Building - 101A',
        'isBlue': false
      },
      {
        'icon': 'assets/web/icons/emptyGallonBottleNew.png',
        'text': '2',
        'isBlue': false
      },
      {'icon': 'assets/icons/routeIcon.png', 'text': '109', 'isBlue': false},
      {'icon': 'assets/icons/floor.png', 'text': '5', 'isBlue': false},
      {'icon': 'assets/images/bed.png', 'text': '306', 'isBlue': false},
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
              sizedBoxWT25,
            ])
        .toList();
  }
}

class ApprovedLostAdjustmentScreen extends StatelessWidget {
  const ApprovedLostAdjustmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenProviderForAdmin>(context);
    var width = MediaQuery.of(context).size.width;
    var amount = 40;
    var lostAmount = 40;
    var totalAmount = amount - lostAmount;
    return Column(
      children: [
        LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
          return ListView.builder(
            itemCount: 3,
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: whiteEBEB),
                    color: whiteFFFF,
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Text_Widget(
                            text: '20 AED / Bottle',
                            color: blue3F9D,
                            fontSize: 16,
                            fontweight: wt500,
                          ),
                          Spacer(),
                          Text_Widget(
                            text: '$amount AED',
                            color: Colors.red,
                            fontSize: 14,
                            fontweight: wt400,
                          ),
                          Text_Widget(
                            text: ' - ',
                            color: grey5454,
                            fontSize: 14,
                            fontweight: wt400,
                          ),
                          Text_Widget(
                            text: '$lostAmount AED ',
                            color: Colors.green,
                            fontSize: 14,
                            fontweight: wt400,
                          ),
                          Text_Widget(
                            text: '= $totalAmount AED',
                            color: grey5454,
                            fontSize: 14,
                            fontweight: wt400,
                          )
                        ],
                      ),
                      sizedBoxHT10,
                      Row(
                        children: [
                          Row(
                            children: [
                              Image.asset(
                                'assets/images/location.png',
                                width: 24,
                                height: 24,
                                color: black1111,
                              ),
                              sizedBoxWT5,
                              Text_Widget(
                                text: 'Dubai',
                                fontSize: 14,
                                fontweight: wt600,
                                color: black1111,
                              )
                            ],
                          ),
                          sizedBoxWT15,
                          Row(
                            children: [
                              Image.asset(
                                'assets/icons/routeIcon.png',
                                width: 24,
                                height: 24,
                                color: black1111,
                              ),
                              sizedBoxWT5,
                              Text_Widget(
                                text: 'Route 109',
                                fontSize: 14,
                                fontweight: wt600,
                                color: black1111,
                              )
                            ],
                          ),
                          sizedBoxWT15,
                          Row(
                            children: [
                              Image.asset(
                                'assets/icons/person.png',
                                scale: 1.6,
                                width: 24,
                                height: 24,
                                color: black1111,
                              ),
                              sizedBoxWT5,
                              Text_Widget(
                                text: 'Rahman Ali',
                                fontSize: 14,
                                fontweight: wt600,
                                color: black1111,
                              )
                            ],
                          ),
                          Spacer(),
                          Row(
                            children: _buildDetailsRowSmall(),
                          ),
                        ],
                      ),
                      sizedBoxHT10,
                      Row(
                        children: [
                          Expanded(
                            child: Row(
                              children: _buildDetailsRow(),
                            ),
                          ),
                          Expanded(
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                vertical: 8.5,
                                horizontal: 92.5,
                              ),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  border:
                                      Border.all(color: grey5454, width: 0.6)),
                              child: Center(
                                  child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    'assets/images/pdf_Img.png',
                                    scale: 1.5,
                                  ),
                                  sizedBoxWT15,
                                  Text_Widget(
                                    text: 'Agreement PDF',
                                    fontSize: 14,
                                    fontweight: wt600,
                                  ),
                                ],
                              )),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        })
      ],
    );
  }

  List<Widget> _buildDetailsRowSmall() {
    final List<Map<String, dynamic>> details = [
      {
        'icon': 'assets/web/icons/personWithCircle.png',
        'text': 'Muhammed Ali',
        'isBlue': false
      },
      {
        'icon': 'assets/icons/call.png',
        'text': '055 748 3347',
        'isBlue': false
      },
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

  List<Widget> _buildDetailsRow() {
    final List<Map<String, dynamic>> details = [
      {
        'icon': 'assets/icons/buildingblackicon.png',
        'text': 'Shadiya Building - 101A',
        'isBlue': false
      },
      {
        'icon': 'assets/web/icons/emptyGallonBottleNew.png',
        'text': '2',
        'isBlue': false
      },
      {'icon': 'assets/icons/routeIcon.png', 'text': '109', 'isBlue': false},
      {'icon': 'assets/icons/floor.png', 'text': '5', 'isBlue': false},
      {'icon': 'assets/images/bed.png', 'text': '306', 'isBlue': false},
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
              sizedBoxWT25,
            ])
        .toList();
  }
}
