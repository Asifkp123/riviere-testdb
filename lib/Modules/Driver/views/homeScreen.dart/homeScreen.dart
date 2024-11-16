import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Driver/views/homeScreen.dart/views/phoneOrderScreen/phoneOrderScreen_Driver.dart';
import 'package:riviere/Modules/Salesman/views/currentStatusScreen/currentStatusScreen.dart';
import 'package:riviere/Modules/Salesman/views/currentStatusScreen/widgets/customAlertDialog1.dart';
import 'package:riviere/Modules/Salesman/views/currentStatusScreen/widgets/customAlertDialog2.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class HomeScreen_Driver extends StatefulWidget {
  const HomeScreen_Driver({super.key});

  @override
  State<HomeScreen_Driver> createState() => _HomeScreen_DriverState();
}

class _HomeScreen_DriverState extends State<HomeScreen_Driver> with TickerProviderStateMixin {
  bool _showAvatars = false;
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    Future.delayed(const Duration(seconds: 7), () {
      setState(() {
        _showAvatars = true;
      });
      _animationController.repeat(reverse: false);
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF7F7,
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 63.0),
        child: Stack(
          children: [
            InkWell(
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PhoneOrderScreen_Driver(),
                    ));
              },
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 0),
                width: 144,
                height: 48,
                decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 0, 142, 208),
                    borderRadius: BorderRadius.circular(49)),
                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.phone_outlined,
                        size: 16,
                        color: whiteFFFF,
                      ),
                      SizedBox(
                        width: 4,
                      ),
                      Text_Widget(
                        color: whiteFFFF,
                        text: "Phone Orders",
                        fontSize: 14,
                        fontweight: FontWeight.w600,
                      )
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
                top: 0,
                right: 0,
                child: CircleAvatar(
                  backgroundColor: redF575A,
                  radius: 10,
                  child: Center(
                    child: Text_Widget(
                      color: whiteFFFF,
                      text: "1",
                      fontSize: 10,
                    ),
                  ),
                ))
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(14.55),
        child: ListView(
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 16),
              decoration: BoxDecoration(
                  color: whiteFFFF, borderRadius: BorderRadius.circular(8)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      Text_Widget(
                        text: "Daily Closing Status : ",
                        fontSize: 14,
                        color: grey5454,
                        fontweight: FontWeight.w400,
                      ),
                      Text_Widget(
                        text: "Pending",
                        fontSize: 14,
                        color: orange9500,
                        fontweight: FontWeight.w400,
                      )
                    ],
                  ),
                  SizedBox(
                    height: 13,
                  ),
                  Row(
                    children: [
                      Image.asset("assets/icons/shortege_Icon.png", scale: 2),
                      SizedBox(
                        width: 4,
                      ),
                      Text_Widget(
                        text: "Shortage",
                        fontSize: 14,
                        color: black0000,
                        fontweight: FontWeight.w500,
                      )
                    ],
                  ),
                  SizedBox(
                    height: 16,
                  ),
                  SizedBox(
                    height: 26,
                    child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        shrinkWrap: true,
                        itemBuilder: (context, index) => Container(
                              height: 26,
                              padding: EdgeInsets.symmetric(horizontal: 5),
                              decoration: BoxDecoration(
                                  color: Color.fromARGB(255, 255, 232, 229),
                                  borderRadius: BorderRadius.circular(5)),
                              child: Center(
                                child: Row(
                                  children: [
                                    Text_Widget(
                                      text: "5 Gallone Bottle",
                                      fontSize: 13,
                                      fontweight: FontWeight.w500,
                                    ),
                                    Text_Widget(
                                      text: "2",
                                      fontSize: 13,
                                      fontweight: FontWeight.w500,
                                    )
                                  ],
                                ),
                              ),
                            ),
                        separatorBuilder: (context, index) => SizedBox(
                              width: 8,
                            ),
                        itemCount: 2),
                  )
                ],
              ),
            ),
            SizedBox(
              height: 24,
            ),
            Container(
              height: 108,
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 26),
              // margin: const EdgeInsets.symmetric(
              //   horizontal: 16,
              // ),
              decoration: BoxDecoration(
                  color: blue4E9E,
                  borderRadius: BorderRadius.circular(17),
                  image: const DecorationImage(
                    image: AssetImage('assets/bottleStatusBG_Img.png'),
                    fit: BoxFit.cover,
                  )
              ),
              child: Column(
                children: [
                  Text_Widget(
                    text: '5 Gallon Bottles - 50',
                    color: whiteFFFF,
                    fontSize: font14,
                    fontweight: wt600,
                  ),
                  sizedBoxHT10,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      SizedBox(
                        child: Row(
                          children: [
                            SizedBox(
                                height: 50,
                                child: const Image(
                                    image: AssetImage(
                                        'assets/bottleFilled_Img.png'))),
                            sizedBoxWT10,
                            SizedBox(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                    text: '30',
                                    fontSize: font14,
                                    fontweight: wt600,
                                    color: whiteFFFF,
                                  ),
                                  Text_Widget(
                                    text: 'Filled',
                                    fontSize: font12,
                                    color: whiteFFFF,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        child: Row(
                          children: [
                            SizedBox(
                                height: 50,
                                child: const Image(
                                    image: AssetImage(
                                        'assets/bottleEmpty_Img.png'))),
                            sizedBoxWT10,
                            SizedBox(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                    text: '20',
                                    fontSize: font14,
                                    fontweight: wt600,
                                    color: whiteFFFF,
                                  ),
                                  Text_Widget(
                                    text: 'Empty',
                                    fontSize: font12,
                                    color: whiteFFFF,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        child: Row(
                          children: [
                            SizedBox(
                                height: 50,
                                child: const Image(
                                    image: AssetImage(
                                        'assets/bottleDamage_Img.png'))),
                            sizedBoxWT10,
                            SizedBox(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                    text: '0',
                                    fontSize: font14,
                                    fontweight: wt600,
                                    color: whiteFFFF,
                                  ),
                                  Text_Widget(
                                    text: 'Damaged',
                                    fontSize: font12,
                                    color: whiteFFFF,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
            SizedBox(
              height: 20,
            ),
            Center(
              child: Stack(
                alignment: Alignment.center,
                children:[
                  Image.asset(
                    "assets/images/truck_gif-ezgif.com-loop-count.gif",
                  ),
                  if (_showAvatars)
                    Positioned(
                      bottom: 70,
                      left: 1,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: List.generate(4, (index) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12, ),
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  Image.asset(
                                    "assets/images/riveratruckcount_1-ezgif.com-loop-count.gif",
                                    width: 40,
                                    height: 40,
                                    fit: BoxFit.cover,
                                  ),
                                  // Text overlay on the GIF
                                  Text(
                                    "200\nTotal",
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 8,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                              ),
                            ),
                          );
                        }),
                      ),
                    ),
                ],
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Text_Widget(
              text: 'Pet Bottles',
              fontSize: font14,
              fontweight: wt600,
            ),
            SizedBox(
              height: 13,
            ),
            StatusCard(
                text: "Rivier Cup 200 ml",
                iconName: 'assets/icons/bottleCup.png',
                count: 2),
            SizedBox(
              height: 13,
            ),
            StatusCard(
                text: "Rivier 300 ml",
                iconName: 'assets/icons/smalBottle.png',
                count: 2),
            SizedBox(
              height: 13,
            ),
            StatusCard(
                text: "Rivier 500 ml",
                iconName: 'assets/icons/mediumBottle.png',
                count: 2),
            SizedBox(
              height: 13,
            ),
            StatusCard(
                text: "Rivier 1.5 Ltr",
                iconName: 'assets/icons/1lbottle.png',
                count: 2),
            SizedBox(
              height: 13,
            ),
            Text_Widget(
              text: 'Accessories',
              fontSize: font14,
              fontweight: wt600,
            ),
            SizedBox(
              height: 13,
            ),
            StatusCard(
                text: "Dispenser",
                iconName: 'assets/dispenser_Img.png',
                count: 2),
            SizedBox(
              height: 13,
            ),
            StatusCard(
                text: "Cooler", iconName: 'assets/icons/cooler.png', count: 2),
            SizedBox(
              height: 13,
            ),
            StatusCard(
                text: "Bottle Rak",
                iconName: 'assets/icons/bottleRak.png',
                count: 2),
            SizedBox(
              height: 13,
            ),
            StatusCard(
                text: "Cup Older",
                iconName: 'assets/icons/cupOlder.png',
                count: 2),
            SizedBox(
              height: 13,
            ),
            SpecialOrderSection(),
            SizedBox(
              height: 13,
            ),
            InkWell(
                onTap: () => SpecialOrderDialog(context),
                child: ButtonContainer(ButtonName: 'Special Order Request')),

            // InkWell(
            //     onTap: () => markStorageDialog(context),
            //     child: ButtonContainer(ButtonName: 'Mark Shortage or Excess')),
            // SizedBox(
            //   height: 13,
            // ),
          ],
        ),
      ),
    );
  }

  void SpecialOrderDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: greyF3F3,
          insetPadding: const EdgeInsets.symmetric(horizontal: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          content: CustomAlertDialog1(),
        );
      },
    );
  }

  void markStorageDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: greyF3F3,
          insetPadding: const EdgeInsets.symmetric(horizontal: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          content: CustomAlertDialog2(),
        );
      },
    );
  }
}

