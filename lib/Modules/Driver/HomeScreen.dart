import 'package:flutter/material.dart';

import '../../Constants/SizedBox.dart';
import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../../Widgets/petBottlesWidget.dart';
import '../../Widgets/textWidget/texts_Widget.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  // Add your progress value here (0.0 to 1.0)
  double _getProgressValue() {
    // Example: return 0.6 for 60% progress
    return 0.6; // You can make this dynamic based on your data
  }

  @override
  Widget build(BuildContext context) {

    var height =MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: AppBar(
        toolbarHeight:height/22,
        backgroundColor: whiteFFFF,
        leading: CircleAvatar(
          radius: 1,
          backgroundColor: whiteFFFF,
          child: CircleAvatar(
            radius: 15,
            backgroundImage: AssetImage("assets/person.png"),
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
             Text_Widget(text: 'Muhammed Naushad Para...', fontSize: font12,fontweight: wt600,color: blue3F9D,),
             Text_Widget(text: '+971 2-8765432', fontSize: font12,fontweight: wt600,color: grey5454,),
          ],
        ),

        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 15),
            child: Image.asset("assets/riviere.png",scale: 5,),
          )
        ],

      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              children: [
                sizedBoxHT20,
                Container(
                  width: width / 1.1,
                  padding: EdgeInsets.symmetric(vertical: 16,horizontal:10 ),
                  margin: EdgeInsets.symmetric(horizontal: 16,),
                  decoration: BoxDecoration(
                      color: blue4E9E,
                      borderRadius: BorderRadius.circular(17),
                      image: DecorationImage(image: AssetImage('assets/bottleStatusBG_Img.png'),
                        fit: BoxFit.cover,

                      )
                  ),
                  child: Column(
                    children: [
                      Text_Widget(text: '5 Gallon Bottles - 50',
                        color: whiteFFFF,
                        fontSize: font14,
                        fontweight: wt600,),
                      sizedBoxHT10,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          SizedBox(
                            child:
                            Row(
                              children: [
                                SizedBox(
                                    height: height/14.2,
                                    child: Image(image: AssetImage('assets/bottleFilled_Img.png'))),
                                sizedBoxWT10,
                                SizedBox(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(text: '30',
                                        fontSize: font14,
                                        fontweight: wt600,
                                        color: whiteFFFF,),
                                      Text_Widget(text: 'Filled',
                                        fontSize: font12,
                                        color: whiteFFFF,),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            child: Row(
                              children: [
                                SizedBox(
                                    height: height/14.2,
                                    child: Image(image: AssetImage('assets/bottleEmpty_Img.png'))),
                                sizedBoxWT10,
                                SizedBox(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(text: '20',
                                        fontSize: font14,
                                        fontweight: wt600,
                                        color: whiteFFFF,),
                                      Text_Widget(text: 'Empty',
                                        fontSize: font12,
                                        color: whiteFFFF,),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            child:Row(
                              children: [
                                SizedBox(
                                    height: height/14.2,
                                    child: Image(image: AssetImage('assets/bottleDamage_Img.png'))),
                                sizedBoxWT10,
                                SizedBox(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(text: '0',
                                        fontSize: font14,
                                        fontweight: wt600,
                                        color: whiteFFFF,),
                                      Text_Widget(text: 'Damaged',
                                        fontSize: font12,
                                        color: whiteFFFF,),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      )
                    ],

                  ),

                ),
                Container(
                  height: height / 2.2,
                  width: width / 1.1,
                  margin: EdgeInsets.only(top: 16, left: 16, right: 16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: whiteFFFF,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: GridView.count(
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 8,
                      crossAxisCount: 10,
                      children: List.generate(100, (index) {
                        Color backgroundColor;
                        if (index < 60) {
                          backgroundColor = blue8ED0;
                        } else if (index < 73) {
                          backgroundColor = redF0000; // Replace with your desired pink color
                        } else {
                          backgroundColor = greyE9E9; // Replace with your desired grey color
                        }

                        return Container(
                          decoration: BoxDecoration(

                            shape: BoxShape.circle,
                            boxShadow: [

                              BoxShadow(blurRadius: 15, color: Colors.black, spreadRadius: -9),
                              BoxShadow(blurRadius: 5, color: Colors.white, spreadRadius: 7),
                              BoxShadow(blurRadius: 10, color: Colors.black, spreadRadius: -10),
                            ],
                          ),
                          child: CircleAvatar(
                            radius: 30,
                            backgroundColor: backgroundColor,
                            child: Text(
                              (index + 1).toString(),
                              style: TextStyle(
                                color: backgroundColor == greyE9E9 ? Colors.black : whiteFFFF,
                                fontSize: font10,
                                fontWeight: wt400,
                              ),
                            ),

                          ),
                        );
                      }),
                    ),
                  ),
                ),
                // petBottles text
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 15,top: 5,bottom: 15),
                      child: Text_Widget(text: 'Pet Bottles', fontSize: font16,fontweight: wt600,color: black1111,),
                    ),
                  ],
                ),
                PetBottlesWidget(),
                // Accessories
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 15,bottom: 15),
                      child: Text_Widget(text: 'Accessories', fontSize: font16,fontweight: wt600,color: black1111,),
                    ),
                  ],
                ),
                ListView.builder(
                    itemCount: 4,
                    shrinkWrap: true,
                    itemBuilder: (BuildContext context, int index) {
                      return Container(
                          padding: const EdgeInsets.only(top: 10,left: 10,right: 10,),
                          margin: EdgeInsets.symmetric(horizontal: 16, vertical: 5),
                          width: width / 1.1,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            color: whiteFFFF,
                          ),

                          child:
                          Row(

                            children: [

                              Container(
                                height:height/19,
                                width: width/8,
                                margin: EdgeInsets.only(right: 10),
                                padding: EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  boxShadow: const [BoxShadow(
                                    color:grey0D0D,
                                    blurRadius:1,
                                    spreadRadius: 1,
                                  ),] ,
                                  color:whiteFFFF,
                                ),
                                child: Image(image: AssetImage(
                                    'assets/dispenser_Img.png'),fit: BoxFit.cover,),

                              ),

                              Text_Widget(text: 'Dispenser',
                                fontSize: font14,),
                              Spacer(),
                              Text_Widget(text: '2',
                                fontSize: font16,
                                fontweight: wt600,)
                            ],
                          )

                      );
                    }
                ),
                sizedBoxHT25,
              ],
            ),

          ),
          Positioned(
            top: height/1.5,
            left: width/1.8,
            child: Stack(
              children:[
                Container(
                  height: height/18,
                  width: width/2.85,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.blue,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 10),
                    child: Row(
                      children: [
                        Icon(Icons.phone,color: whiteFFFF,size: 15,),
                        sizedBoxWT5,
                        Text_Widget(text: 'Phone Orders', fontSize: font14,fontweight: wt600,color: whiteFFFF,),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  height: 20,
                  left: 118,
                  top: 0.012,
                  child: CircleAvatar(
                    radius: 12,
                    backgroundColor: red3B30,
                    child: Text("3",
                      style: TextStyle(
                        color: whiteFFFF,
                        fontSize: font12,
                        fontWeight: wt400,
                      ),
                    ),

                  ),
                ),
              ],
            ),
          ),
          // Progress bar positioned above bottom navigation
          Positioned(
            bottom: 60, // Position above the bottom navigation bar
            left: 0,
            right: 0,
            child: Container(
              height: 6,
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.3),
              ),
              child: FractionallySizedBox(
                alignment: Alignment.centerLeft,
                widthFactor: _getProgressValue(),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.red,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: whiteFFFF,
        selectedLabelStyle:TextStyle(color: black1111,fontSize: font10,fontWeight: wt400),
        unselectedLabelStyle: TextStyle(color:black1111,fontSize: font10,fontWeight: wt400),
        unselectedItemColor: black1111,
        selectedItemColor:black1111 ,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,

        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: SizedBox(
                width:20 ,
                height: 20,
                child: ImageIcon(AssetImage('assets/icons/vehicleStatus_icon.png'),size: 20.5,)),
            label: 'Current Status',

          ),
          BottomNavigationBarItem(
            icon: SizedBox(
                width:20 ,
                height: 20,
                child: ImageIcon(AssetImage('assets/icons/stockTransfer_Icon.png'),size: 20.5)),
            label: 'Stock Transfer',
          ),
          BottomNavigationBarItem(
            icon: SizedBox(
                width:20 ,
                height: 20,
                child: ImageIcon(AssetImage('assets/icons/salesAssigned.png'),size: 20)),
            label: 'Salesman Assigned',
          ),
          BottomNavigationBarItem(
            icon: SizedBox(
                width:20 ,
                height: 20,
                child: ImageIcon(AssetImage('assets/icons/inventory_Icon.png'),size: 21)),
            label: 'Inventory',
          ),
        ],
      ),
    );
  }
}
