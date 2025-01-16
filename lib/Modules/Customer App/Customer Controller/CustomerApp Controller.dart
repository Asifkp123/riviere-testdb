

import 'package:ant_design_flutter/ant_design_flutter.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/my_functions.dart';

import '../views/GuestCustomer/Views/BottomNavigationBar/Bottom NavigationBarGuestCustomer.dart';
import '../views/GuestCustomer/Views/Home Screen/View/Home Screen/HomeScreenForGuestCustomerApp.dart';
import '../views/LoginCustomer/Views/BottomNavigationBar For LogIn Customer/BottomNavigationBarForLoginCustomer.dart';
import '../views/LoginCustomer/Views/Home Screen/HomeScreenForLoginCustomerApp.dart';
import '../views/SubscriberCustomer/BottomNavigation Bar/BottomNavigatioBarForSubscriberCustomer.dart';
import '../views/SubscriberCustomer/Home/views/HomeScreen/homeScreenForSubscriberApp.dart';

class CustomerController extends ChangeNotifier{


  // Bottom Navigation Bar For GuestCutomerApp
  int _currentIndex = 0;
  int get currentIndex => _currentIndex;

  void updatedIndexForCustomerAppBottomBar(int index){
    _currentIndex = index;
    notifyListeners();
  }


  // Bottom Navigation Bar For LoginCustomerApp
  int _LoginAppCurrentIndex = 0;
  int get loginCustomerAppCurrentIndex => _LoginAppCurrentIndex;

  void updateLoginCustomerAppBottomBarIndex(int index) {
    _LoginAppCurrentIndex = index;
    notifyListeners();
  }


  //for increment and decrement for operations

  int _quantity = 1;

  int get quantity => _quantity;

  void increment() {
    _quantity++;
    notifyListeners();
  }

  void decrement() {
    if (_quantity > 1) {
      _quantity--;
      notifyListeners();
    }
  }


  final List<int> _counts = List.generate(4, (index) => 1);

  List<int> get counts => _counts;

  void incrementCount(int index) {
    _counts[index]++;
    notifyListeners();
  }

  void decrementCount(int index) {
    if (_counts[index] > 0) {
      _counts[index]--;
      notifyListeners();
    }
  }

  bool isExpanded = false;

  void toggle() {
    isExpanded = !isExpanded;
    notifyListeners();
  }


  String _selectedtab = "All Orders";
  String get selectedTab => _selectedtab;

  void setSelectedTab(String category) {
    _selectedtab = category;
    notifyListeners();
  }



  int _selectedIndextab = 0; // Default: No subject selected
  int get selectedIndexTab => _selectedIndextab;

  void setSelectedIndexTab(int index) {
    _selectedIndextab = index;
    notifyListeners();
  }

  bool isExpandedprof = false;

  void toggleprof() {
    isExpandedprof = !isExpandedprof;
    notifyListeners();
  }



  int? _selectedIndex;

  int? get selectedIndex => _selectedIndex;

  void selectIndex(int index) {
    _selectedIndex = index;
    notifyListeners();
  }



  bool isExpandedsub = false;

  void toggleSub() {
    isExpandedsub = !isExpandedsub;
    notifyListeners();
  }


  bool _isautoval = false;
  bool get isautoval => _isautoval;

  void toggleautoval(bool value) {
    _isautoval = value;
    notifyListeners();
  }

  bool _isnot = false;
  bool get isnotif => _isnot;

  void togglenot(bool value) {
    _isnot = value;
    notifyListeners();
  }


  bool _isotp = false;
  bool get isotp => _isotp;

  void toggleotp(bool value) {
    _isotp = value;
    notifyListeners();
  }



  bool isExpandedmethod = false;

  void togglemethod() {
    isExpandedmethod = !isExpandedmethod;
    notifyListeners();
  }

  // bool isExtraExpanded(int index) => _isExpandedList[index];
  // bool isCancelExpanded(int index) => _isExpandedList[index];
  // bool isLostExpanded(int index) => _isExpandedList[index];
  // bool isReturnExpanded(int index) => _isExpandedList[index];
  // List<bool> _isExpandedList = List.filled(5, false); // Assuming 5 items
  //
  // bool isExpanded(int index) => _isExpandedList[index];
  // void toggle(int index) {
  //   _isExpandedList[index] = !_isExpandedList[index];
  //   notifyListeners();
  // }

//service agreement tabs
  String _selectedCustomerAppCategory = "New";
  String get selectedCustomerAppCategory => _selectedCustomerAppCategory;

  /// for  complaint registration
  int _selectedOption = 0; // Track the selected radio button

  int get selectedOption => _selectedOption;

  void updateSelectedOption(int value) {
    _selectedOption = value;
    notifyListeners(); // Notify listeners to update the UI
  }


  // service and pending change for previous complainPage

  // Maintain the status of each complaint (initially all are 'Pending')
  List<String> complaintStatus = List.generate(4, (_) => "Pending");

  // Function to change the status to 'Serviced' and notify listeners
  void changeStatusToServiced(int index) {
    complaintStatus[index] = "Serviced";
    notifyListeners();  // Notify all listeners (widgets) to rebuild
  }

  // check page Navigation For CustomerApp otp page
  TextEditingController otpControllerCA = TextEditingController();

  int  firstOtp = 111111;
  int  secondOtp = 222222;
  int  thirdOtp = 333333;
  void pageNavigationForCustomerApp(BuildContext context){
    final enterOtp = otpControllerCA.text.trim();

    if(enterOtp == firstOtp.toString()){
      callNextReplacement(BottomNavigationBarForGuestCustomerApp(),context);
    }else if(enterOtp == secondOtp.toString()){
      callNextReplacement(BottomNavigationBarForLoginCustomer(),context);
    }else if(enterOtp == thirdOtp.toString()){
      callNextReplacement(BottomNavigationBarForSubscriberCustomer(),context);
    }
  }
  notifyListeners();

  // increment for GallonBottle guestApp
  int fiveGallonBottleQuantity = 0; // Initial quantity value

  void incrementFive() {
    fiveGallonBottleQuantity++;
    notifyListeners();
  }

  void decrementFive() {
    if (fiveGallonBottleQuantity > 0) {
      fiveGallonBottleQuantity--;
      notifyListeners();
    }
  }

  // increment for GallonBottle SubApp
  int fiveGallonBottleSubAppQuantity = 0; // Initial quantity value

  void incrementFiveSubApp() {
    fiveGallonBottleSubAppQuantity++;
    notifyListeners();
  }

  void decrementFiveSubApp() {
    if (fiveGallonBottleSubAppQuantity > 0) {
      fiveGallonBottleSubAppQuantity--;
      notifyListeners();
    }
  }

  // increment for GallonBottle LogIn
  int fiveGallonBottleLogInAppQuantity = 0; // Initial quantity value

  void incrementFiveLogInApp() {
    fiveGallonBottleLogInAppQuantity++;
    notifyListeners();
  }

  void decrementFiveLogInApp() {
    if (fiveGallonBottleLogInAppQuantity > 0) {
      fiveGallonBottleLogInAppQuantity--;
      notifyListeners();
    }
  }
  /// for cart gif to go to cart

  String _buttonText = 'Add to Cart';

  String get buttonText => _buttonText;

  void updateButtonText(String newText) {
    _buttonText = newText;
    notifyListeners();
  }


}