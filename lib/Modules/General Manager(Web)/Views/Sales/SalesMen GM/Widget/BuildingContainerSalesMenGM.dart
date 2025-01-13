

import 'package:ant_design_flutter/ant_design_flutter.dart';

import '../../../../../SalesManager/views/SalesManScreen/Widgets/pendingdetailsCard_widget.dart';
import 'PendingCardForSalesMenGM.dart';


Widget BuildingContainersSalesMen_GM(BuildContext context) {
  return Row(
    children: [
      Expanded(
        child: PendingDetailsCardWidgetSalesGM(
          showFloorToggleButton: true,
          showDeliveryButton: true,
          bottleCount: '100',
          locationName: '109 A - SHADIYA STC BUILDING',
          shareToDriveButtonName: 'Change Day or Route',
        ),
      ),
      SizedBox(
        width: 20,
      ),
      Expanded(
        child: PendingDetailsCardWidgetSalesGM(
          showFloorToggleButton: true,
          showDeliveryButton: true,
          bottleCount: '100',
          locationName: '109 A - SHADIYA STC BUILDING',
          shareToDriveButtonName: 'Change Day or Route',
        ),
      ),
    ],
  );
}

