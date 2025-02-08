import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';

class ComplaintCategoryScreen extends StatelessWidget {
  final TextEditingController categoryController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final categoryProvider = Provider.of<AdminController>(context);

    return Container(
      padding: EdgeInsets.all(16),
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Complaints Category',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
          ),
          SizedBox(height: 15),
          GridView.builder(
            shrinkWrap: true,
            itemCount: categoryProvider.complaintTitles.length +
                1, // Extra for input field
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              mainAxisExtent: 50,
            ),
            itemBuilder: (context, index) {
              if (index < categoryProvider.complaintTitles.length) {
                return Container(
                  decoration: BoxDecoration(
                    color: blueF3FF,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(
                    child: Row(
                      children: [
                        Text(
                          categoryProvider.complaintTitles[index],
                          style:
                              TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                        ),
                        
                      ],
                    ),
                  ),
                );
              } else {
                return Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: categoryController,
                        decoration: InputDecoration(
                          hintText: 'Enter New Category',
                          border: OutlineInputBorder(
                            borderSide: BorderSide.none,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          filled: true,
                          fillColor: greyF4F5,
                          contentPadding: EdgeInsets.symmetric(horizontal: 10),
                        ),
                      ),
                    ),
                    SizedBox(width: 8),
                    GestureDetector(
                      onTap: () {
                        categoryProvider.addCategory(categoryController.text);
                        categoryController.clear();
                      },
                      child: Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: black0000, width: 2),
                        ),
                        child: Icon(Icons.add, color: black0000, size: 20),
                      ),
                    )
                  ],
                );
              }
            },
          )
        ],
      ),
    );
  }
}
