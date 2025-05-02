import 'package:ant_design_flutter/ant_design_flutter.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../model/CorpurateCustomerListModel.dart';


class HeadCashierMainProvider with ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;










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