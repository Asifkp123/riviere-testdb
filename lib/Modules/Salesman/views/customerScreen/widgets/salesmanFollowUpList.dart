import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Widgets/calendarWidgets/rightCalendarTextfield_Widget.dart';
import '../../../../../Widgets/searchBar_Widget.dart';
import '../../../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../../../Sales Executive/views/homeScreen/widgets/enquiryCustomerDetailScreen.dart';
import '../../../widgets/CustomerDetailCardForEnquiries.dart';
import 'FollowUpListCustomer.dart';

class SalesmanFollowupList extends StatelessWidget {
  final String userId, userName, userPhone, region, regionId, route, fromWhere;

  const SalesmanFollowupList({
    super.key,
    required this.userId,
    required this.userName,
    required this.userPhone,
    required this.region,
    required this.regionId,
    required this.route,
    required this.fromWhere,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    final bool isWeb = width > 700; // breakpoint for 2-column layout

    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      children: [
        // ====== Status Row ======
        Wrap(
          spacing: 10,
          runSpacing: 6,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: const [
            _StatusItem(icon: Icons.corporate_fare_outlined, label: 'Building'),
            _StatusItem(iconPath: 'assets/icons/stackIcon.png', label: 'Floor'),
            _StatusItem(icon: Icons.circle, iconColor: greenCF08, label: 'New'),
            _StatusItem(icon: Icons.remove_circle, iconColor: red30000, label: 'DND'),
          ],
        ),
        sizedBoxHT10,

        // ====== Search Bar ======
        Consumer<SalesExecutiveProvider>(
          builder: (context, salesExPro, _) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: SearchBar_Widget(
              label: 'Search',
              controller: salesExPro.homeSearchController,
              onChanged: (text) {
                salesExPro.searchEnquiriesList(text, 'Follow-Up');
              },
              suffixIcon: salesExPro.isSearching
                  ? IconButton(
                icon: const Icon(Icons.close, color: blue3F9D),
                onPressed: salesExPro.clearTextField,
              )
                  : null,
            ),
          ),
        ),

        // ====== Date Filters ======
        Row(
          children: [
            Expanded(
              child: _DatePickerField(
                label: "From Date",
                controllerSelector: (p) => p.customerFromDateCt.text,
                onTap: (p, selectedDate) {
                  p.setSmHomeFromDate(selectedDate);
                  final start = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                  final end = DateTime(selectedDate.year, selectedDate.month, selectedDate.day, 23, 59, 59, 999).toUtc();
                  p.fetchEnquiries(userId, 'FOLLOW_UP', regionId, route, start, end);
                },
                lastDate: DateTime.now(),
              ),
            ),
            sizedBoxWT15,
            Expanded(
              child: _DatePickerField(
                label: "To Date",
                controllerSelector: (p) => p.customerToDateCt.text,
                onTap: (p, selectedDate) {
                  if (p.smHomeFromDateTime != null) {
                    final end = DateTime(selectedDate.year, selectedDate.month, selectedDate.day, 23, 59, 59, 999);
                    p.setSmHomeToDate(selectedDate);
                    p.fetchEnquiries(userId, "FOLLOW_UP", regionId, route, p.smHomeFromDateTime, end);
                  } else {
                    showSnackbar(context, "Please select From Date");
                  }
                },
                lastDate: DateTime(2100),
              ),
            ),
          ],
        ),
        sizedBoxHT10,

        // ====== Follow-Up List ======
        Consumer2<SalesExecutiveProvider, MainProvider>(
          builder: (context, salesExPro, mainPro, _) {
            if (salesExPro.isHomeListLoading) {
              return Center(child: Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 4.5));
            }

            if (salesExPro.filterEnquiriesList.isEmpty && salesExPro.followedUpEnquiriesList.isEmpty) {
              return _EmptyPlaceholder(height: height);
            }

            // ✅ Responsive layout: Grid for Web, List for Mobile
            final list = salesExPro.filterEnquiriesList;

            if (isWeb) {
              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: list.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                  childAspectRatio: 2.4,
                ),
                itemBuilder: (context, index) {
                  final item = list[index];
                  return _FollowUpItem(
                    item: item,
                    userId: userId,
                    userName: userName,
                    userPhone: userPhone,
                    region: region,
                    regionId: regionId,
                    mainPro: mainPro,
                    salesExPro: salesExPro,
                    fromWhere: fromWhere,
                  );
                },
              );
            } else {
              return ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: list.length,
                separatorBuilder: (_, __) => const SizedBox(height: 14),
                itemBuilder: (context, index) {
                  final item = list[index];
                  return _FollowUpItem(
                    item: item,
                    userId: userId,
                    userName: userName,
                    userPhone: userPhone,
                    region: region,
                    regionId: regionId,
                    mainPro: mainPro,
                    salesExPro: salesExPro,
                    fromWhere: fromWhere,
                  );
                },
              );
            }
          },
        ),
        sizedBoxHT10,

        // ====== Followed-up Section ======
        Consumer<SalesExecutiveProvider>(
          builder: (context, provider, _) {
            if (provider.followedUpEnquiriesList.isEmpty) return const SizedBox.shrink();
            return const Align(
              alignment: Alignment(-0.88, 0),
              child: Text_Widget(
                text: 'Followed up',
                fontSize: 19,
                fontweight: FontWeight.w600,
                color: black4D,
              ),
            );
          },
        ),
        sizedBoxHT10,

        Consumer2<SalesExecutiveProvider, MainProvider>(
          builder: (context, provider, mainPro, _) {
            if (provider.followedUpEnquiriesList.isEmpty) return const SizedBox.shrink();
            return ListView.builder(
              itemCount: provider.followedUpEnquiriesList.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                final item = provider.followedUpEnquiriesList[index];
                return InkWell(
                  onTap: () async {
                    provider.clearPickUpControllers();
                    mainPro.toggleDismiss();
                    final details = await provider.getCustomerDetailsFromEnquiries(item.enquiryId);
                    if (details != null) {
                      // if (item.customerCategory == "Watchman") {
                        provider.fetchFocRequestStatus(details.customerId);
                      // }
                      callNext(
                        EnquiryCustomerDetailsScreen(
                          customerData: details,
                          userId: userId,
                          userName: userName,
                          userPhone: userPhone,
                          region: region,
                          regionId: regionId,
                          fromWhere: fromWhere == 'BRANCH_MANAGER'?fromWhere:"EDIT",
                          fromTasks: '',
                          taskId: '', callType: '',
                        ),
                        context,
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Customer details not found')),
                      );
                    }
                  },
                  child: FollowUpHomeContainerCustomer_Widget(customerData: item, fromWhere: 'BRANCH_MANAGER',),
                );
              },
            );
          },
        ),
      ],
    );
  }
}

