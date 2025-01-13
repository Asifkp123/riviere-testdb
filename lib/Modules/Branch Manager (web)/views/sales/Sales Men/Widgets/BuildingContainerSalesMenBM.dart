
import 'package:ant_design_flutter/ant_design_flutter.dart';
import '../../../../../General Manager(Web)/Views/Sales/SalesMen GM/Widget/PendingCardForSalesMenGM.dart';
import '../../../../../SalesManager/views/SalesManScreen/Widgets/pendingdetailsCard_widget.dart';
import 'PendingCardSalesMenBM.dart';



Widget BuildingContainersSalesMen_BM(BuildContext context) {
  return Row(
    children: [
      Expanded(
        child: PendingDetailsCardWidgetSalesBM(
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
        child: PendingDetailsCardWidgetSalesBM(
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

