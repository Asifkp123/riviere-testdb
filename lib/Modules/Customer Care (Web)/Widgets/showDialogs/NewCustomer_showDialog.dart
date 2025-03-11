import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/AddotherProduct_DropDown.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/PaymentType_Widget.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/ToggleButton.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/assignto_chckbox.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/Modules/Admin(web)/widgets/keyboardAutoCompleteTextField.dart';
import 'package:riviere/Modules/Admin(web)/widgets/custom_dropdown_for_add_customer.dart';

class NewCustomer_showDialog extends StatefulWidget {
  const NewCustomer_showDialog({super.key});

  @override
  State<NewCustomer_showDialog> createState() => _NewCustomer_showDialogState();
}

class _NewCustomer_showDialogState extends State<NewCustomer_showDialog> {
  int _paymentType = 1;

  // Define controllers and focus nodes
  final TextEditingController customerNameController = TextEditingController();
  final TextEditingController mobileNumberController = TextEditingController();
  final TextEditingController whatsappNumberController =
      TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController streetNameController = TextEditingController();
  final TextEditingController landmarkController = TextEditingController();
  final TextEditingController buildingNameController = TextEditingController();
  final TextEditingController buildingNumberController =
      TextEditingController();
  final TextEditingController floorController = TextEditingController();
  final TextEditingController roomNumberController = TextEditingController();
  final TextEditingController currentSupplierController =
      TextEditingController();
  final TextEditingController currentWeeklyConsumptionController =
      TextEditingController();
  final TextEditingController weeklyConsumptionController =
      TextEditingController();
  final TextEditingController bottlePrizeController = TextEditingController();
  final TextEditingController remarkController = TextEditingController();

  final FocusNode customerNameFocus = FocusNode();
  final FocusNode mobileNumberFocus = FocusNode();
  final FocusNode whatsappNumberFocus = FocusNode();
  final FocusNode emailFocus = FocusNode();
  final FocusNode streetNameFocus = FocusNode();
  final FocusNode landmarkFocus = FocusNode();
  final FocusNode buildingNameFocus = FocusNode();
  final FocusNode buildingNumberFocus = FocusNode();
  final FocusNode floorFocus = FocusNode();
  final FocusNode roomNumberFocus = FocusNode();
  final FocusNode currentSupplierFocus = FocusNode();
  final FocusNode currentWeeklyConsumptionFocus = FocusNode();
  final FocusNode weeklyConsumptionFocus = FocusNode();
  final FocusNode bottlePrizeFocus = FocusNode();
  final FocusNode remarkFocus = FocusNode();

