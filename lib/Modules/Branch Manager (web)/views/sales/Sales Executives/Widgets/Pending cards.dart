

import 'package:ant_design_flutter/ant_design_flutter.dart';

import '../../../../../SalesManager/views/SalesManScreen/Widgets/pendingdetailsCard_widget.dart';


Widget buildBuildingContainers(BuildContext context,String addedById,String addedByName,String addedByPhone) {
  return Row(
    children: [
      // Expanded(
      //   child: PendingDetailsCardWidget(
      //     showFloorToggleButton: true,
      //     showDeliveryButton: true,
      //     bottleCount: '100',
      //     locationName: '109 A - SHADIYA STC BUILDING',
      //     shareToDriveButtonName: 'Change Day or Route',
      //     addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,
      //   ),
      // ),
      SizedBox(
        width: 20,
      ),
      // Expanded(
      //   child: PendingDetailsCardWidget(
      //     showFloorToggleButton: true,
      //     showDeliveryButton: true,
      //     bottleCount: '100',
      //     locationName: '109 A - SHADIYA STC BUILDING',
      //     shareToDriveButtonName: 'Change Day or Route',
      //     addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,
      //     building: ,
      //   ),
      // ),
    ],
  );
}

