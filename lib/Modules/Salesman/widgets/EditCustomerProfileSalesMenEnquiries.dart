import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import '../../../Constants/fontWeights.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../controllers/customerDetailScreenController.dart';
import 'EditCustomerDiffrentScreens.dart';

class IconTextButton_WidgetForSalseMen extends StatelessWidget {
  final String image;
  final String label;
  final VoidCallback onPressed;
  final Color? backgroundColor;
  final Color? labelColor;
  final Color? iconColor;
  final bool selected;

  double? width;
  double? height;
  double? fontSize;
  double? borderRadius;
  double? scale;

  bool? isSelected;

  final Color? borderColor;

  IconTextButton_WidgetForSalseMen({
    super.key,
    required this.image,
    required this.label,
    required this.onPressed,
    this.backgroundColor,
    this.labelColor,
    this.iconColor,
    this.selected = false,
    this.width,
    this.height,
    this.fontSize,
    this.borderRadius,
    this.scale,
    this.isSelected,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(borderRadius ?? 16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 6),
        decoration: BoxDecoration(
            color: backgroundColor,
            // color: isSelected! ? blue8ED0 : whiteFFFF ,
            borderRadius: BorderRadius.circular(borderRadius ?? 23),
            border: Border.all(color: borderColor ?? Colors.transparent)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              image,
              color: iconColor,
              scale: scale ?? 2,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 4),
              child: Text(label,
                  style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                        color: labelColor ?? whiteFFFF,
                        fontWeight: wt400,
                        fontSize: fontSize ?? font14),
                  )),
            ),
          ],
        ),
      ),
    );
  }
}

// customer Edit Screen...............

class EditCustomerProfileScreenSales extends StatelessWidget {
  EditCustomerProfileScreenSales({super.key});

  final TextEditingController companyNameController = TextEditingController();
  final TextEditingController companyMobileNumberController =
      TextEditingController();
  final TextEditingController whatsappNumberController =
      TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController authorityNameController = TextEditingController();
  final TextEditingController designationController = TextEditingController();
  final TextEditingController streetNameController = TextEditingController();
  final TextEditingController mainRoadController = TextEditingController();
  final TextEditingController landmarkController = TextEditingController();
  final TextEditingController buildingNameController = TextEditingController();
  final TextEditingController deliveryDayController = TextEditingController();
  final TextEditingController buildingNumberController =
      TextEditingController();
  final TextEditingController floorController = TextEditingController();
  final TextEditingController requiredBottlesController =
      TextEditingController();
  final TextEditingController numberOfDispenserController =
      TextEditingController();
  final TextEditingController remarksController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Edit Customer Details',
        backgroundColor: whiteFFFF,
        onBackPressed: () {
          Navigator.pop(context);
        },
        height: height / 12.7,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text_Widget(
                    text: 'Select Customer Category',
                    fontSize: font13,
                    color: grey5454,
                  ),
                ],
              ),
              SizedBox(height: 15),
              Container(
                padding: const EdgeInsets.symmetric(),
                child: Consumer<CustomerdetailscreenProvider>(
                    builder: (context, value, child) {
                  return Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: GestureDetector(
                              onTap: () {
                                value.updateIndexCustomer(0);
                                value.setSelectedCategoryCustomer(
                                    "Residence Customer");
                              },
                              child: ButtonContainerSalesMenEditProfile(
                                IconColor: value.currentIndexCustomer == 0
                                    ? whiteFFFF
                                    : grey5454,
                                TextColor: value.currentIndexCustomer == 0
                                    ? whiteFFFF
                                    : grey5454,
                                IconImage: 'assets/icons/person.png',
                                buttonName: "Residence Customer",
                                backgroundColor: value.currentIndexCustomer == 0
                                    ? blue8ED0
                                    : whiteFFFF,
                              ),
                            ),
                          ),
                          sizedBoxWT10,
                          Expanded(
                            flex: 2,
                            child: GestureDetector(
                              onTap: () {
                                value.updateIndexCustomer(1);
                                value.setSelectedCategoryCustomer("Watchman");
                              },
                              child: ButtonContainerSalesMenEditProfile(
                                IconColor: value.currentIndexCustomer == 1
                                    ? whiteFFFF
                                    : grey5454,
                                TextColor: value.currentIndexCustomer == 1
                                    ? whiteFFFF
                                    : grey5454,
                                IconImage: 'assets/icons/watchman.png',
                                buttonName: "Watchman",
                                backgroundColor: value.currentIndexCustomer == 1
                                    ? blue8ED0
                                    : whiteFFFF,
                              ),
                            ),
                          ),
                        ],
                      ),
                      sizedBoxHT15,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            flex: 2,
                            child: GestureDetector(
                              onTap: () {
                                value.updateIndexCustomer(2);
                                value.setSelectedCategoryCustomer(
                                    "Corporate Customer");
                              },
                              child: ButtonContainerSalesMenEditProfile(
                                IconColor: value.currentIndexCustomer == 2
                                    ? whiteFFFF
                                    : grey5454,
                                TextColor: value.currentIndexCustomer == 2
                                    ? whiteFFFF
                                    : grey5454,
                                IconImage: 'assets/icons/corporate.png',
                                buttonName: "Corporate Customer",
                                backgroundColor: value.currentIndexCustomer == 2
                                    ? blue8ED0
                                    : whiteFFFF,
                              ),
                            ),
                          ),
                          sizedBoxWT10,
                          Flexible(
                            flex: 2,
                            child: GestureDetector(
                              onTap: () {
                                value.updateIndexCustomer(3);
                                value.setSelectedCategoryCustomer("Shop");
                              },
                              child: ButtonContainerSalesMenEditProfile(
                                IconColor: value.currentIndexCustomer == 3
                                    ? whiteFFFF
                                    : grey5454,
                                TextColor: value.currentIndexCustomer == 3
                                    ? whiteFFFF
                                    : grey5454,
                                IconImage: 'assets/icons/shop.png',
                                buttonName: "Shop",
                                backgroundColor: value.currentIndexCustomer == 3
                                    ? blue8ED0
                                    : whiteFFFF,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  );
                }),
              ),
              Consumer<CustomerdetailscreenProvider>(
                  builder: (context, value, child) {
                return value.currentIndexCustomer == 0
                    ? EditCustomerResidence_Screen_SalseMen()
                    : value.currentIndexCustomer == 1
                        ? EditCustomerWatchman_Screen_SalseMen()
                        : value.currentIndexCustomer == 2
                            ? EditCustomerCorporate_Screen_SalseMen()
                            : EditCustomerShop_Screen_SalseMen();
              }),
            ],
          ),
        ),
      ),
    );
  }
}

class ButtonContainerSalesMenEditProfile extends StatelessWidget {
  const ButtonContainerSalesMenEditProfile({
    super.key,
    required this.IconImage,
    required this.buttonName,
    required this.backgroundColor,
    required this.IconColor,
    required this.TextColor,
  });

  final String IconImage;
  final String buttonName;
  final Color backgroundColor;
  final Color IconColor;
  final Color TextColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 43,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.17),
            spreadRadius: 1,
            blurRadius: 5,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              IconImage,
              scale: 2,
              color: IconColor,
            ),
            sizedBoxWT5,
            Text_Widget(
              color: TextColor,
              text: buttonName,
              fontSize: 12,
              fontweight: FontWeight.w400,
            )
          ],
        ),
      ),
    );
  }
}
