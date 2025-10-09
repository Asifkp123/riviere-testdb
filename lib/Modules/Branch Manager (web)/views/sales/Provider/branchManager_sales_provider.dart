import 'package:ant_design_flutter/ant_design_flutter.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../Sales Men/models/BranchSalesManModel.dart';


class BranchManagerSalesProvider extends ChangeNotifier{
  final FirebaseFirestore db = FirebaseFirestore.instance;
  List<BranchSalesManModel> branchWiseSalesManList=[];
  List<BranchSalesManModel> filterBranchWiseSalesManList=[];

  bool loaderBool=false;
  Future<void> fetchBranchWiseSalesMan() async {
    branchWiseSalesManList.clear();
    filterBranchWiseSalesManList.clear();
    loaderBool=true;
    notifyListeners();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String regionID = prefs.getString('regionId').toString();

    print(regionID+' JRRKRF ');
    final querySnapshot = await db
        .collection('STAFF_DETAILS')
        .where("STAFF_REGION_ID", isEqualTo: regionID)
        .where("STAFF_JOB_ROLE", isEqualTo: 'Salesman')
        .get();

    if (querySnapshot.docs.isNotEmpty) {
      for (var element in querySnapshot.docs) {
        Map<String, dynamic> map = element.data() as Map<String, dynamic>;

        List<String> routes = [];
        if (map["STAFF_ROUTE"] is List) {
          routes = List<String>.from(map["STAFF_ROUTE"]);
        } else if (map["STAFF_ROUTE"] != null) {
          routes = [map["STAFF_ROUTE"].toString()];
        }

        List<String> routeIds = [];
        if (map["STAFF_ROUTE_ID"] is List) {
          routeIds = List<String>.from(map["STAFF_ROUTE_ID"]);
        } else if (map["STAFF_ROUTE_ID"] != null) {
          routeIds = [map["STAFF_ROUTE_ID"].toString()];
        }

        // ✅ Extract image string
        String? base64Image = map["STAFF_IMAGE_BASE64"];

        branchWiseSalesManList.add(
          BranchSalesManModel(
            element.id,
            map["STAFF_ID"] ?? "",
            map["STAFF_NAME"] ?? "",
            map["STAFF_PHONE_NUMBER"] ?? "",
            routes,
            routeIds,
            map["STAFF_REGION"] ?? "",
            map["STAFF_REGION_ID"] ?? "",
            false,
            (map["CREDIT_LIMIT"] ?? 0).toDouble(),
            map["STAFF_JOB_ROLE"] ?? "",
            map["STAFF_EMPLOYEE_ID"] ?? "",
            map["STAFF_EMIRATES_ID"] ?? "",
            map["SECTION"] ?? "",
            base64Image: base64Image,
          ),
        );
      }

      filterBranchWiseSalesManList = branchWiseSalesManList;
      loaderBool=false;
      print("✅ Salesmen fetched: ${branchWiseSalesManList.length}");
      notifyListeners();
    }
  }


  late BranchSalesManModel salesmanDetails;

  void setSalesManDetails(BranchSalesManModel details){
    salesmanDetails=details;
    notifyListeners();
  }




}