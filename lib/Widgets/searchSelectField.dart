import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Cashier(Web)/Views/cashier_homescreen.dart';

class SearchSelectWidget extends StatefulWidget {
  @override
  _SearchSelectWidgetState createState() => _SearchSelectWidgetState();
}

class _SearchSelectWidgetState extends State<SearchSelectWidget> {
  final List<String> routes = [
    'Route 105 A',
    'Route 105 B',
    'Route 105 C',
    'Route 205 A',
    'Route 305 A',
  ];

  List<String> filteredRoutes = [];
  final TextEditingController _controller = TextEditingController();
  bool showSuggestions = false;

  void _onTextChanged(String query) {
    if (query.isEmpty) {
      setState(() {
        showSuggestions = false;
        filteredRoutes = [];
      });
      return;
    }

    setState(() {
      filteredRoutes = routes
          .where((route) => route.toLowerCase().contains(query.toLowerCase()))
          .toList();
      showSuggestions = filteredRoutes.isNotEmpty;
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      margin: EdgeInsets.symmetric(horizontal: 50),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(boxShadow: [
        BoxShadow(
          color: Colors.grey.shade400,
          offset: Offset(0, 1),
          blurRadius: 2,
          spreadRadius: 1,
        ),
      ], color: whiteFFFF, borderRadius: BorderRadius.circular(12)),
      duration: const Duration(milliseconds: 300),
      height: showSuggestions ? 220 : 73,
      width: 800,
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _controller,
                  onChanged: _onTextChanged,
                  decoration: InputDecoration(
                    hintText: 'Enter Route',
                    border: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: () {
                  callNext(CashierHomeScreen(), context);
                },
                child: Container(
                    height: 40,
                    width: 116,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      color: blue2C3F,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Search",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                            color: whiteFFFF,
                          ),
                        ),
                        SizedBox(
                          width: 5,
                        ),
                        Icon(
                          Icons.search_rounded,
                          color: whiteFFFF,
                          size: 15,
                        )
                      ],
                    )),
              ),
            ],
          ),
          if (showSuggestions)
            Expanded(
              child: Column(
                children: [
                  Divider(
                    thickness: 1,
                    color: grey,
                  ),
                  Expanded(
                    child: ListView.builder(
                      itemCount: filteredRoutes.length,
                      itemBuilder: (context, index) {
                        return ListTile(
                          title: Text(filteredRoutes[index]),
                          onTap: () {
                            setState(() {
                              _controller.text = filteredRoutes[index];
                              showSuggestions = false;
                            });
                            print('Selected: ${filteredRoutes[index]}');
                          },
                          trailing:  InkWell(
                              onTap: () {
                                callNext(CashierHomeScreen(), context);
                              },
                              child: Icon(
                                Icons.keyboard_arrow_right,
                                color: black1111,
                              )),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildRouteItem(String routeName) {
    return GestureDetector(
      onTap: () {
        print('Selected: $routeName');
      },
      child: Column(
        children: [
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  routeName,
                  style: const TextStyle(fontSize: 16),
                ),
                const Icon(Icons.arrow_forward_ios, size: 16),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
