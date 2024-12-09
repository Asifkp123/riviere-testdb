import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Widgets/pendingdetailsCard_widget.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/deliveryInfoCard_Widgets.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class PendingSalesmenList_Salesmanager extends StatelessWidget {
  const PendingSalesmenList_Salesmanager({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const Icon(
              Icons.corporate_fare_outlined,
              size: 12,
              color: black0000,
            ),
            sizedBoxWT3,
            Text_Widget(
              text: 'Building',
              fontSize: font12,
              color: grey8181,
            ),
            sizedBoxWT5,
            const Image(
              image: AssetImage('assets/icons/stackIcon.png'),
              width: 12,
              color: black0000,
            ),
            sizedBoxWT3,
            Text_Widget(
              text: 'floor',
              fontSize: font12,
              color: grey8181,
            ),
            sizedBoxWT5,
            const Icon(
              Icons.circle,
              size: 12,
              color: greenCF08,
            ),
            sizedBoxWT3,
            Text_Widget(
              text: 'New',
              fontSize: font12,
              color: grey8181,
            ),
            sizedBoxWT5,
            const Icon(
              Icons.remove_circle,
              size: 12,
              color: red30000,
            ),
            sizedBoxWT3,
            Text_Widget(
              text: 'DND',
              fontSize: font12,
              color: grey8181,
            ),
            sizedBoxWT5,
          ],
        ),
        sizedBoxHT18,
        ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) => const PendingDetailsCardWidget(
                  showFloorToggleButton: true,
                  showDeliveryButton: true,
                  bottleCount: '100',
                  locationName: '109 A - SHADIYA STC BUILDING',
                ),
            separatorBuilder: (context, index) => sizedBoxHT10,
            itemCount: 3),
      ],
    );
  }
}
