

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';

import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../Salesman/controllers/salesManProvider.dart';
import '../../../../../Salesman/views/serviceRequestScreen/serviceRequestListScreen.dart';
import '../../../../../Salesman/views/serviceRequestScreen/serviceRequestTabbar.dart';

class TaskScreenForSe extends StatelessWidget {
  const TaskScreenForSe({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
        backgroundColor: whiteF7F7,
        appBar: const Appbar_Widget(
          title: "Assigned Task",
          height: 66,
        ),
        body:CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child:Column(
            children: [
              Consumer<SalesExecutiveProvider>(
                builder: (context8, controller, _) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: ReusableTabBar(
                      categories: const ["Pending", "Completed"],
                      selectedCategory: controller.selectedTaskCategory,
                      onCategorySelected: (value) {
                        controller.setTaskCategory(value);

                      },
                    ),
                  );
                },
              ),
              sizedBoxHT10,
            ],
          ),
        ),

        SliverToBoxAdapter(
          child:Consumer<SalesExecutiveProvider>(
              builder: (context3,sPro,child,) {
                return sPro.ticketPendingTasksForSe.isNotEmpty?
                ListView.builder(
                    shrinkWrap: true,
                    padding: const EdgeInsets.only(left: 10,right: 10,bottom: 15),
                    itemCount:sPro.ticketPendingTasksForSe.length,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (BuildContext context52,int index) {
                      var myTicketModelSm =sPro.ticketPendingTasksForSe[index];
                      return TicketCard(
                        ticket: myTicketModelSm,
                        width: MediaQuery.of(context).size.width,
                      );
                    }
                ):const SizedBox.shrink();
              }
          ),
        )
      ],

    ));
  }
}
