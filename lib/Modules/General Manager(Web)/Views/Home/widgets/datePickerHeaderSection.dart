import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/branchProvider.dart';
import 'package:riviere/Widgets/calendarWidgets/horizontalCalender_Widget.dart';

class ResponsiveDatePickerHeaderSection extends StatelessWidget {
  const ResponsiveDatePickerHeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    final branchValue = Provider.of<BranchProvider>(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Column(
        children: [
          Container(height: 110, child: HorizontalCalendar(staffRegionId: '',)),
          sizedBoxHT10,
          Row(
            children: [
              Expanded(
                child: InkWell(
                  onTap: () =>
                      branchValue.fromeDatepickerForBranchHome(context),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                        vertical: 13, horizontal: 16),
                    decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                            color:
                                CupertinoColors.inactiveGray.withOpacity(0.34),
                            width: 1)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        branchValue.selectedFromDateBranchHome != null
                            ? Text(DateFormat('dd/MM/yyyy').format(
                                branchValue.selectedFromDateBranchHome!))
                            : Text("From Date",
                                style: GoogleFonts.poppins(
                                  color: grey5454,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 14,
                                )),
                        const Icon(
                          Icons.calendar_month,
                          color: grey5454,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              sizedBoxWT15,
              Expanded(
                child: InkWell(
                  onTap: () => branchValue.ToDatepickerForBranchHome(context),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                        vertical: 13, horizontal: 16),
                    decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                            color:
                                CupertinoColors.inactiveGray.withOpacity(0.34),
                            width: 1)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        branchValue.selectedToDateBranchHome != null
                            ? Text(DateFormat('dd/MM/yyyy')
                                .format(branchValue.selectedToDateBranchHome!))
                            : Text("To Date",
                                style: GoogleFonts.poppins(
                                  color: grey5454,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 14,
                                )),
                        const Icon(
                          Icons.calendar_month,
                          color: grey5454,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
