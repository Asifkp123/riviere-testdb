import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../../Widgets/buttonWidgets/iconTextButton_Widget.dart';
import 'addEnqCorporate_Screen.dart';
import 'addEnquiryResidence_Screen.dart';
import 'addEnquiryShop_Screen.dart';
import 'addEnquiryWatchman_Screen.dart';

class EnquiryButtonTab_Screen extends StatelessWidget {
  EnquiryButtonTab_Screen({super.key});

 List<String>buttonName= [
 " Residence Customer",
 " Watchman",
 " Corporate Customer",
 " Shop",];

  final List<String> demoImage = [
  'assets/icons/person.png',
  'assets/icons/watchman.png',
  'assets/icons/corporate.png',
  'assets/icons/shop.png',
  ];

  @override
  Widget build(BuildContext context) {

   // final mainProvider = Provider.of<MainProvider>(context);

    var height =MediaQuery.of(context).size.height;
   // var width = MediaQuery.of(context).size.width;

    // late TabController _tabController;

    return Scaffold(
      appBar: AppBar(
        backgroundColor:whiteFFFF,
        toolbarHeight:height/12.7 ,
        leading: IconButton(
          onPressed: () {},
          icon: const Icon(Icons.arrow_back_ios, size: 15),
        ),
        title: Center(
            child: Text_Widget(text: "Add Enquiry",
              fontSize:font16,
              fontweight: wt500,)
        ),
      ),
      body:
      SingleChildScrollView(
        child: Column(
          children: [

            const SizedBox(height:16,),
            Row(
              children: [
                const SizedBox(width: 31,),
                Text_Widget(
                    text:'Select Customer Category',
                    fontSize: font12,
                color: grey9B9B,),
              ],
            ),

            Container(
                padding: const EdgeInsets.only(bottom: 15,left: 15,right: 15,top: 5),
        
                child: Consumer<MainProvider>(
                  builder: (context,value,child) {
                    return GridView.builder(
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          childAspectRatio: 1,
                            mainAxisExtent: 40,
                            crossAxisSpacing: 10,
                            crossAxisCount: 2,
                        mainAxisSpacing: 10),
        
        
                        physics:
                        const NeverScrollableScrollPhysics(),
                        padding: EdgeInsets.zero,
                        itemCount: 4,
                        shrinkWrap: true,
                        itemBuilder: (BuildContext context,
                            int index) {
                          bool isSelected = value.currentIndex == index;
                          return IconTextButton_Widget(isSelected: isSelected,
                              image:demoImage[index] ,
                              label:buttonName[index] ,
                              onPressed:(){
        
                               value.updateIndex(index);
                              } );
                        },
                        );
                  }
                )),
        
            Consumer<MainProvider>(
              builder: (context,value,child) {
                return value.currentIndex==0?
                  AddEnquiryResidence_Screen():value.currentIndex==1?
                const AddEnquiryWatchman_Screen():value.currentIndex==2?
                const AddEnquiryCorporate_Screen():
                const AddEnquiryShop_Screen();
        
              }
            ),
            // Custom TabBar not in AppBar
        
          ],
        ),
      ),


    );
  }
}