  Widget buildTextField(TextEditingController controller, String label,
      String hint, FocusNode focusNode, FocusNode? nextFocus) {
    return Scaffold(
      body: Container(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 8.0),
              child: Text(
                label,
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
            ),
            SizedBox(
              height: 1,
            ),
            Container(
              width: double.infinity,
              margin: EdgeInsets.symmetric(horizontal: 4),
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: SizedBox(
                height: 30,
                child: TextField(
                  controller: controller,
                  focusNode: focusNode,
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.only(left: 0),
                    hintText: hint,
                    border: OutlineInputBorder(borderSide: BorderSide.none),
                  ),
                  onSubmitted: (_) {
                    if (nextFocus != null) {
                      nextFocus.requestFocus();
                    }
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return AlertDialog(
      backgroundColor: whiteF7F7,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                sizedBoxWT220,
                Text_Widget(
                  text: "New Customer",
                  fontSize: font12,
                  fontweight: wt600,
                  color: black1111,
                ),
                sizedBoxWT150,
                InkWell(
                  onTap: () {
                    back(context);
                  },
                  child: CircleAvatar(
                    backgroundColor: whiteFFFF,
                    radius: 11,
                    child: Icon(
                      Icons.close,
                      color: black1111,
                      size: 11,
                    ),
                  ),
                )
              ],
            ),
            sizedBoxHT10,
            Container(
              height: height / 12,
              width: width / 1.9,
              decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: greyFAFA,
                      blurRadius: 15.0,
                      offset: Offset(0, 2),
                    ),
                  ]),
              child: Padding(
                padding: const EdgeInsets.only(left: 10, top: 7),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text_Widget(
                      text: "Customer Message",
                      fontSize: font11,
                      fontweight: wt600,
                      color: blue3F9D,
                    ),
                    Text_Widget(
                      text: "Type Here",
                      fontSize: font9,
                      fontweight: wt400,
                      color: grey5454,
                    ),
                  ],
                ),
              ),
            ),
            sizedBoxHT5,
            Column(
              children: [
                Row(
                  children: [
                    Text_Widget(
                      text: "Select Region",
                      fontSize: font10,
                      fontweight: wt400,
                      color: grey9B9B,
                    ),
                  ],
                ),
                sizedBoxHT5,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: width / 10,
                      height: height / 26,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(17),
                        color: blue8ED0,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.location_on_rounded,
                            color: whiteFFFF,
                            size: 14,
                          ),
                          sizedBoxWT5,
                          Text_Widget(
                            text: "Dubai",
                            fontSize: font10,
                            fontweight: wt400,
                            color: whiteFFFF,
                          )
                        ],
                      ),
                    ),
                    Container(
                      width: width / 10,
                      height: height / 26,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(17),
                        color: whiteFFFF,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.location_on_rounded,
                            color: grey5454,
                            size: 14,
                          ),
                          sizedBoxWT5,
                          Text_Widget(
                            text: "Abu Dhabi",
                            fontSize: font10,
                            fontweight: wt400,
                            color: grey5454,
                          )
                        ],
                      ),
                    ),
                    Container(
                      width: width / 10,
                      height: height / 26,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(17),
                        color: whiteFFFF,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.location_on_rounded,
                            color: grey5454,
                            size: 14,
                          ),
                          sizedBoxWT5,
                          Text_Widget(
                            text: "Al Ain",
                            fontSize: font10,
                            fontweight: wt400,
                            color: grey5454,
                          )
                        ],
                      ),
                    ),
                    Container(
                      width: width / 10,
                      height: height / 26,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(17),
                        color: whiteFFFF,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.location_on_rounded,
                            color: grey5454,
                            size: 14,
                          ),
                          sizedBoxWT5,
                          Text_Widget(
                            text: "Sharjah",
                            fontSize: font10,
                            fontweight: wt400,
                            color: grey5454,
                          )
                        ],
                      ),
                    ),
                    Container(
                      width: width / 10,
                      height: height / 26,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(17),
                        color: whiteFFFF,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.location_on_rounded,
                            color: grey5454,
                            size: 14,
                          ),
                          sizedBoxWT5,
                          Text_Widget(
                            text: "Ajman",
                            fontSize: font10,
                            fontweight: wt400,
                            color: grey5454,
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ],
            ),
            sizedBoxHT20,
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    buildTextField(
                        customerNameController,
                        "Customer Name",
                        "Enter customer name",
                        customerNameFocus,
                        mobileNumberFocus),
                    sizedBoxHT10,
                    buildTextField(
                        mobileNumberController,
                        "Mobile Number",
                        "Enter mobile number",
                        mobileNumberFocus,
                        whatsappNumberFocus),
                    Row(
                      children: [
                        Transform.scale(
                          scale: 0.8,
                          child: Radio(
                            value: 1,
                            groupValue: _paymentType,
                            onChanged: (val) => setState(() {
                              _paymentType = val! as int;
                            }),
                            activeColor: blue8ED0,
                          ),
                        ),
                        Text_Widget(
                          text: "Same As a Whatsapp Number",
                          fontSize: font8,
                          color: black1111,
                        )
                      ],
                    ),
                    buildTextField(
                        whatsappNumberController,
                        "WhatsApp Number",
                        "Enter WhatsApp number",
                        whatsappNumberFocus,
                        emailFocus),
                    sizedBoxHT10,
                    buildTextField(emailController, "Email", "Enter email",
                        emailFocus, streetNameFocus),
                    sizedBoxHT10,
                    buildTextField(streetNameController, "Street Name",
                        "Enter street name", streetNameFocus, landmarkFocus),
                    sizedBoxHT10,
                    buildTextField(landmarkController, "Landmark",
                        "Enter landmark", landmarkFocus, buildingNameFocus),
                  ],
                ),
                sizedBoxWT25,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    buildTextField(
                        buildingNameController,
                        "Building Name",
                        "Enter building name",
                        buildingNameFocus,
                        buildingNumberFocus),
                    sizedBoxHT10,
                    Row(
                      children: [
                        buildTextField(
                            buildingNumberController,
                            "Building Number",
                            "Enter building number",
                            buildingNumberFocus,
                            floorFocus),
                        sizedBoxWT10,
                        buildTextField(floorController, "Floor", "Enter floor",
                            floorFocus, roomNumberFocus),
                        sizedBoxWT10,
                        buildTextField(
                            roomNumberController,
                            "Room Number",
                            "Enter room number",
                            roomNumberFocus,
                            currentSupplierFocus),
                      ],
                    ),
                    sizedBoxHT10,
                    Consumer<AdminProvider>(
                        builder: (context, adminProvider, child) {
                      final suppliers = adminProvider.getSupplierNames();
                      return KeyboardAutocompleteTextField(
                        title: 'Current Suppliers',
                        width: MediaQuery.of(context).size.width / 3,
                        options: suppliers,
                        hintText: "Select Supplier",

                        dropdownHeight: 250,
                        focusNode: adminProvider.currentSupplierFocusNode,
                        nextFocusNode:
                            adminProvider.currentWeeklyConsumptionFocus,
                        autofocus: true, // First field gets autofocus
                        onOptionSelected: (String selection) {
                          adminProvider.updateSupplier(selection);
                          adminProvider.currentSupplierController.text =
                              selection;
                        },
                      );
                    }),
                    sizedBoxHT10,
                    buildTextField(
                        currentWeeklyConsumptionController,
                        "Current Weekly Consumption",
                        "Enter current weekly consumption",
                        currentWeeklyConsumptionFocus,
                        weeklyConsumptionFocus),
                    sizedBoxHT10,
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        buildTextField(
                            weeklyConsumptionController,
                            "Weekly Consumption",
                            "Enter weekly consumption",
                            weeklyConsumptionFocus,
                            bottlePrizeFocus),
                        sizedBoxWT50,
                        buildTextField(
                            bottlePrizeController,
                            "Bottle Prize",
                            "Enter bottle prize",
                            bottlePrizeFocus,
                            remarkFocus),
                      ],
                    ),
                    sizedBoxHT25,
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      height: height / 22,
                      width: width / 4,
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.remove_circle,
                                color: red30000,
                                size: 15,
                              ),
                              sizedBoxWT5,
                              Text_Widget(
                                text: "Do Not Disturb",
                                fontSize: font10,
                                fontweight: wt400,
                                color: black1111,
                              ),
                            ],
                          ),
                          ToggleButton(),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
            sizedBoxHT10,
            Column(
              children: [
                buildTextField(remarkController, "Remarks", "Enter remarks",
                    remarkFocus, null),
                sizedBoxHT10,
                Container(
                  height: height / 23,
                  width: width / 1.92,
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text_Widget(
                          text: "Order",
                          fontSize: font11,
                          fontweight: wt700,
                          color: black1111,
                        ),
                        sizedBoxWT250,
                        Icon(Icons.keyboard_arrow_up_sharp)
                      ],
                    ),
                  ),
                ),
                sizedBoxHT10,
                Row(
                  children: [
                    Text_Widget(
                      text: "Order Date",
                      fontSize: font10,
                      fontweight: wt400,
                      color: grey9B9B,
                    ),
                  ],
                ),
                sizedBoxHT5,
                Container(
                  height: height / 23,
                  width: width / 1.92,
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: "12-10-2024",
                          fontSize: font11,
                          fontweight: wt400,
                          color: black1111,
                        ),
                        Icon(
                          Icons.calendar_month,
                          color: blue3F9D,
                          size: 17,
                        )
                      ],
                    ),
                  ),
                ),
                sizedBoxHT10,
                Container(
                  height: height / 8,
                  width: width / 1.92,
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 12),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text_Widget(
                              text: "Five Gallon Bottle",
                              fontSize: font12,
                              fontweight: wt400,
                              color: blue3F9D,
                            ),
                            Text_Widget(
                              text: "6.5 AED / Bottle",
                              fontSize: font12,
                              fontweight: wt400,
                              color: blue3F9D,
                            ),
                          ],
                        ),
                        sizedBoxHT10,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.sell_outlined,
                                  size: 17,
                                ),
                                sizedBoxWT10,
                                Text_Widget(
                                  text: "Sales",
                                  fontSize: font12,
                                  fontweight: wt600,
                                  color: black1111,
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                CircleAvatar(
                                  backgroundColor: blueF3FF,
                                  radius: 12,
                                  child: Icon(
                                    Icons.remove,
                                    color: blue3F9D,
                                    size: 15,
                                  ),
                                ),
                                sizedBoxWT10,
                                Text_Widget(
                                  text: "12",
                                  fontSize: font14,
                                  fontweight: wt500,
                                  color: black1111,
                                ),
                                sizedBoxWT10,
                                CircleAvatar(
                                  radius: 12,
                                  backgroundColor: blueF3FF,
                                  child: Icon(
                                    Icons.add,
                                    color: blue3F9D,
                                    size: 15,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                sizedBoxHT10,
                AddOtherProductDropDown(),
                sizedBoxHT10,
                Row(
                  children: [
                    Icon(
                      Icons.verified,
                      color: greenC759,
                      size: 17,
                    ),
                    sizedBoxWT5,
                    Text_Widget(
                      text: "Very Urgent Order",
                      fontSize: font10,
                      fontweight: wt500,
                      color: grey5454,
                    )
                  ],
                ),
                sizedBoxHT10,
                PaymentType_Widget(),
                //radiobutton
                Row(
                  children: [
                    Text_Widget(
                      text: "Assign to",
                      fontSize: font10,
                      fontweight: wt400,
                      color: grey5454,
                    ),
                  ],
                ),
                //checklbox
                AssignToCheckbox(),
                sizedBoxHT15,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      height: height / 23,
                      width: width / 3.85,
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(25),
                        border: Border.all(
                          color: black0000.withAlpha(20),
                        ),
                      ),
                      child: Center(
                          child: Text_Widget(
                        text: "Cancel",
                        fontSize: font11,
                        fontweight: wt600,
                        color: blue3F9D,
                      )),
                    ),
                    Container(
                      height: height / 23,
                      width: width / 3.85,
                      decoration: BoxDecoration(
                        color: blue3F9D,
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: Center(
                          child: Text_Widget(
                        text: "Submit",
                        fontSize: font11,
                        fontweight: wt600,
                        color: whiteFFFF,
                      )),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
