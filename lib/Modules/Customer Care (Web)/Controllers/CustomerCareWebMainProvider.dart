import 'package:ant_design_flutter/ant_design_flutter.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/modalClass/modals.dart';

import '../../Admin(web)/controllers/admin_controllers.dart';
import '../../Admin(web)/models/adminModels.dart';

class CustomerCareWebMainProvider with ChangeNotifier {
  CustomerCareWebMainProvider() {
    getCustomerTypes();
    getCustomerPhoneOrder();
  }
  final FirebaseFirestore db = FirebaseFirestore.instance;
// customer message controller...........
  TextEditingController customerMessageController = TextEditingController();

  // for Add Product DropDown.....

  bool _isDropdownVisible = false;

  bool get isDropdownVisible => _isDropdownVisible;

  void toggleDropdown() {
    _isDropdownVisible = !_isDropdownVisible;
    notifyListeners();
  }

// delivery date picker.....
  DateTime? _selectedDate;

  DateTime? get selectedDate => _selectedDate;

  void updateDate(DateTime newDate) {
    _selectedDate = newDate;
    notifyListeners();
  }

  // payment type radio botton....
  int _radioSelected = 1; // Default selection
  String _radioVal = 'Cash';

  int get radioSelected => _radioSelected;
  String get radioVal => _radioVal;

  void setRadioSelection(int value, String label) {
    _radioSelected = value;
    _radioVal = label;
    notifyListeners();
  }

  // urgent order..........
  bool isUrgentOrderSelected = false;

  void toggleUrgentOrder() {
    isUrgentOrderSelected = !isUrgentOrderSelected;
    notifyListeners();
  }

  // Reschedule date picker...........

  DateTime? selectedRescheduleDate;
  TextEditingController rescheduleMessageController = TextEditingController();

