import 'package:flutter/material.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/CustomerCareWebMainProvider.dart';

import '../../../Constants/fontSize.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../../Models/callBackModel.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';


class CallBackScreen extends StatefulWidget {
  final String customer;

  const CallBackScreen({required this.customer});

  @override
  _CallBackScreenState createState() => _CallBackScreenState();
}

class _CallBackScreenState extends State<CallBackScreen> {

  @override
  Widget build(BuildContext context) {
    return Consumer<CustomerCareWebMainProvider>(
      builder: (context,provider,child) {
        return Container(
          width: 300,
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.2),
                spreadRadius: 2,
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Call Back',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: blue3F9D,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, size: 20),
                    onPressed: () {
                      Navigator.of(context).pop(); // Close the dialog
                    },
                  ),
                ],
              ),
              const SizedBox(height: 10),
              provider.isLoadingAgents
                  ? const Center(child: CircularProgressIndicator())
                  : TypeAheadField<Callbackmodel>(
                hideOnEmpty: true,
                controller: provider.searchControllerForCallback,
                suggestionsCallback: (pattern) async {
                  if (pattern.isEmpty) return [];
                  await provider.fetchAgentsData(pattern, context);
                  return provider.agentsList;
                },
                builder: (context, controller, focusNode) {
                  return TextFormField(
                    controller: controller,
                    focusNode: focusNode,
                    autofocus: false,
                    decoration: InputDecoration(
                      hintText: 'Select an agent',
                      suffixIcon: const Icon(Icons.arrow_drop_down),
                      hintStyle: const TextStyle(
                        color: clr818181,
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide.none,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  );
                },
                itemBuilder: (context, Callbackmodel agent) {
                  return ListTile(
                    tileColor: Colors.white,
                    leading: const CircleAvatar(
                      child: Icon(Icons.person),
                    ),
                    title: Text(agent.agentName),
                    subtitle: Text(agent.agentPhone),
                  );
                },
                onSelected: (Callbackmodel selectedAgent) {
                  FocusScope.of(context).unfocus();
                  provider.setSelectedAgent(selectedAgent);
                  provider.searchController.text=selectedAgent.agentName;
                },
              ),
              const SizedBox(height: 10),


              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [

                    Center(
                      child: ElevatedButton(
                        onPressed:() {
                          // if (provider.selectedAgent != null) {
                          //   provider.addCustomerMessageToFirestore(
                          //     customerId: widget.customer,
                          //     context: context,
                          //     agent: provider.selectedAgent!,
                          //   );
                          // }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: blue3F9D,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          minimumSize: const Size(100, 40),
                        ),
                        child: Text_Widget(
                          text: "To All",
                          fontSize: font10,
                          fontweight: wt500,
                          color: whiteFFFF,
                        ),
                      ),
                    ),

                    const SizedBox(width: 20,),
                    ElevatedButton(
                      onPressed:() {
                        // if (provider.selectedAgent != null) {
                        //   provider.addCustomerMessageToFirestore(
                        //     customerId: widget.customer,
                        //     context: context,
                        //     agent: provider.selectedAgent!,
                        //   );
                        // }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: blue3F9D,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        minimumSize: const Size(100, 40),
                      ),
                      child: Text_Widget(
                        text: "Save",
                        fontSize: font10,
                        fontweight: wt500,
                        color: whiteFFFF,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              // Row(
              //   children: [
              //     Expanded(
              //       child: TextField(
              //         controller: _controller,
              //         decoration: InputDecoration(
              //           hintText: _selectedOption,
              //           border: OutlineInputBorder(
              //             borderRadius: BorderRadius.circular(20),
              //           ),
              //           contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
              //         ),
              //         onChanged: (value) {
              //           setState(() {
              //             // Add filtering logic here if needed
              //           });
              //         },
              //       ),
              //     ),
              //     SizedBox(width: 5),
              //     IconButton(
              //       icon: Icon(Icons.send, color: blue3F9D),
              //       onPressed: () {
              //         // Handle send action (e.g., save or submit)
              //         ScaffoldMessenger.of(context).showSnackBar(
              //           SnackBar(content: Text('Sent: $_selectedOption')),
              //         );
              //       },
              //     ),
              //   ],
              // ),
            ],
          ),
        );
      }
    );
  }
}