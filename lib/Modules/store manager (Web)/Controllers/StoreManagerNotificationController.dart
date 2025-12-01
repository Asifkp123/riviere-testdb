import 'package:flutter/cupertino.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StoreManagerNotificationProvider extends ChangeNotifier {


  List<Map<String, dynamic>> _notifications = [];
  List<Map<String, dynamic>> _adminNotifications = [];
  List<Map<String, dynamic>> _allNotifications = [];
  bool _isLoading = true;
  String? _error;

  List<Map<String, dynamic>> get notifications => _notifications;
  List<Map<String, dynamic>> get adminNotifications => _adminNotifications;
  List<Map<String, dynamic>> get allNotifications => _allNotifications;
  bool get isLoading => _isLoading;
  String? get error => _error;

  StoreManagerNotificationProvider() {
    fetchNotifications();
    fetchAdminNotifications();
  }

  Future<void> fetchNotifications() async {
    try {
      _isLoading = true;
      notifyListeners();

      // Your fetching logic here
      final snapshot = await FirebaseFirestore.instance
          .collection('NOTIFICATIONS')
          .where("TYPE", isEqualTo: "LOW_STOCK").orderBy("NOTIFICATION_ADDED_TIME", descending: true).limit(100)
          .get();

      _notifications = snapshot.docs.map((doc) => doc.data()).toList();
      _error = null;
      _combineAllNotifications();
    } catch (e) {
      print("Error fetching notifications: $e");
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }






  Future<void> fetchLowStockProducts() async {
   SharedPreferences prefs = await SharedPreferences.getInstance();
    String? savedRegionId = prefs.getString('staffRegionId');

    List<Map<String, dynamic>> lowStockProducts = [];

    final stocksSnapshot = await FirebaseFirestore.instance
        .collection('STOCKS')
        .where("REGION_ID", isEqualTo: savedRegionId)
        .where("TYPE", isEqualTo: "WAREHOUSE")
        .get();

    for (var stockDoc in stocksSnapshot.docs) {
      final productsSnapshot = await stockDoc.reference.collection('PRODUCTS').get();

      for (var productDoc in productsSnapshot.docs) {
        final data = productDoc.data();
        final stock = data['STOCK'];
        final minimumStock = data['MINIMUM_STOCK'];
        final previousStock = data['PREVIOUS_STOCK']??0;

        if (stock != null && minimumStock != null && stock < minimumStock) {
          if(previousStock!=stock){
            print("dkjfsncdmksl");
            await FirebaseFirestore.instance
                .collection('STOCKS').doc(stockDoc.id)
                .collection('PRODUCTS').doc(productDoc.id)
                .update({'PREVIOUS_STOCK': stock});
          addNotificationsToFireStore(data, savedRegionId);
          lowStockProducts.add(data);
          }else{
            print("stock is not less than minimum stock");
          }
        }
      }

      print(lowStockProducts.length);
      print("sekredhjskwla");
    }

  }


  void addNotificationsToFireStore( Map<String, dynamic> data,String? regionId) {
    DateTime now = DateTime.now();
    String id = now.millisecondsSinceEpoch.toString();
    Map<String, dynamic> notificationData = {
      'ID': id,
      'TYPE':"LOW_STOCK",
      'STATUS':"NEW",
      'NOTIFICATION_ADDED_TIME':DateTime.now(),
      'NAME': data['NAME'],
      'PRODUCT_CATEGORY_ID': data['PRODUCT_CATEGORY_ID'],
      'PRODUCT_CATEGORY_NAME': data['PRODUCT_CATEGORY_NAME'],
      'PRODUCT_ID': data['PRODUCT_ID'],
      'PRODUCT_IMAGE': data['PRODUCT_IMAGE'],
      'MINIMUM_STOCK': data['MINIMUM_STOCK'],
      'STOCK': data['STOCK'],
      'REGION_ID':regionId,
    };
    FirebaseFirestore.instance
        .collection('NOTIFICATIONS').doc(id).set(notificationData);
  fetchNotifications();

  }




Future<Stream<int>> listenNotificationCount() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  String? savedRegionId = prefs.getString('staffRegionId');
  return FirebaseFirestore.instance
      .collection('NOTIFICATIONS')
      .where("REGION_ID", isEqualTo: savedRegionId)
      .where("TYPE", isEqualTo: "LOW_STOCK")
      .where("STATUS", isEqualTo: "NEW")
      .snapshots()
      .map((snapshot) => snapshot.docs.length);
}


  Future<void> changeNotificationStatus() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? savedRegionId = prefs.getString('staffRegionId');
    if (savedRegionId == null) return;
    QuerySnapshot querySnapshot = await FirebaseFirestore.instance
        .collection('NOTIFICATIONS')
        .where("REGION_ID", isEqualTo: savedRegionId)
        .where("TYPE", isEqualTo: "LOW_STOCK")
        .where("STATUS", isEqualTo: "NEW")
        .get();
    for (var doc in querySnapshot.docs) {
      await doc.reference.update({"STATUS": "READ"});
    }
  }

  Future<void> fetchAdminNotifications() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? savedRegionId = prefs.getString('staffRegionId');

      if (savedRegionId == null) return;

      final snapshot = await FirebaseFirestore.instance
          .collection('NOTIFICATIONS')
          .where('NOTIFICATION_ADDED_BY', isEqualTo: 'ADMIN')
          // .where('NOTIFICATION_JOB_ROLE', isEqualTo: 'Store Manager')
          .where('NOTIFICATION_REGION_ID', arrayContains: savedRegionId)
          .orderBy('NOTIFICATION_ADDED_TIME', descending: true)
          .get();

      _adminNotifications = snapshot.docs.map((doc) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        data['type'] = 'admin';
        return data;
      }).toList();

      _combineAllNotifications();
    } catch (e) {
      print("Error fetching admin notifications: $e");
    }
  }

  void _combineAllNotifications() {
    _allNotifications.clear();

    for (var notification in _notifications) {
      Map<String, dynamic> stockNotification = Map.from(notification);
      stockNotification['type'] = 'stock';
      _allNotifications.add(stockNotification);
    }

    _allNotifications.addAll(_adminNotifications);
    _allNotifications.sort((a, b) {
      DateTime dateA, dateB;

      if (a['type'] == 'stock') {
        dateA = (a['NOTIFICATION_ADDED_TIME'] as Timestamp?)?.toDate() ?? DateTime.now();
      } else {
        dateA = (a['NOTIFICATION_ADDED_TIME'] as Timestamp?)?.toDate() ?? DateTime.now();
      }

      if (b['type'] == 'stock') {
        dateB = (b['NOTIFICATION_ADDED_TIME'] as Timestamp?)?.toDate() ?? DateTime.now();
      } else {
        dateB = (b['NOTIFICATION_ADDED_TIME'] as Timestamp?)?.toDate() ?? DateTime.now();
      }

      return dateB.compareTo(dateA);
    });
  }



}