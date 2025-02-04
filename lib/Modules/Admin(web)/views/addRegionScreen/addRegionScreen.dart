import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class AddRegionScreen extends StatelessWidget {
  AddRegionScreen({super.key});
  List customerType = ['Dubai', 'Abu Dhabi', 'Sharjah', 'Ajman', 'Al Ain'];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Padding(
        padding: const EdgeInsets.only(left: 10.0),
        child: Container(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.symmetric(vertical: 20, horizontal: 8),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      spreadRadius: 1,
                      blurRadius: 2,
                      offset: const Offset(0, 4), // changes position of shadow
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text_Widget(
                      text: "Add Customer Type",
                      fontSize: 22,
                      fontweight: wt500,
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                width: 300,
                child: ListView.separated(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: customerType.length,
                  itemBuilder: (context, index) => CustomerContainer(
                    title: customerType[index],
                  ),
                  separatorBuilder: (context, index) => SizedBox(
                    height: 16,
                  ),
                ),
              ),
              Consumer<AdminController>(
                builder: (context,value,child) {
                  return Row(
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        width: 300,
                        child: TextField(
                          controller: value.addRegionController,
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: greyF4F5,
                            border: OutlineInputBorder(borderSide: BorderSide.none),
                            hintText: 'Enter New Region',
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 50,
                        child: FloatingActionButton(
                          backgroundColor: whiteFFFF,
                          onPressed: () {
                            value.addRegionForAdmin();
                          },
                          shape: CircleBorder(side: BorderSide(color: blue3F9D)),
                          child: Icon(
                            color: blue3F9D,
                            Icons.add,
                            size: 30,
                          ),
                        ),
                      )
                    ],
                  );
                }
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CustomerContainer extends StatelessWidget {
  const CustomerContainer({super.key, required this.title});
  final String title;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 250,
      decoration: BoxDecoration(
        color: blueF3FF,
        borderRadius: BorderRadius.circular(4),
      ),
      padding: EdgeInsets.symmetric(vertical: 12, horizontal: 30),
      child: Center(
          child: Text_Widget(
        text: title,
        fontSize: 16,
        fontweight: wt500,
      )),
    );
  }
}
