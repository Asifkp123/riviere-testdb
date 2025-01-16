import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_web_controller.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/crmController.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/dashboardScreenControllerForBM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/inventoryControllers.dart';
import 'package:riviere/Modules/Customer%20App/views/LoginCustomer/Views/LoginCustomerController/LogInController.dart';
// import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/salesControllerGM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/salesControllerGM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/salesController.dart';
import 'package:riviere/Modules/Cashier(Web)/Views/cashier_homescreen.dart';
import 'package:riviere/Modules/Cashier(Web)/Views/cashier_searchscreen.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/DashboardScreen/dashboardScreenMain.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/serviceAgreementControllers.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/DashboardScreen/dashboardScreenMain.dart';
import 'package:riviere/Modules/Customer%20App/views/GuestCustomer/Views/Home%20Screen/View/notificationScreen/notificationScreen_CA.dart';
import 'package:riviere/Modules/Customer%20App/views/Login%20Screen/otpScreen.dart';
import 'package:riviere/Modules/Customer%20App/views/LoginCustomer/Views/Home%20Screen/views/notification%20screen%20in%20logined%20Screen/notificationScreenSubsc_CA.dart';
import 'package:riviere/Modules/Customer%20App/views/SubscriberCustomer/Home/views/notificationScreen/notificationScreenSubsc_CA.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/pagination_screen_controller.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/Controllers/home_screen_controller.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/Controllers/dashboardScreenController.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/salesControllerGM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Home/NewCustomers.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Home/NewCustomers.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/headCashierDashboardScreenController.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/head_cashier_controllers.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/homeScreenController.dart';
import 'package:riviere/Modules/SalesManager/controllers/Salesman/salesmanController_SalesManager.dart';
import 'package:riviere/Modules/SalesManager/controllers/notificationScreenController.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesExecutiveScreenController.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesmanager_Home_Screen_Controller.dart';
import 'package:riviere/Modules/Salesman/controllers/customerDetailScreenController.dart';
import 'package:riviere/Modules/Salesman/controllers/customerStatusScreenController.dart';
import 'package:riviere/Modules/Salesman/controllers/saleReportScreenController.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Modules/Salesman/controllers/serviceAgreementController.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/inventoryScreenController.dart';
import 'package:riviere/Providers/storeManagerProvider.dart';

import 'Modules/Admin(web)/views/addRoutesScreen/addRoutesScreen.dart';
import 'Modules/Branch Manager (web)/Branch Controller/branchControllers.dart';

import 'Modules/Branch Manager (web)/views/CRM/newCustomerScreenCRM_BM.dart';
import 'Modules/Branch Manager (web)/views/Missing Adjustment/Missing Excess Tab.dart';
import 'Modules/Branch Manager (web)/views/sales/Drivers/driver Toggle.dart';
import 'Modules/Branch Manager (web)/views/sales/Sales Executives/sales Executive Toggle.dart';
import 'Modules/Branch Manager (web)/views/sales/Sales Men/sales Men Toggle.dart';
import 'Modules/Branch Manager (web)/views/sales/Sales Report For Driver/salesReprtoTabBarDriverBM.dart';
import 'Modules/Branch Manager (web)/views/sales/sales Report For SalesMen Bm/SalesReportTabBarSalesMenBM.dart';
import 'Modules/Branch Manager (web)/views/sales/sales Report for Sales Exicutive/sales Report TabBars For Sales Exicutive.dart';