  Future<void> selectRescheduleDate(BuildContext context) async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedRescheduleDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(9999),
    );

    if (picked != null && picked != selectedRescheduleDate) {
      selectedRescheduleDate = picked;
      notifyListeners();
    }
  }

  // Assign to check Box.......

  bool isSalesmanSelected = false;
  bool isSalesManagerSelected = false;
  bool isSalesExecutiveSelected = false;
  bool isBranchManagerSelected = false;
  bool isCallCenterSelected = false;

  void toggleSalesman(bool value) {
    isSalesmanSelected = value;
    notifyListeners();
  }

  void removeProduct(int index) {
    // Implement the logic to remove the product at the given index
    selectedProducts.removeAt(index);
    notifyListeners();
  }

  void toggleSalesManager(bool value) {
    isSalesManagerSelected = value;
    notifyListeners();
  }

  void toggleSalesExecutive(bool value) {
    isSalesExecutiveSelected = value;
    notifyListeners();
  }

  void toggleBranchManager(bool value) {
    isBranchManagerSelected = value;
    notifyListeners();
  }

  void toggleCallCenter(bool value) {
    isCallCenterSelected = value;
    notifyListeners();
  }

  // for add Product count.............

  List<int> _counters = List.generate(10, (index) => 0);

  int getCount(int index) => _counters[index];

  void increment(int index) {
    _counters[index]++;

    selectedProducts[index].quantity = _counters[index].toDouble();
    notifyListeners();
  }

  void decrement(int index) {
    if (_counters[index] > 0) {
      _counters[index]--;
      selectedProducts[index].quantity = _counters[index].toDouble();
      notifyListeners();
    }
  }

  // customer selected Product..........
  List<SelectedProduct> selectedProducts = [];

  void addProductToOrder(
      String name, String category, AdminProvider adminProvider) {
    String price = '0.0';
    int productIndex = -1;

    if (category == 'Accessories') {
      productIndex = adminProvider.accessoriesNames.indexOf(name);
      if (productIndex != -1 &&
          productIndex < adminProvider.accessoriesLocationPrices.length) {
        price = adminProvider
            .accessoriesLocationPrices[productIndex].dubai.offerPrice;
      }
    } else if (category == 'Pet Bottles') {
      productIndex = adminProvider.petBottlesNames.indexOf(name);
      if (productIndex != -1 &&
          productIndex < adminProvider.petBottlesLocationPrices.length) {
        price = adminProvider
            .petBottlesLocationPrices[productIndex].dubai.offerPrice;
      }
    } else if (category == 'Coupons') {
      price = '0.0';
    }

    int existingIndex = selectedProducts.indexWhere((product) =>
        product.productName == name && product.productCategory == category);

    if (existingIndex != -1) {
      selectedProducts[existingIndex].quantity++;
      _counters[existingIndex]++;
    } else {
      selectedProducts.add(SelectedProduct(
        productName: name,
        productCategory: category,
        price: price,
      ));
      _counters[selectedProducts.length - 1] = 1;
    }

    notifyListeners();
  }
  // selected Product add.........

  void addCustomerPhoneOrder() async {
    String phoneOrderId = DateTime.now().millisecondsSinceEpoch.toString();

    String formattedDate = _selectedDate != null
        ? DateFormat('dd/MM/yy').format(_selectedDate!)
        : '';

    // seleted products in map..........

    Map<String, Map<String, dynamic>> productsMap = {};
    for (var product in selectedProducts) {
      productsMap[product.productName] = {
        'NAME': product.productName,
        'PRICE': product.productPrice,
        'TOTAL_PRICE': product.priceForFirebase,
        'CATEGORY': product.productCategory,
        'QUANTITY': product.quantity
      };
    }

    // create assigned list..............

    List<String> assignedTo = [];
    if (isSalesmanSelected) assignedTo.add('Salesman');
    if (isSalesManagerSelected) assignedTo.add('Sales Manager');
    if (isSalesExecutiveSelected) assignedTo.add('Sales Executive');
    if (isBranchManagerSelected) assignedTo.add('Branch Manager');
    if (isCallCenterSelected) assignedTo.add('Call Center');

    Map<String, dynamic> phoneOrderData = {
      "PHONE_ORDER_ID": phoneOrderId,
      "DELIVERY_DATE": formattedDate,
      "PRODUCTS": productsMap,
      "DOCUMENT_IMAGE": '',
      "URGENT_ORDER": isUrgentOrderSelected ? "Yes" : "No",
      "PAYMENT_TYPE": _radioVal,
      "CUSTOMER_MESSAGE": customerMessageController.text,
      "ASSIGN_TO": assignedTo,
      "ORDER_TIME": DateTime.now(),
    };
    await FirebaseFirestore.instance
        .collection("PHONE_ORDER_CUSTOMER")
        .doc(phoneOrderId)
        .set(phoneOrderData);
    // clearPhoneOrder();
    getCustomerPhoneOrder();
    notifyListeners();
  }

  // clear phone order field..........

  void clearPhoneOrder() {
    customerMessageController.clear();
    _selectedDate = null;
    selectedProducts.clear();
    _counters = List.generate(10, (index) => 0);
    isUrgentOrderSelected = false;
    _radioSelected = 1;
    _radioVal = 'Cash';
    isSalesmanSelected = false;
    isSalesManagerSelected = false;
    isSalesExecutiveSelected = false;
    isBranchManagerSelected = false;
    isCallCenterSelected = false;
    notifyListeners();
  }

  // get phoneOrder Details.........

  List<PhoneOrderDetailsClass> phoneOrderList = [];

  Future<void> getCustomerPhoneOrder() async {
    var datas = await FirebaseFirestore.instance
        .collection("PHONE_ORDER_CUSTOMER")
        .get();

    if (datas.docs.isNotEmpty) {
      phoneOrderList.clear();

      for (var element in datas.docs) {
        print("Data: $element");
        Map<String, dynamic> map = element.data();

        if (map.containsKey("PRODUCTS")) {
          Map<String, dynamic> productsMap = map["PRODUCTS"];

          // Format the timestamp properly
          String formattedDate = "No Date";
          if (map["ORDER_TIME"] != null) {
            DateTime orderTime = map["ORDER_TIME"].toDate();
            formattedDate = DateFormat('dd-MM-yyyy  hh:mm a').format(orderTime);
          }

          productsMap.forEach((key, productData) {
            phoneOrderList.add(
              PhoneOrderDetailsClass(
                productData["NAME"] ?? "No Name",
                productData["PRICE"] != null
                    ? productData["PRICE"].toString()
                    : "0",
                productData["QUANTITY"] != null
                    ? productData["QUANTITY"].toString()
                    : "0",
                formattedDate,
              ),
            );
          });
        }
      }
    }
    notifyListeners();
  }

  String _selectedCustomerType = '';
  String get selectedCustomerType => _selectedCustomerType;
  void updateCustomerType(String customerType) {
    _selectedCustomerType = customerType;
    notifyListeners();
  }

  List<CustomerTypeModel> _customerTypes = [];
  List<String> get customerTypeNames =>
      _customerTypes.map((type) => type.custName).toList();

  Future<void> getCustomerTypes() async {
    try {
      final QuerySnapshot snapshot =
          await db.collection("CUSTOMER_TYPES").get();

      if (snapshot.docs.isNotEmpty) {
        _customerTypes.clear();

        for (var doc in snapshot.docs) {
          final data = doc.data() as Map<String, dynamic>;
          _customerTypes.add(CustomerTypeModel(
            doc.id,
            data['CUSTOMER_NAME'] ?? '',
          ));
        }

        print('Fetched ${_customerTypes.length} customer types');
      } else {
        print('No customer types found in Firestore');
      }

      notifyListeners();
    } catch (e) {
      print('Error fetching customer types: $e');
      _customerTypes = [];
      notifyListeners();
    }
  }
}
