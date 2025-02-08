import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/generalcontroller.dart';
import 'package:riviere/Modules/SalesManager/controllers/Salesman/salesmanController_SalesManager.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/orderCardLIst.dart';
import 'package:riviere/Widgets/textWidget/dropDownButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'FllorDetailsWidgetSalesMenGM.dart';

class PendingDetailsCardWidgetSalesGM extends StatelessWidget {
  final String locationName;
  final String bottleCount;
  final bool showDeliveryButton;
  final bool showFloorToggleButton;
  final String? shareToDriveButtonName;
  final Color? shareToDriveButtonColor;
  final Color? shareToDriveButtonTextColor;
  final Color? shareToDriveButtonIconColor;

  const PendingDetailsCardWidgetSalesGM({
    super.key,
    required this.locationName,
    required this.bottleCount,
    required this.showDeliveryButton,
    required this.showFloorToggleButton,
    this.shareToDriveButtonName,
    this.shareToDriveButtonColor,
    this.shareToDriveButtonTextColor,
    this.shareToDriveButtonIconColor,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<GeneralProvider>(context);
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Main Card
        Container(
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          // height: 87,
          decoration: BoxDecoration(
            color: blue3F9D,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              const CircleAvatar(
                backgroundImage: AssetImage('assets/icons/buildingIcon.png'),
                radius: 23.64,
              ),
              const SizedBox(width: 15.6),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text_Widget(
                      text: locationName,
                      fontSize: 15,
                      fontweight: FontWeight.w700,
                      color: whiteFFFF,
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Row(
                          children: [
                            Image.asset(
                              'assets/icons/water_bottle.png',
                              color: whiteFFFF,
                              scale: 3,
                            ),
                            sizedBoxWT5,
                            Text(
                              bottleCount,
                              style: const TextStyle(
                                color: whiteFFFF,
                                fontWeight: FontWeight.w600,
                                fontSize: 15,
                              ),
                            ),
                          ],
                        ),
                        const Spacer(),
                        if (showDeliveryButton)
                          _buildDeliveryButtonSales_GM(width, height, context),
                        sizedBoxWT10,
                        if (showFloorToggleButton)
                          FloorToggleButton(
                            isVisible: controller.isFloorListVisibleSalesMenGM,
                            onToggle:
                                controller.toggleFloorListVisibilitySalesMenGM,
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        // Expanded Floor List
        if (controller.isFloorListVisibleSalesMenGM)
          _buildFlfoorListSales_GM(context),
      ],
    );
  }

  Widget _buildDeliveryButtonSales_GM(
      double width, double height, BuildContext context) {
    return InkWell(
      onTap: () {
        if (shareToDriveButtonName == "Change Day or Route") {
          showChangeDayOrRouteDialog_GM(context);
        }
      },
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 5),
        height: height / 28,
        decoration: BoxDecoration(
          color: shareToDriveButtonColor ?? whiteFFFF,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.transparent),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              "assets/icons/shareDeliverIcon (2).png",
              color: shareToDriveButtonIconColor ?? blue3F9D,
              scale: 3,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 4),
              child: Text(
                shareToDriveButtonName ?? "Share to Drive",
                style: GoogleFonts.poppins(
                  textStyle: TextStyle(
                    color: shareToDriveButtonTextColor ?? blue3F9D,
                    fontWeight: wt500,
                    fontSize: font14,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFlfoorListSales_GM(BuildContext context) {
    final controller = context.watch<GeneralProvider>();

    return ListView.builder(
      shrinkWrap: true,
      itemCount: 3,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) => Column(
        children: [
          sizedBoxHT10,
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            height: 42,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(13.6),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2),
                  spreadRadius: 2,
                  blurRadius: 13.5,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Row(
              children: [
                const Icon(Icons.layers_outlined, color: blue3F9D),
                sizedBoxWT10,
                const Text(
                  "Floor 01",
                  style:
                      TextStyle(fontWeight: FontWeight.bold, color: blue3F9D),
                ),
                sizedBoxWT20,
                Image.asset(
                  'assets/icons/waterBottleIcon.png',
                  color: blue3F9D,
                ),
                const SizedBox(width: 5),
                const Text(
                  '60',
                  style: TextStyle(
                    color: blue3F9D,
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                ),
                const Spacer(),
                OrderToggleButtonSales_GM(
                  isVisible: controller.isOrderListVisibleSalesMenGM,
                  onToggle: controller.toggleOrderListVisibilitySalesMenGM,
                ),
              ],
            ),
          ),
          const SizedBox(
            height: 14,
          ),
          if (controller.isOrderListVisibleSalesMenGM)
            FloordetailslistWidgetSales_GM(),
        ],
      ),
    );
  }

  void showChangeDayOrRouteDialog_GM(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: whiteF4F4,
          insetPadding: const EdgeInsets.symmetric(horizontal: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          content: Container(
            width: 400,
            padding: const EdgeInsets.symmetric(vertical: 1),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                sizedBoxHT10,
                Text_Widget(
                  text: 'Change Day or Route',
                  fontSize: font14,
                  fontweight: wt600,
                  color: black1111,
                ),
                const DropDownButton_Widget_SalesMen_GM(
                  items: [
                    'Route 101',
                    'Route 102',
                    'Route 103',
                    'Route 104',
                    'Route 105'
                  ],
                  label: 'Route',
                  title: 'Category',
                ),
                sizedBoxHT10,
                const DropDownButton_Widget_SalesMen_GM(
                  items: [
                    'Route 101',
                    'Route 102',
                    'Route 103',
                    'Route 104',
                    'Route 105'
                  ],
                  label: 'Route',
                  title: 'Change to',
                ),
                sizedBoxHT20,
                Row(
                  children: [
                    Expanded(
                        child: SecondaryButton_WidgetSalse_GM(
                            text: 'Cancel',
                            onPressed: () {
                              Navigator.pop(context);
                            })),
                    sizedBoxWT10,
                    Expanded(
                      child: PrimaryButton_WidgetSales_GM(
                        text: "Send Request",
                        onPressed: () {
                          Navigator.pop(context);
                        },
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
  }
}

//currect
class FloorToggleButton extends StatelessWidget {
  final bool isVisible;
  final VoidCallback onToggle;

  const FloorToggleButton({
    Key? key,
    required this.isVisible,
    required this.onToggle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onToggle,
      child: Container(
        height: 31,
        width: 31,
        decoration: BoxDecoration(
          color: whiteFFFF,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: Icon(
            isVisible ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
            color: blue3F9D,
            size: 30,
          ),
        ),
      ),
    );
  }
}

class OrderToggleButtonSales_GM extends StatelessWidget {
  final bool isVisible;
  final VoidCallback onToggle;

  const OrderToggleButtonSales_GM(
      {super.key, required this.isVisible, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onToggle,
      child: Container(
        height: 31,
        width: 31,
        decoration: BoxDecoration(
          color: whiteFFFF,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: Icon(
            isVisible ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
            color: blue3F9D,
            size: 30,
          ),
        ),
      ),
    );
  }
}

class SecondaryButton_WidgetSalse_GM extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Color? backgroundColor;
  final Color? borderColor;
  final Color? textColor;

  double? width;
  double? height;
  double? fontSize;

  SecondaryButton_WidgetSalse_GM(
      {super.key,
      required this.text,
      required this.onPressed,
      this.backgroundColor,
      this.width,
      this.height,
      this.fontSize,
      this.borderColor,
      this.textColor});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor ?? whiteFFFF,
        side: BorderSide(
          width: 1,
          color: borderColor ?? blue3F9D,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25), // Rounded corners
        ),
        fixedSize: Size(width ?? 177, height ?? 41),
      ),
      child: Text(text,
          style: GoogleFonts.poppins(
            textStyle: TextStyle(
                color: textColor ?? blue3F9D,
                fontWeight: wt600,
                fontSize: fontSize ?? 14),
          )),
    );
  }
}

class PrimaryButton_WidgetSales_GM extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Color? backgroundColor;
  final OutlinedBorder? shapeBorder;
  final FontWeight? fontweight;
  final Color? textColor;

  double? width;
  double? height;
  double? fontSize;

  PrimaryButton_WidgetSales_GM({
    super.key,
    required this.text,
    required this.onPressed,
    this.backgroundColor,
    this.shapeBorder,
    this.fontweight,
    this.textColor,
    this.width,
    this.height,
    this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor ?? blue3F9D,
        fixedSize: Size(width ?? 177, height ?? 41),
        shape: shapeBorder,
      ),
      child: Text(text,
          style: GoogleFonts.poppins(
            textStyle: TextStyle(
                color: textColor ?? whiteFFFF,
                fontWeight: fontweight ?? wt600,
                fontSize: fontSize ?? 14),
          )),
    );
  }
}

class DropDownButton_Widget_SalesMen_GM extends StatefulWidget {
  final List<String> items;
  final double? fontSize;
  final String? label;
  final Color? textColor;
  final String? title;
  final FontWeight? fontWeight;
  final String? initialValue;
  final Function(String?)? onChanged;
  final Alignment? titleAlignment;
  final TextStyle? itemStyle;
  final bool showPrefixIcon;
  final double? width;
  final Color? borderColor;
  final double? borderRadius;
  final double? height;

  const DropDownButton_Widget_SalesMen_GM(
      {super.key,
      required this.items,
      this.fontSize,
      this.label,
      this.title,
      this.textColor,
      this.fontWeight,
      this.initialValue,
      this.onChanged,
      this.titleAlignment,
      this.itemStyle,
      this.showPrefixIcon = false,
      this.width,
      this.borderColor,
      this.borderRadius,
      this.height});

  @override
  State<DropDownButton_Widget_SalesMen_GM> createState() =>
      _DropDownButton_Widget_SalesMen_GMState();
}

class _DropDownButton_Widget_SalesMen_GMState
    extends State<DropDownButton_Widget_SalesMen_GM> {
  String? selectedBuilding;

  @override
  void initState() {
    super.initState();
    selectedBuilding = widget.initialValue;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (widget.title != null)
          Align(
            alignment: widget.titleAlignment ?? const Alignment(-0.88, 0),
            child: Text(
              widget.title!,
              style: GoogleFonts.poppins(
                textStyle: TextStyle(
                  color: grey5454,
                  fontSize: font13,
                  fontWeight: wt400,
                ),
              ),
            ),
          ),
        if (widget.title != null) const SizedBox(height: 1),
        Container(
          height: widget.height ?? 44,
          width: widget.width,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(widget.borderRadius ?? 15),
            border: Border.all(color: widget.borderColor ?? Colors.transparent),
          ),
          child: DropdownButtonFormField<String>(
            decoration: InputDecoration(
              prefixIcon: widget.showPrefixIcon
                  ? Image.asset('assets/icons/coupan.png', scale: 4)
                  : null,
              hintStyle: TextStyle(
                color: grey9B9B,
                fontSize: font14,
                fontWeight: FontWeight.w400,
              ),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(
                vertical: 5,
                horizontal: 15,
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: Colors.transparent),
                borderRadius: BorderRadius.circular(widget.borderRadius ?? 15),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.circular(widget.borderRadius ?? 15),
              ),
            ),
            hint: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                widget.label ?? "",
                style: TextStyle(
                  color: widget.textColor ?? grey9B9B,
                  fontSize: widget.fontSize ?? font14,
                  fontWeight: widget.fontWeight ?? FontWeight.w400,
                ),
              ),
            ),
            value: selectedBuilding,
            isExpanded: true,
            icon: const Icon(
              Icons.keyboard_arrow_down_outlined,
              color: Colors.black,
            ),
            iconSize: 24,
            style: widget.itemStyle ??
                GoogleFonts.poppins(
                  textStyle: TextStyle(color: black0000, fontSize: font12),
                ),
            onChanged: (String? newValue) {
              setState(() {
                selectedBuilding = newValue;
              });
              if (widget.onChanged != null) {
                widget.onChanged!(newValue);
              }
            },
            items: widget.items.map<DropdownMenuItem<String>>((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(value),
              );
            }).toList(),
            dropdownColor: whiteFFFF,
          ),
        ),
      ],
    );
  }
}