import 'Modules/Branch Manager (web)/Branch Controller/serviceAgreementControllers.dart';
import 'Modules/Branch Manager (web)/views/Accounts/headCashierScreen_BM.dart';
import 'Modules/Branch Manager (web)/views/Accounts/head_cashiers/head_cashiers_home.dart';
import 'Modules/Branch Manager (web)/views/Accounts/head_cashiers/head_cashiers_info.dart';
import 'Modules/Branch Manager (web)/views/Accounts/head_cashiers/head_cashiers_tabsubpage.dart';
import 'Modules/Branch Manager (web)/views/CRM/ExistingCustomerBM.dart';
import 'Modules/Branch Manager (web)/views/CRM/otherCallBM.dart';
import 'Modules/Branch Manager (web)/views/CRM/views/Phone_Orders.dart';
import 'Modules/Branch Manager (web)/views/CRM/views/Total_Raised_Tickets.dart';
import 'Modules/Branch Manager (web)/views/CRM/views/dashboardScreen/dashboardScreenForCMR.dart';
import 'Modules/Branch Manager (web)/views/HomeScreen/homeScreen.dart';
import 'Modules/Branch Manager (web)/views/Store/inventoryReport/inventoryScreen_tabBar.dart';
import 'Modules/Branch Manager (web)/views/sales/Route/normalAndStaticToggle.dart';
import 'Modules/Branch Manager (web)/views/sales/Sales Executives/sales Executive Toggle.dart';
import 'Modules/Branch Manager (web)/views/sales/Sales Men/sales Men Toggle.dart';
import 'Modules/Branch Manager (web)/views/serviceAgreement_tabBar.dart';
import 'Modules/Branch Manager (web)/views/Missing Adjustment/Missing Excess Tab.dart';
import 'Modules/Branch Manager (web)/views/sales/customers/customersScreen_BM.dart';
import 'Modules/Cashier(Web)/Controllers/casher_controller.dart';
import 'Modules/Cashier(Web)/Views/cashier_routesearchscreen.dart';
import 'Modules/Cashier(Web)/Views/cashier_settlementreport.dart';
import 'Modules/Cashier(Web)/Views/company_ adjustment_for_cashier.dart';
import 'Modules/Cashier(Web)/Views/corporate_ customers_for_cashier.dart';
import 'Modules/Cashier(Web)/Views/coupon_book_sale_for_cashier.dart';
import 'Modules/Cashier(Web)/Views/coupon_details_for_cashier.dart';
import 'Modules/Cashier(Web)/Views/credit_settlement_screen.dart';
import 'Modules/Cashier(Web)/Views/maintenancecharge_cashierscreen.dart';
import 'Modules/Cashier(Web)/Views/penalty_for_cashier.dart';
import 'Modules/Cashier(Web)/Views/sales_by_card_for_cashier.dart';
import 'Modules/Cashier(Web)/Views/sales_by_cash_for_cashier.dart';
import 'Modules/Cashier(Web)/Views/sales_by_credit_for_cashier.dart';
import 'Modules/Cashier(Web)/Views/sales_by_offline_coupon_cashier.dart';
import 'Modules/Cashier(Web)/Views/sales_by_online_coupon_cashier.dart';
import 'Modules/Cashier(Web)/Views/total_recieved_amount_for_cashier.dart';
import 'Modules/Cashier(Web)/Views/total_sales_amount_for_cashier.dart';
import 'Modules/Customer App/Customer Controller/CustomerApp Controller.dart';
import 'Modules/Customer App/Customer Controller/subscriberController.dart';
import 'Modules/Customer App/views/GuestCustomer/Views/Home Screen/View/riviere1.5LtrBittleScreen.dart';
import 'Modules/Customer App/views/GuestCustomer/Views/Home Screen/View/bestOfferScreen.dart';
import 'Modules/Customer App/views/GuestCustomer/Views/BottomNavigationBar/Bottom NavigationBarGuestCustomer.dart';
import 'Modules/Customer App/views/GuestCustomer/Views/Payment/PaymentPageGuestApp.dart';
import 'Modules/Customer App/views/Login Screen/SplashScreen.dart';
import 'Modules/Customer App/views/LoginCustomer/ActivityLogsPage.dart';
import 'Modules/Customer App/views/GuestCustomer/Views/Profile/Views/profileScreen.dart';
import 'Modules/Customer App/views/GuestCustomer/Views/Subscription/Views/subscribeNowScreen.dart';
import 'Modules/Customer App/views/Login Screen/SplashScreen.dart';
import 'Modules/Customer App/views/LoginCustomer/Views/BottomNavigationBar For LogIn Customer/BottomNavigationBarForLoginCustomer.dart';
import 'Modules/Customer App/views/LoginCustomer/Views/Home Screen/CouponPage/CouponPageLogInApp.dart';
import 'Modules/Customer App/views/LoginCustomer/Views/Home Screen/bestOfferLC.dart';
import 'Modules/Customer App/views/LoginCustomer/Views/Home Screen/hot&coolDispenserLC.dart';
import 'Modules/Customer App/views/LoginCustomer/Views/LoginCustomerController/LogInController.dart';
import 'Modules/Customer App/views/LoginCustomer/Views/Subscription/subScriptionLC.dart';
import 'Modules/Customer App/views/LoginCustomer/Views/Subscription/subScriptionNowLC.dart';
import 'Modules/Customer App/views/SubscriberCustomer/AddToCart/addToCartSubApp.dart';
import 'Modules/Customer App/views/SubscriberCustomer/Cart/cartpage_subscriber.dart';
import 'Modules/Customer App/views/SubscriberCustomer/Home/views/HomeScreen/CouponPage/CouponListWidgetSubApp.dart';
import 'Modules/Customer App/views/SubscriberCustomer/Home/views/HomeScreen/CouponPage/CouponPageSubApp.dart';
import 'Modules/Customer App/views/SubscriberCustomer/Home/views/HomeScreen/FiveGallonBottleSubApp/FiveGallonDetailsPageSubApp.dart';
import 'Modules/Customer App/views/SubscriberCustomer/Home/views/HomeScreen/homeScreenForSubscriberApp.dart';
import 'Modules/Customer App/views/SubscriberCustomer/Home/views/bestOfferSC.dart';
// import 'Modules/Customer App/views/GuestCustomer/Views/Home Screen/View/Bottom NavigationBar.dart';
import 'Modules/Customer App/views/GuestCustomer/Views/BottomNavigationBar/Bottom NavigationBarGuestCustomer.dart';
import 'Modules/Customer App/views/GuestCustomer/Views/Home Screen/View/Home Screen/HomeScreenForGuestCustomerApp.dart';
import 'Modules/Customer App/views/Login Screen/getOtpScreen.dart';
import 'Modules/Customer App/views/Login Screen/otpScreen.dart';
import 'Modules/Customer App/views/LoginCustomer/Views/Home Screen/HomeScreenForLoginCustomerApp.dart';
import 'Modules/Customer App/views/SubscriberCustomer/BottomNavigation Bar/BottomNavigatioBarForSubscriberCustomer.dart';

