import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../Controllers/CustomerCareWebMainProvider.dart';

class SplitAccount_showDialogue extends StatelessWidget {
  const SplitAccount_showDialogue({super.key});

  Future<void> _selectFollowUpDate(BuildContext context) async {
    final provider = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: provider.followUpDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      provider.setFollowUpDate(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    // Define consistent TextFormField style
    InputDecoration textFieldDecoration = const InputDecoration(
      border: InputBorder.none,
      contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 0),
      isDense: true,
    );

    TextStyle textFieldStyle = const TextStyle(
      fontSize: 10, // Assuming font10
      fontWeight: FontWeight.w400, // Assuming wt400
      color: Color(0xFF111111), // Assuming black1111
    );

    return Consumer<CustomerCareWebMainProvider>(
      builder: (context, provider, child) {
        return AlertDialog(
          backgroundColor: const Color(0xFFF7F7F7), // Assuming whiteF7F7
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(width: 220), // Assuming sizedBoxWT220
                    Text(
                      "Split Account",
                      style: TextStyle(
                        fontSize: 12, // Assuming font12
                        fontWeight: FontWeight.w600, // Assuming wt600
                        color: Color(0xFF111111), // Assuming black1111
                      ),
                    ),
                    SizedBox(width: 150), // Assuming sizedBoxWT150
                    Icon(
                      Icons.cancel,
                      color: Color(0xFFFFFFFF), // Assuming whiteFFFF
                      size: 25,
                    ),
                  ],
                ),
                const SizedBox(height: 5), // Assuming sizedBoxHT5
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,



                  children: [
                    Container(
                      height: 87,

                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.black12),
                        borderRadius: BorderRadius.all(Radius.circular(12))
                      ),
                      child: Column(
                        children: [
                          TextFormField(
                            controller: provider.customerNameSplitAccountController,
                            decoration: textFieldDecoration,
                            style: textFieldStyle,
                          ),
                        ],
                      ),
                    ),
                    const Row(
                      children: [
                        Text(
                          "Select Region",
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w400,
                            color: Color(0xFF9B9B9B), // Assuming grey9B9B
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: provider.regionsList.asMap().entries.map((entry) {
                        final index = entry.key;
                        final region = entry.value;
                        return GestureDetector(
                          onTap: () {
                            provider.selectRegion(index);
                          },
                          child: Container(
                            width: width / 10,
                            height: height / 26,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(17),
                              color: region.isSelected
                                  ? const Color(0xFF8ED0FF) // Assuming blue8ED0
                                  : const Color(0xFFFFFFFF), // Assuming whiteFFFF
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.location_on_rounded,
                                  color: region.isSelected
                                      ? const Color(0xFFFFFFFF)
                                      : const Color(0xFF545454), // Assuming grey5454
                                  size: 14,
                                ),
                                const SizedBox(width: 5), // Assuming sizedBoxWT5
                                Text(
                                  region.regionName,
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w400,
                                    color: region.isSelected
                                        ? const Color(0xFFFFFFFF)
                                        : const Color(0xFF545454),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
                const SizedBox(height: 20), // Assuming sizedBoxHT20
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          children: [
                            Text(
                              "Customer Name",
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w400,
                                color: Color(0xFF9B9B9B),
                              ),
                            ),
                          ],
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                          height: height / 22,
                          width: width / 4,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFFFFF),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: TextFormField(
                            controller: provider.customerNameSplitAccountController,
                            decoration: textFieldDecoration,
                            style: textFieldStyle,
                          ),
                        ),
                        const SizedBox(height: 10), // Assuming sizedBoxHT10
                        const Row(
                          children: [
                            Text(
                              "Mobile Number",
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w400,
                                color: Color(0xFF9B9B9B),
                              ),
                            ),
                          ],
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                          height: height / 22,
                          width: width / 4,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFFFFF),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: TextFormField(
                            controller: provider.mobileNumberSplitAccountController,
                            decoration: textFieldDecoration,
                            style: textFieldStyle,
                            keyboardType: TextInputType.phone,
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Row(
                          children: [
                            Text(
                              "WhatsApp Number",
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w400,
                                color: Color(0xFF9B9B9B),
                              ),
                            ),
                          ],
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                          height: height / 22,
                          width: width / 4,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFFFFF),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: TextFormField(
                            controller: provider.whatsAppNumberSplitAccountController,
                            decoration: textFieldDecoration,
                            style: textFieldStyle,
                            keyboardType: TextInputType.phone,
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Row(
                          children: [
                            Text(
                              "Email",
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w400,
                                color: Color(0xFF9B9B9B),
                              ),
                            ),
                          ],
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                          height: height / 22,
                          width: width / 4,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFFFFF),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: TextFormField(
                            controller: provider.emailSplitAccountController,
                            decoration: textFieldDecoration,
                            style: textFieldStyle,
                            keyboardType: TextInputType.emailAddress,
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Row(
                          children: [
                            Text(
                              "Location",
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w400,
                                color: Color(0xFF9B9B9B),
                              ),
                            ),
                          ],
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                          height: height / 22,
                          width: width / 4,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFFFFF),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                provider.locationSplitAccountController.text.isNotEmpty
                                    ? provider.locationSplitAccountController.text
                                    : "Dubai",
                                style: const TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xFF8ED0FF), // Assuming blue8ED0
                                ),
                              ),
                              Image.asset("assets/mapButton.png"),
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Row(
                          children: [
                            Text(
                              "Street Name",
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w400,
                                color: Color(0xFF9B9B9B),
                              ),
                            ),
                          ],
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                          height: height / 22,
                          width: width / 4,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFFFFF),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: TextFormField(
                            controller: provider.streetSplitAccountNameController,
                            decoration: textFieldDecoration,
                            style: textFieldStyle,
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Row(
                          children: [
                            Text(
                              "Road Name",
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w400,
                                color: Color(0xFF9B9B9B),
                              ),
                            ),
                          ],
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                          height: height / 22,
                          width: width / 4,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFFFFF),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: TextFormField(
                            controller: provider.roadNameSplitAccountController,
                            decoration: textFieldDecoration,
                            style: textFieldStyle,
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Row(
                          children: [
                            Text(
                              "Landmark",
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w400,
                                color: Color(0xFF9B9B9B),
                              ),
                            ),
                          ],
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                          height: height / 22,
                          width: width / 4,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFFFFF),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: TextFormField(
                            controller: provider.landmarkSplitAccountController,
                            decoration: textFieldDecoration,
                            style: textFieldStyle,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 25), // Assuming sizedBoxWT25
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          children: [
                            Text(
                              "Building Name",
                              style: TextStyle(fontSize: 10,
                                fontWeight: FontWeight.w400,
                                color: Color(0xFF9B9B9B),
                              ),
                            ),
                          ],
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                          height: height / 22,
                          width: width / 4,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFFFFF),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: TextFormField(
                            controller: provider.buildingSplitAccountNameController,
                            decoration: textFieldDecoration,
                            style: textFieldStyle,
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Row(
                          children: [
                            Text(
                              "Route",
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w400,
                                color: Color(0xFF9B9B9B),
                              ),
                            ),
                            SizedBox(width: 20), // Assuming sizedBoxWT20
                            Text(
                              "Building Number",
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w400,
                                color: Color(0xFF9B9B9B),
                              ),
                            ),
                            SizedBox(width: 20),
                            Text(
                              "Floor",
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w400,
                                color: Color(0xFF9B9B9B),
                              ),
                            ),
                            SizedBox(width: 10), // Assuming sizedBoxWT10
                            Text(
                              "Room Number",
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w400,
                                color: Color(0xFF9B9B9B),
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                              height: height / 24,
                              width: width / 18,
                              decoration: BoxDecoration(
                                color: const Color(0xFFFFFFFF),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: TextFormField(
                                controller: provider.routeSplitAccountController,
                                decoration: textFieldDecoration,
                                style: textFieldStyle,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                              height: height / 24,
                              width: width / 18,
                              decoration: BoxDecoration(
                                color: const Color(0xFFFFFFFF),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: TextFormField(
                                controller: provider.buildingSplitAccountNumberController,
                                decoration: textFieldDecoration,
                                style: textFieldStyle,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                              height: height / 24,
                              width: width / 18,
                              decoration: BoxDecoration(
                                color: const Color(0xFFFFFFFF),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: TextFormField(
                                controller: provider.floorSplitAccountController,
                                decoration: textFieldDecoration,
                                style: textFieldStyle,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                              height: height / 24,
                              width: width / 18,
                              decoration: BoxDecoration(
                                color: const Color(0xFFFFFFFF),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: TextFormField(
                                controller: provider.roomNumberSplitAccountController,
                                decoration: textFieldDecoration,
                                style: textFieldStyle,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        const Row(
                          children: [
                            Text(
                              "Currently Sharing With",
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w400,
                                color: Color(0xFF9B9B9B),
                              ),
                            ),
                          ],
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                          height: height / 22,
                          width: width / 4,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFFFFF),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: TextFormField(
                            controller: provider.currentlySharingWithSplitAccountController,
                            decoration: textFieldDecoration,
                            style: textFieldStyle,
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Row(
                          children: [
                            Text(
                              "Current Weekly Consumption",
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w400,
                                color: Color(0xFF9B9B9B),
                              ),
                            ),
                          ],
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                          height: height / 22,
                          width: width / 4,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFFFFF),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: TextFormField(
                            controller: provider.currentWeeklyConsumptionSplitAccountController,
                            decoration: textFieldDecoration,
                            style: textFieldStyle,
                            keyboardType: TextInputType.number,
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Weekly Consumption",
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w400,
                                color: Color(0xFF9B9B9B),
                              ),
                            ),
                            SizedBox(width: 50), // Assuming sizedBoxWT50
                            Text(
                              "Bottle Price",
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w400,
                                color: Color(0xFF9B9B9B),
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                              height: height / 22,
                              width: width / 8.3,
                              decoration: BoxDecoration(
                                color: const Color(0xFFFFFFFF),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: TextFormField(
                                controller: provider.weeklyConsumptionSplitAccountController,
                                decoration: textFieldDecoration,
                                style: textFieldStyle,
                                keyboardType: TextInputType.number,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                              height: height / 22,
                              width: width / 8.3,
                              decoration: BoxDecoration(
                                color: const Color(0xFFFFFFFF),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: TextFormField(
                                controller: provider.bottlePriceSplitAccountController,
                                decoration: textFieldDecoration,
                                style: textFieldStyle,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        const Row(
                          children: [
                            Text(
                              "Number of Dispensers",
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w400,
                                color: Color(0xFF9B9B9B),
                              ),
                            ),
                          ],
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                          height: height / 22,
                          width: width / 4,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFFFFF),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: TextFormField(
                            controller: provider.numberOfDispensersSplitAccountController,
                            decoration: textFieldDecoration,
                            style: textFieldStyle,
                            keyboardType: TextInputType.number,
                          ),
                        ),
                        const SizedBox(height: 25), // Assuming sizedBoxHT25
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                          height: height / 22,
                          width: width / 4,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFFFFF),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    Icons.remove_circle,
                                    color: Color(0xFF30000), // Assuming red30000
                                    size: 15,
                                  ),
                                  SizedBox(width: 5),
                                  Text(
                                    "Do Not Disturb",
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w400,
                                      color: Color(0xFF111111),
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  Icon(
                                    Icons.do_not_disturb_off_outlined,
                                    color: Color(0xFF3F9DFF), // Assuming blue3F9D
                                    size: 15,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Row(
                          children: [
                            Text(
                              "Follow up Date",
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w400,
                                color: Color(0xFF9B9B9B),
                              ),
                            ),
                          ],
                        ),
                        GestureDetector(
                          onTap: () => _selectFollowUpDate(context),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                            height: height / 22,
                            width: width / 4,
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFFFFF),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  provider.followUpDate != null
                                      ? "${provider.followUpDate!.day}-${provider.followUpDate!.month}-${provider.followUpDate!.year}"
                                      : "05-07-2024",
                                  style: textFieldStyle,
                                ),
                                const Icon(
                                  Icons.calendar_month,
                                  size: 15,
                                  color: Color(0xFF3F9DFF), // Assuming blue3F9D
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Column(
                  children: [
                    const SizedBox(height: 10),
                    const Row(
                      children: [
                        Text(
                          "Remarks",
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w400,
                            color: Color(0xFF9B9B9B),
                          ),
                        ),
                      ],
                    ),
                    Container(
                      height: height / 23,
                      width: width / 1.92,
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFFFFF),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                        child: TextFormField(
                          controller: provider.remarksSplitAccountController,
                          decoration: textFieldDecoration,
                          style: textFieldStyle,
                        ),
                      ),
                    ),
                    const SizedBox(height: 25), // Assuming sizedBoxHT25
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          height: height / 23,
                          width: width / 3.9,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFFFFF),
                            borderRadius: BorderRadius.circular(25),
                            border: Border.all(
                              color: const Color(0xFF000000).withAlpha(20), // Assuming black0000
                            ),
                          ),
                          child: const Center(
                            child: Text(
                              "Cancel",
                              style: TextStyle(
                                fontSize: 11, // Assuming font11
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF3F9DFF), // Assuming blue3F9D
                              ),
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            // Add your submit logic here
                            provider.clearSplitAccount();
                            Navigator.of(context).pop();
                          },
                          child: Container(
                            height: height / 23,
                            width: width / 3.9,
                            decoration: BoxDecoration(
                              color: const Color(0xFF3F9DFF),
                              borderRadius: BorderRadius.circular(25),
                            ),
                            child: const Center(
                              child: Text(
                                "Submit",
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFFFFFFFF),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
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