class StatusCard extends StatelessWidget {
  const StatusCard(
      {super.key,
      required this.text,
      required this.iconName,
      required this.count});
  final String text;
  final String iconName;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8),
      height: 51,
      decoration: BoxDecoration(
          color: whiteFFFF, borderRadius: BorderRadius.circular(13)),
      child: Row(
        children: [
          Container(
            height: 37,
            width: 37,
            decoration: BoxDecoration(
              color: whiteFFFF,
              borderRadius: BorderRadius.circular(9),
              boxShadow: const [
                BoxShadow(
                  color: Color.fromARGB(255, 155, 150, 150),
                  spreadRadius: 0.05,
                  offset: Offset(.05, 0.05),
                ),
              ],
            ),
            child: Center(
              child: Image.asset(iconName),
            ),
          ),
          SizedBox(
            width: 8,
          ),
          Text_Widget(
            text: text,
            color: black0000,
            fontSize: 13,
            fontweight: FontWeight.w400,
          ),
          Spacer(),
          Text_Widget(
            color: black0000,
            text: count.toString(),
            fontSize: 15,
            fontweight: FontWeight.w600,
          ),
        ],
      ),
    );
  }
}

class SpecialOrderStatusCard extends StatelessWidget {
  const SpecialOrderStatusCard(
      {super.key,
      required this.text,
      required this.iconName,
      required this.count});
  final String text;
  final String iconName;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 12),
      height: 71,
      decoration: BoxDecoration(
          color: whiteFFFF, borderRadius: BorderRadius.circular(13)),
      child: Row(
        children: [
          Container(
            height: 37,
            width: 37,
            decoration: BoxDecoration(
              color: whiteFFFF,
              borderRadius: BorderRadius.circular(9),
              boxShadow: const [
                BoxShadow(
                  color: Color.fromARGB(255, 155, 150, 150),
                  spreadRadius: 0.05,
                  offset: Offset(.05, 0.05),
                ),
              ],
            ),
            child: Center(
              child: Image.asset(iconName),
            ),
          ),
          SizedBox(
            width: 8,
          ),
          Text_Widget(
            text: text,
            color: black0000,
            fontSize: 13,
            fontweight: FontWeight.w400,
          ),
          Spacer(),
          Container(
            width: 100,
            padding: EdgeInsets.symmetric(horizontal: 10),
            height: 43,
            decoration: BoxDecoration(
                color: greyF4F5, borderRadius: BorderRadius.circular(6)),
            child: Row(
              children: [
                Image.asset(
                  "assets/icons/package-sent.png",
                  color: black0000,
                ),
                SizedBox(
                  width: 1,
                ),
                Text_Widget(
                  color: black0000,
                  text: count.toString(),
                  fontSize: 15,
                  fontweight: FontWeight.w600,
                ),
                Spacer(),
                Text(' ')
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ButtonContainer extends StatelessWidget {
  const ButtonContainer({super.key, required this.ButtonName});
  final String ButtonName;

  @override
  Widget build(BuildContext context) {
    return Container(
        height: 51,
        decoration: BoxDecoration(
            color: blueF3FF,
            border: Border.all(color: blue3F9D),
            borderRadius: BorderRadius.circular(25)),
        child: Center(
            child: Text_Widget(
          color: blue3F9D,
          text: ButtonName,
          fontSize: 13,
          fontweight: FontWeight.w500,
        )));
  }
}

class SpecialOrderSection extends StatelessWidget {
  const SpecialOrderSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Image.asset("assets/icons/package-sent.png",scale: 7),
            Text_Widget(
              text: "Special Orders",
              fontSize: 13,
              color: black0000,
              fontweight: FontWeight.w600,
            ),
          ],
        ),
        SizedBox(
          height: 12,
        ),
        Container(
          padding: EdgeInsets.symmetric(vertical: 15, horizontal: 14),
          height: 55,
          decoration: BoxDecoration(
              color: blueF3FF, borderRadius: BorderRadius.circular(11)),
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              Container(
                height: 26,
                padding: EdgeInsets.symmetric(horizontal: 5),
                decoration: BoxDecoration(
                    color: whiteFFFF, borderRadius: BorderRadius.circular(5)),
                child: Center(
                  child: Row(
                    children: [
                      Text_Widget(
                        text: "cooler ",
                        fontSize: 13,
                        fontweight: FontWeight.w500,
                      ),
                      Text_Widget(
                        text: "2",
                        fontSize: 13,
                        fontweight: FontWeight.w500,
                      )
                    ],
                  ),
                ),
              ),
              sizedBoxWT10,
              Container(
                height: 26,
                padding: EdgeInsets.symmetric(horizontal: 5),
                decoration: BoxDecoration(
                    color: whiteFFFF, borderRadius: BorderRadius.circular(5)),
                child: Center(
                  child: Row(
                    children: [
                      Text_Widget(
                        text: "cooler ",
                        fontSize: 13,
                        fontweight: FontWeight.w500,
                      ),
                      Text_Widget(
                        text: "2",
                        fontSize: 13,
                        fontweight: FontWeight.w500,
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
        )
      ],
    );
  }
}