import 'Modules/Customer App/views/GuestCustomer/Views/Home Screen/View/hotCoolDispenser.dart';
import 'Modules/Customer App/views/Login Screen/addLocationScreen.dart';
import 'Modules/Customer App/views/LoginCustomer/Views/Cart/cartpage.dart';
import 'Modules/Customer App/views/LoginCustomer/Views/Home Screen/ChatWithUs.dart';
import 'Modules/Customer App/views/LoginCustomer/Views/Profile/MyordersCustomer.dart';
import 'Modules/Customer App/views/LoginCustomer/Views/Profile/customerSupportLogin.dart';
import 'Modules/Customer App/views/LoginCustomer/Views/Profile/invoice_customer.dart';
import 'Modules/Customer App/views/SubscriberCustomer/Home/views/bottleProductDetailsScreenSubscribed_CA.dart';
import 'Modules/Customer App/views/SubscriberCustomer/Home/views/doNotDisturbScreen_CA.dart';
import 'Modules/Customer App/views/SubscriberCustomer/Home/views/hot&coolDispenserSC.dart';
import 'Modules/Customer App/views/SubscriberCustomer/Home/views/notificationScreen/informationScreen.dart';
import 'Modules/Customer App/views/SubscriberCustomer/Home/views/notificationScreen/offersScreen.dart';
import 'Modules/Customer App/views/SubscriberCustomer/Home/views/smallBottleSubscribed/smallBottleScreen.dart';
import 'Modules/Customer App/views/SubscriberCustomer/Profile/complaintRegistrationScreen.dart';
import 'Modules/Customer App/views/SubscriberCustomer/Profile/couponusagesub.dart';
import 'Modules/Customer App/views/SubscriberCustomer/Profile/invoice_subscriber.dart';
import 'Modules/Customer App/views/SubscriberCustomer/Profile/markVacationScreen.dart';
import 'Modules/Customer App/views/SubscriberCustomer/Profile/orderDetails_customerAppSub.dart';
import 'Modules/Customer App/views/SubscriberCustomer/Profile/previousVacationScreen.dart';
import 'Modules/Customer App/views/SubscriberCustomer/Profile/previousloc_customer.dart';
import 'Modules/Customer App/views/LoginCustomer/Views/Profile/profilescreen_customer.dart';
import 'Modules/Customer App/views/LoginCustomer/Views/Profile/referandearn_customer.dart';
import 'Modules/Customer App/views/GuestCustomer/Views/Home Screen/View/Coupon/CouponPage.dart';
import 'Modules/Customer App/views/SubscriberCustomer/Profile/profilescreen.dart';
import 'Modules/Customer App/views/SubscriberCustomer/Profile/referandearn_subscriber.dart';
import 'Modules/Customer App/views/SubscriberCustomer/Profile/serviceAgreementSub.dart';
import 'Modules/Customer App/views/SubscriberCustomer/Profile/youAreOnVactionScreen.dart';
import 'Modules/Customer Care (Web)/views/ExistingCustomer_Details.dart';
import 'Modules/Customer Care (Web)/views/loginScreen_CustomerCare.dart';
import 'Modules/Customer Care Manager(web)/views/newCustomers.dart';
import 'Modules/Finance Manager(Web)/Controllers/finance_manager_controllers.dart';
import 'Modules/Finance Manager(Web)/Controllers/loginScreenController.dart';
import 'Modules/Finance Manager(Web)/views/DashboardScreen/homeScreen.dart';
import 'Modules/General Manager(Web)/Controllers/dashboardScreenControllerForGM.dart';
import 'Modules/General Manager(Web)/Controllers/generalcontroller.dart';
import 'Modules/General Manager(Web)/Controllers/serviceAgreementControllerGM.dart';
import 'Modules/General Manager(Web)/Views/Accounts/Cashier.dart';
import 'Modules/General Manager(Web)/Views/Accounts/creditsettle_general.dart';
import 'Modules/General Manager(Web)/Views/Accounts/headCashiers.dart';
import 'Modules/General Manager(Web)/Views/Accounts/routegeneralweb.dart';
import 'Modules/General Manager(Web)/Views/CRM/newCustomerScreenCRM_GM.dart';
import 'Modules/General Manager(Web)/Views/DashboardScreen/dashboardScreenMain.dart';
import 'Modules/General Manager(Web)/Views/Home/Dashboard(for homeScreen)/HomeScreen/serviceAgreement/serviceAgreementForGM.dart';
import 'Modules/General Manager(Web)/Views/Home/Dashboard(for homeScreen)/Views/homeScreen.dart';
import 'Modules/General Manager(Web)/Views/Home/Dashboard(for homeScreen)/Views/productWiseSalesReport.dart';
import 'Modules/General Manager(Web)/Views/Home/Dashboard(for homeScreen)/Views/routeScreen.dart';
import 'Modules/General Manager(Web)/Views/Home/Dashboard(for homeScreen)/dashboradScreenForGM.dart';
import 'Modules/General Manager(Web)/Views/Home/ExistingCustomersGM.dart';
import 'Modules/General Manager(Web)/Views/Home/PendingTask.dart';
import 'Modules/General Manager(Web)/Views/Home/ReportScreen/salesReport_GM.dart';
import 'Modules/General Manager(Web)/Views/Home/othercallGM.dart';
import 'Modules/General Manager(Web)/Views/Sales/Customer/CustomerToggle.dart';
import 'Modules/General Manager(Web)/Views/Sales/Driver GM/Driver Toggle GM.dart';
import 'Modules/General Manager(Web)/Views/Sales/New Customer/NewCustomerScreen_GM.dart';
import 'Modules/General Manager(Web)/Views/Sales/Route/floorDetailsListGM.dart';
import 'Modules/General Manager(Web)/Views/Sales/Route/routeDetailScreenForGM.dart';
import 'Modules/Head Cashier/views/DashboardScreen/views/maintananceChargeDetailScreen.dart';
import 'Modules/Head Cashier/views/DashboardScreen/widgets/TableDataForMaintenanceChargeForHeadCashier.dart';
import 'Modules/Head Cashier/views/HeadCashier Routs/finance_routes.dart';
import 'Modules/General Manager(Web)/Views/Sales/Sales Exicutive GM/Sales Executive Toggle GM.dart';
import 'Modules/General Manager(Web)/Views/Sales/SalesMen GM/SalesMen Toggle GM.dart';
import 'Modules/SalesManager/controllers/Route_Controllers.dart';
import 'Modules/SalesManager/controllers/driver_controller_for_salesmanager.dart';
import 'Modules/SalesManager/views/homeScreen.dart/serviceAgreement_Screen.dart';
import 'Modules/Service Technician/controllers/serviceTech_Provider.dart';
import 'Modules/Service Technician/views/homeScreen/serviceTechnician_HomeScreen.dart';
import 'Modules/Service Technician/views/homeScreen/salesInProgressServiceDetails_Screen.dart';
import 'Modules/Service Technician/views/homeScreen/serviceTechnician_HomeScreen.dart';
import 'Modules/store manager (Web)/Controllers/dashboardScreenControllerForStoreManager.dart';
import 'Modules/store manager (Web)/Controllers/store_manager_web_controller.dart';
import 'Providers/MainProvider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (kIsWeb) {
    {
      Firebase.initializeApp(
          options: const FirebaseOptions(
              apiKey: "AIzaSyCCwfmwK2dbwiL7jh9fsMELEUCrd0ZI3HE",
              authDomain: "riviere-a1ff4.firebaseapp.com",
              projectId: "riviere-a1ff4",
              storageBucket: "riviere-a1ff4.firebasestorage.app",
              messagingSenderId: "286707382981",
              appId: "1:286707382981:web:7298337c5f310494ffceac",
              measurementId: "G-1QNGDN12YY"));
    }
  } else {
    Firebase.initializeApp();
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) => MainProvider(),
        ),
        ChangeNotifierProvider(
          create: (context) => Salesmanhomescreencontroller(),
        ),
        ChangeNotifierProvider(
          create: (context) => ServiceAgreementController(),
        ),
        ChangeNotifierProvider(
          create: (context) => SaleReportScreenController(),
        ),
        ChangeNotifierProvider(
          create: (context) => PaginationScreenController(),
        ),
        ChangeNotifierProvider(
          create: (context) => StoreManagerProvider(),
        ),
        ChangeNotifierProvider(
          create: (context) => CustomerStatusScreenController(),
        ),
        ChangeNotifierProvider(
          create: (context) => Customerdetailscreencontroller(),
        ),
        ChangeNotifierProvider(
          create: (context) => SalesExecutiveHomeScreenController(),
        ),
        ChangeNotifierProvider(
          create: (context) => SalesmanController_SalesManager(),
        ),
        ChangeNotifierProvider(
          create: (context) => SalesExecutiveScreenController(),
        ),
        ChangeNotifierProvider(
          create: (context) => RouteProvider(),
        ),
        ChangeNotifierProvider(
          create: (context) => ServiceTechProvider(),
        ),
        ChangeNotifierProvider(
          create: (context) => SalesManagerHomeScreenController(),
        ),
        ChangeNotifierProvider(
          create: (context) => DriverProviderForSalesManager(),
        ),
        ChangeNotifierProvider(
          create: (context) => NotificationScreenController(),
        ),
        ChangeNotifierProvider(
          create: (context) => FinanceManagerController(),
        ),
        ChangeNotifierProvider(
          create: (context) => DashboardScreenController(),
        ),
        ChangeNotifierProvider(
          create: (context) => CashierControllers(),
        ),
        ChangeNotifierProvider(
          create: (context) => LoginScreenController(),
        ),
        ChangeNotifierProvider(
          create: (context) => HeadCashierDashboardScreenController(),
        ),
        ChangeNotifierProvider(
          create: (context) => HeadCashierController(),
        ),
        ChangeNotifierProvider(
          create: (context) => StoreManagerWebController(),
        ),
        ChangeNotifierProvider(
          create: (context) => DashboardScreenControllerForStoreManager(),
        ),
        ChangeNotifierProvider(
          create: (context) => InventoryScreenController(),
        ),
        ChangeNotifierProvider(
          create: (context) => AdminController(),
        ),
        ChangeNotifierProvider(
          create: (context) => DashboardScreenControllerForAdmin(),
        ),
        ChangeNotifierProvider(
          create: (context) => AdminWebController(),
        ),
        ChangeNotifierProvider(
          create: (context) => AdminControllerTwo(),
        ),
        ChangeNotifierProvider(
          create: (context) => HomeScreenController(),
        ),
        ChangeNotifierProvider(
          create: (context) => BranchController(),
        ),
        ChangeNotifierProvider(
          create: (context) => InventoryControllers(),
        ),
        ChangeNotifierProvider(
          create: (context) => ServiceAgreementController(),
        ),
        ChangeNotifierProvider(
          create: (context) => DashboardScreenControllerForBM(),
        ),
        ChangeNotifierProvider(
          create: (context) => SideBarController(),
        ),
        ChangeNotifierProvider(
          create: (context) => SalesController(),
        ),
        ChangeNotifierProvider(
          create: (context) => CRMController(),
        ),
        ChangeNotifierProvider(
          create: (context) => CustomerController(),
        ),
        ChangeNotifierProvider(
          create: (context) => ServiceArgmntController(),
        ),
        ChangeNotifierProvider(
          create: (context) => SubscriberController(),
        ),
        ChangeNotifierProvider(
          create: (context) => ServiceArgmntController(),
        ),
        ChangeNotifierProvider(
          create: (context) => GeneralController(),
        ),
        ChangeNotifierProvider(
          create: (context) => DashboardScreenControllerForGM(),
        ),

        ChangeNotifierProvider(
          create: (context) => LogInController(),
        ),
        ChangeNotifierProvider(
          create: (context) => SalesControllerGM(),
        ),
        ChangeNotifierProvider(
          create: (context) => SideBarControllerForGM(),
        ),ChangeNotifierProvider(
          create: (context) => ServiceAgreementControllerGM(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        builder: (context, child) {
          return MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: const TextScaler.linear(1.0)),
            child: child!,
          );
        },
        // title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),

        // home: InvoiceCustomer(),
        // home: HomeScreenForAdmin(),
        // home: SalesByCardDetailScreenBranch(),
        // home: NavBarScreen(),
        // home:  BottomNavigation(),
        // home: BottomNavigation(),
        // home: ServiceTechnicianHomeScreen(),
        // home: SplashScreen(),
        // home: BuildingSettings(),
        // home: SalesByCardForCashier(),
        // home: NewCustomer(),

        // home: InventoryscreenTabbar(),
        // home: SubscriptionScreen(),
        // home: HotCoolDispenserScreen(),
        // home: ServiceStatusCustomerDetails(),
        // home: ServiceTechnicianHomeScreen(),
        // home: HomeScreen(),
        // home: HeadCashierRoutes(),
        home: DashboardScreenForGM(),
  


      ),
    );
  }
}
