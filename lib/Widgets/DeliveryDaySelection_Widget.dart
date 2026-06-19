import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/showBottomSheerCustom.dart';

class DeliveryDaySelectionButton_Widget extends StatelessWidget {
  final SalesExecutiveProvider provider;
  final bool isMandatory;

  const DeliveryDaySelectionButton_Widget({
    Key? key,
    required this.provider,
    this.isMandatory = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              "Delivery day",
              style: GoogleFonts.poppins(
                textStyle: const TextStyle(
                  color: grey5454,
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            if (isMandatory)
              const Text(
                ' *',
                style: TextStyle(
                  color: Colors.red,
                  fontSize: 13,
                ),
              ),
          ],
        ),
        const SizedBox(height: 5),
        InkWell(
          onTap: () async {
            if (provider.deliveryDayList.isEmpty) {
              await provider.fetchDeliveryDays();
            }
            provider.setSelectedDeliveryDays();
            showWeekBottomSheet(context, provider.enquiryCustomerDeliveryDayCt.text);
          },
          child: Container(
            height: 48,
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              color: whiteFFFF,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    provider.selectedDeliveryDays.isEmpty
                        ? "Select Days"
                        : "Selected (${provider.selectedDeliveryDays.length})",
                    style: GoogleFonts.poppins(
                      color: provider.selectedDeliveryDays.isEmpty ? greyB2B2 : black0000,
                      fontSize: 13,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const Icon(Icons.calendar_month_rounded, color: grey9B9B, size: 20),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class SelectedDeliveryDaysChips_Widget extends StatelessWidget {
  final SalesExecutiveProvider provider;

  const SelectedDeliveryDaysChips_Widget({Key? key, required this.provider}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (provider.selectedDeliveryDays.isEmpty) return const SizedBox.shrink();

    return Container(
      height: 40,
      margin: const EdgeInsets.only(top: 10),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: provider.selectedDeliveryDays.length,
        itemBuilder: (context, index) {
          String day = provider.selectedDeliveryDays[index];
          return Container(
            margin: const EdgeInsets.only(right: 8),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: violet3F9D.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: violet3F9D.withOpacity(0.3)),
            ),
            child: Center(
              child: Text(
                day,
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  color: violet3F9D,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
