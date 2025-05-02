import 'package:ant_design_flutter/ant_design_flutter.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Admin(web)/models/adminModels.dart';

import '../model/CorpurateCustomerListModel.dart';


class HeadCashierMainProvider with ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;


  /// Head cashier fetch function ........

  List<StaffDetailsClass> headCashierList = [];

  bool isLoading = false;
  String errorMessage = 'Error fetching head cashier';

  Future<void> fetchHeadCashiers() async {
    try {
      isLoading = true;
      notifyListeners();

      headCashierList.clear();

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String regionId = prefs.getString('staffRegionId') ?? "";
      print("rrrrrrrrrrrrr"+regionId);

      final QuerySnapshot staffSnapshot = await db
          .collection('STAFF_DETAILS')
          .where('STAFF_JOB_ROLE', isEqualTo: 'Cashier')
          .where('STAFF_REGION_ID', isEqualTo: regionId)
          .get();

      for (var doc in staffSnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        StaffDetailsClass staff = StaffDetailsClass(
          data['transferToRouteNumber'] ?? '',
          data['section'] ?? '',
          data['transferToRouteId'] ?? '',
          data['staffJobRole'] ?? '',
          data['staffId'] ?? '',
          data['staffRegion'] ?? '',
          data['staffRegionId'] ?? '',
          data['staffEmployeeId'] ?? '',
          data['staffEmiratesId'] ?? '',
          data['staffName'] ?? '',
          data['staffImage'] ?? '',
          data['staffPhoneNumber'] ?? '',
          data['staffWhatsappNumber'] ?? '',
          data['stafflatitude'] ?? '',
          data['stafflongitude'] ?? '',
          (data['staffRoute'] ?? []).cast<String>(),
          (data['staffRouteId'] ?? []).cast<String>(),
          data['activeCustomer'] ?? '',
          data['addedDate'] ?? '',
          isDeactivated: data['isDeactivated'] ?? false,
        );

        headCashierList.add(staff);
      }

      isLoading = false;
      notifyListeners();
    } catch (e) {
      isLoading = false;
      errorMessage = e.toString();
      notifyListeners();
    }
  }











  /// fetch corpurate customer list

List<corpurateCustomerModelList> corporatesCustomerModelList=[];

  void fetchCorporateCustomer(){
 db.collection("CUSTOMERS").get().then((value) {
   if(value.docs.isNotEmpty){
     for(var element in value.docs){
       Map<dynamic,dynamic> map=element.data() as Map;
       corporatesCustomerModelList.add(corpurateCustomerModelList(
           element.id,
           map["CUSTOMER_NAME"]??'',
           map["CUSTOMER_PHONE"]??'',
           map["CUSTOMER_CATEGORY"]??'',
           map["BUILDING_NAME"]??'',
           map["BUILDING_NUMBER"]??'',
       ));
       notifyListeners();

     }
   }

 },);

 notifyListeners();
 }




}