//
// ===== Helper Widgets =====
//

class _StatusItem extends StatelessWidget {
  final IconData? icon;
  final String? iconPath;
  final String label;
  final Color? iconColor;

  const _StatusItem({
    this.icon,
    this.iconPath,
    required this.label,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        iconPath != null
            ? Image.asset(iconPath!, width: 12, color: black0000)
            : Icon(icon, size: 12, color: iconColor ?? black0000),
        sizedBoxWT3,
        Text_Widget(text: label, fontSize: font12, color: grey8181),
      ],
    );
  }
}

class _DatePickerField extends StatelessWidget {
  final String label;
  final String Function(SalesExecutiveProvider) controllerSelector;
  final Function(SalesExecutiveProvider, DateTime) onTap;
  final DateTime lastDate;

  const _DatePickerField({
    required this.label,
    required this.controllerSelector,
    required this.onTap,
    required this.lastDate,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    return Consumer<SalesExecutiveProvider>(
      builder: (context, provider, _) => InkWell(
        onTap: () {
          selectDateDialogue(
            context: context,
            lastDate: lastDate,
            firstDate: DateTime(2015),
            initialDate: DateTime.now(),
            iconColor: blue3F9D,
            onDateSelected: (date) => onTap(provider, date),
          );
        },
        child: Container(
          height: height / 17.5,
          padding: const EdgeInsets.symmetric(horizontal: 15),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: whiteFFFF,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text_Widget(
                text: controllerSelector(provider).isNotEmpty
                    ? controllerSelector(provider)
                    : label,
                fontSize: font13,
              ),
              const Icon(Icons.calendar_month_outlined, color: violet3F9D),
            ],
          ),
        ),
      ),
    );
  }
}

class _FollowUpItem extends StatelessWidget {
  final dynamic item;
  final String userId, userName, userPhone, region, regionId, fromWhere;
  final MainProvider mainPro;
  final SalesExecutiveProvider salesExPro;

  const _FollowUpItem({
    required this.item,
    required this.userId,
    required this.userName,
    required this.userPhone,
    required this.region,
    required this.regionId,
    required this.mainPro,
    required this.salesExPro,
    required this.fromWhere,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        salesExPro.clearPickUpControllers();
        mainPro.toggleDismiss();
        final details = await salesExPro.getCustomerDetailsFromEnquiries(item.enquiryId);
        if (details != null) {
          // if (item.customerCategory == "Watchman") {
            salesExPro.fetchFocRequestStatus(details.customerId);
          // }
          callNext(
            EnquiryCustomerDetailsScreen(
              customerData: details,
              userId: userId,
              userName: userName,
              userPhone: userPhone,
              region: region,
              regionId: regionId,
              fromWhere:  fromWhere == 'BRANCH_MANAGER'?fromWhere:'UPDATE',
              fromTasks: '',
              taskId: '', callType: '',
            ),
            context,
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Customer details not found')),
          );
        }
      },
      child: FollowUpHomeContainerCustomer_Widget(customerData: item, fromWhere: fromWhere,),
    );
  }
}

class _EmptyPlaceholder extends StatelessWidget {
  final double height;
  const _EmptyPlaceholder({required this.height});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height / 2,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset("assets/saleExecutive/emptyEnquiryList.png", scale: 1.1),
           Text_Widget(
            text: "No FollowUp yet!",
            fontSize: 14,
            fontweight: wt500,
            color: Colors.black,
          ),
        ],
      ),
    );
  }
}
