import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Cashier(Web)/Controllers/casher_controller.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/HeadCashierMainProvider.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/headCashierDashboardScreenController.dart';
import 'package:riviere/Modules/Head%20Cashier/views/DashboardScreen/widgets/statCard.dart';
import 'package:riviere/Modules/Head%20Cashier/views/DashboardScreen/widgets/totalAmountCard.dart';

class StatsGridForHeadCashier extends StatelessWidget {
  String  adminRegionId;
   StatsGridForHeadCashier({super.key,required this.adminRegionId});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<HeadCashierDashboardScreenProvider>(context);
    final mainprovider = Provider.of<HeadCashierMainProvider>(context);
    return GridView(
      shrinkWrap: true,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          mainAxisExtent: 120),
      children: [
        Consumer2<HeadCashierMainProvider,CashierProvider>(
            builder: (context58,mainPro,cashierPro,child) {
            return InkWell(
              onTap: () async {
                cashierPro.totalSalesAmount = mainPro.totalSalesAmount;
                await cashierPro.fetchTotalProductsFromTotalSalesForHC(adminRegionId,context);
                provider.showTotalSalesAmountScreen();
              },
              child: TotalAmountCardForHeadCashier(
                  title: "Total Sales Amount",
                  amount: amountFormat(mainPro.totalSalesAmount),
                  amountColor: blue3F9D),
            );
          }
        ),
        Consumer2<HeadCashierMainProvider,CashierProvider>(
            builder: (context58,mainPro,cashierPro,child) {
            return InkWell(
              onTap: () async{
                cashierPro.totalSalesByCashAmount = mainPro.totalSalesByCashAmount;
                cashierPro.totalSalesByCardAmount = mainPro.totalSalesByCardAmount;
                await cashierPro.fetchCustomersByCashReceivedForHC(adminRegionId,context);
                provider.showTotalReceivedScreen();
              },
              child: TotalAmountCardForHeadCashier(
                  title: "Total Received Amount",
                  amount: amountFormat(mainPro.totalSalesByCashAmount + mainPro.totalSalesByCardAmount),
                  amountColor: Colors.green),
            );
          }
        ),
        InkWell(
          onTap: () {
            final dateProvider = Provider.of<HeadCashierDashboardScreenProvider>(context, listen: false);
            DateTime firstDate = DateTime(dateProvider.selectedDate.year, dateProvider.selectedDate.month, dateProvider.selectedDate.day);
            DateTime endDate = DateTime(dateProvider.selectedDate.year, dateProvider.selectedDate.month, dateProvider.selectedDate.day, 23, 59, 59, 999);
            ;

            mainprovider.fetchCustomersByPaymentTypeForHeadCashier('CASH',adminRegionId,firstDate,endDate);
            // mainprovider.fetchSeOrRouteSalesReportForHeadCashier(firstDate,endDate);
            provider.showSalesByCashScreen();

          },
          child: StatCardForHeadCashier(
            color: Color(0xFFFFF7F1),
            title: 'Sales By Cash',
            count: mainprovider.totalSalesByCashAmountCount.toString(),
            amount: mainprovider.totalSalesByCashAmount.toString(),
            icon: "assets/finantialManager/salesbycash.png",
            themeColor: orange770A,
          ),
        ),
        InkWell(
          onTap: () {
            final dateProvider = Provider.of<HeadCashierDashboardScreenProvider>(context, listen: false);
            DateTime firstDate = DateTime(dateProvider.selectedDate.year, dateProvider.selectedDate.month, dateProvider.selectedDate.day);
            DateTime endDate = DateTime(dateProvider.selectedDate.year, dateProvider.selectedDate.month, dateProvider.selectedDate.day, 23, 59, 59, 999);
            ;
            mainprovider.fetchCustomersByPaymentTypeForHeadCashier('CARD',adminRegionId,firstDate,endDate);
            // mainprovider.fetchSeOrRouteSalesReportForHeadCashier(firstDate,endDate);
            provider.showSalesByCardScreen();

          },
          child: StatCardForHeadCashier(
            color: Color(0xFFE6FAFF),
            title: 'Sales By Card',
            count: mainprovider.totalCountByCard.toString(),
            amount: mainprovider.totalSalesByCardAmount.toString(),
            icon: "assets/finantialManager/salesbycard.png",
            themeColor: green7100,
          ),
        ),


        InkWell(
          onTap: () {
            final dateProvider = Provider.of<HeadCashierDashboardScreenProvider>(context, listen: false);
            DateTime firstDate = DateTime(dateProvider.selectedDate.year, dateProvider.selectedDate.month, dateProvider.selectedDate.day);
            DateTime endDate = DateTime(dateProvider.selectedDate.year, dateProvider.selectedDate.month, dateProvider.selectedDate.day, 23, 59, 59, 999);
            ;
            mainprovider.fetchCustomersByPaymentTypeForHeadCashier('CREDIT',adminRegionId,firstDate,endDate);
            // mainprovider.fetchSeOrRouteSalesReportForHeadCashier(firstDate,endDate);
            provider.showCorporateCustomersScreen();
          },
          child: StatCardForHeadCashier(
              color: Color(0xFFF0FCFF),
              icon: "assets/finantialManager/corporatecustomer.png",
              themeColor: blue8ED0,
              title: 'Corporate Customers',
              subTitle2: 'Bottle Quantity',
              count: mainprovider.totalSalesByCorporateCustomersCount.toString(),
              notShowAED: true,
              amount: mainprovider.totalSalesByCorporateCustomers.toString()),
        ),

        InkWell(
          onTap: () {
            final dateProvider = Provider.of<HeadCashierDashboardScreenProvider>(context, listen: false);
            DateTime firstDate = DateTime(dateProvider.selectedDate.year, dateProvider.selectedDate.month, dateProvider.selectedDate.day);
            DateTime endDate = DateTime(dateProvider.selectedDate.year, dateProvider.selectedDate.month, dateProvider.selectedDate.day, 23, 59, 59, 999);
            ;
            mainprovider.fetchCustomersByPaymentTypeForHeadCashier('LOST',adminRegionId,firstDate,endDate);
            // mainprovider.fetchSeOrRouteSalesReportForHeadCashier(firstDate,endDate);
            provider.showPenaltyScreen();
          },
          child: StatCardForHeadCashier(
              icon: "assets/finantialManager/penalty.png",
              themeColor: red70000,
              title: 'Bottle Lost',
              count: mainprovider.totalPenaltyCount.toString(),
              amount: mainprovider.totalPenalty.toString(),
              color: Color(0xFFFFF0F0)),
        ),
      ],
    );
  }
}
