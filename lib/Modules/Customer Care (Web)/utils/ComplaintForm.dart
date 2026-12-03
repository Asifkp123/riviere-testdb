import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../Models/ComplaintTypeModel.dart';
import '../Controllers/CustomerCareWebMainProvider.dart';
import '../Controllers/activityLogsProvider.dart';

class ComplaintForm extends StatefulWidget {
  @override
  _ComplaintFormState createState() => _ComplaintFormState();
}

class _ComplaintFormState extends State<ComplaintForm> {


  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CustomerCareWebMainProvider>();

    // if (provider.isLoading) {
    //   return const Center(child: CircularProgressIndicator());
    // }

    if (provider.error != null) {
      return Center(child: Text(provider.error!));
    }

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Render complaint types
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: provider.complaintTypes
                  .where((type) => type.name != 'Replacement')   // <-- hide Replacement
                  .map((type) => _buildSelectableComplaintType(context, type.name, type.id))
                  .toList(),
            ),
            _buildInlineError(provider.complaintCategoryError),

            // Render sub-options and metadata-driven UI for the selected complaint
            if (provider.chosenComplaint != null) // Updated field name
              ...provider.complaintTypes
                  .where((type) => type.name == provider.chosenComplaint) // Updated field name
                  .map((type) {
                    print("....................");
                    print(type.name);
                    print(type.subOptions);
                    print(type.subOptionDetails);
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Render sub-options if available
                    if (type.subOptions.isNotEmpty) ...[
                      sizedBoxHT10,
                      Text_Widget(
                        text: 'Select ${type.name} Type',
                        fontSize: font11,
                        fontweight: wt400,
                        color: grey5454,
                      ),
                      sizedBoxHT10,

                      ...type.subOptions.map((subOption) {
                        //  Skip "Cooler Problems"
                        if (subOption == 'Cooler Problems' || (provider.chosenComplaint == 'Quality' && subOption == '5 Gallon Bottle')) {
                          return const SizedBox.shrink();
                        }

                        final isSelected = provider.selectedSubOption == subOption;


                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: _buildSubOption(context, subOption, type.name),
                            ),

                            if (isSelected &&
                                type.subOptionDetails.containsKey(subOption) &&
                                type.subOptionDetails[subOption]!.isNotEmpty) ...[
                              sizedBoxHT10,
                              Text_Widget(
                                text: 'Select $subOption Issues',
                                fontSize: font11,
                                fontweight: wt400,
                                color: grey5454,
                              ),
                              sizedBoxHT10,
                              if (subOption == 'Water Quality' || subOption == 'Bottle Quality')
                                provider.isFetchingComplaintProducts
                                    ? const Center(child: CircularProgressIndicator())
                                    : Wrap(
                                  spacing: 10,
                                  runSpacing: 10,
                                  children: provider.complaintReasonProducts
                                      .where((p) => subOption == 'Water Quality'
                                      ? ['Taste Difference', 'Expiry bottle'].contains(p.productName)
                                      : ['Bottle Leak', 'Cap Leak', 'Others'].contains(p.productName))
                                      .map((product) => _buildSubOptionDetail(
                                    context,
                                    provider.selectedSubOptionDetails[type.name] ?? [],
                                    product.productName,
                                  ))
                                      .toList(),
                                )
                              else
                                Wrap(
                                  spacing: 10,
                                  runSpacing: 10,
                                  children: type.subOptionDetails[subOption]!.map((detail) {
                                    return _buildSubOptionDetail(
                                      context,
                                      provider.selectedSubOptionDetails[type.name] ?? [],
                                      detail,
                                    );
                                  }).toList(),
                                ),
                              _buildInlineError(provider.complaintSubDetailError),
                              SizedBox(height: 20),
                            ],
                          ],
                        );
                      }),
                      _buildInlineError(provider.complaintSubOptionError),


                      // ...type.subOptions.map((subOption) {
                      //   final isSelected = provider.selectedSubOption == subOption;
                      //   print("subOption subOption $subOption");
                      //   return Column(
                      //     crossAxisAlignment: CrossAxisAlignment.start,
                      //     children: [
                      //       Padding(
                      //         padding: const EdgeInsets.only(bottom: 10),
                      //         child: _buildSubOption(context, subOption, type.name),
                      //       ),
                      //
                      //       if (isSelected &&
                      //           type.subOptionDetails.containsKey(subOption) &&
                      //           type.subOptionDetails[subOption]!.isNotEmpty) ...[
                      //         sizedBoxHT10,
                      //         Text_Widget(
                      //           text: 'Select ${subOption} Issues',
                      //           fontSize: font11,
                      //           fontweight: wt400,
                      //           color: grey5454,
                      //         ),
                      //         sizedBoxHT10,
                      //         Wrap(
                      //           spacing: 10,
                      //           runSpacing: 10,
                      //           children: type.subOptionDetails[subOption]!.map((detail) {
                      //             return _buildSubOptionDetail(
                      //               context,
                      //               provider.selectedSubOptionDetails[type.name] ?? [],
                      //               detail,
                      //             );
                      //           }).toList(),
                      //         ),
                      //         // ✅ Add spacing below the issue block
                      //         SizedBox(height: 20),
                      //       ],
                      //     ],
                      //   );
                      // }),


                      // ✅ Add spacing after entire type block
                      ///
                      // SizedBox(height: 20),
                    ],

                    // Render bottle count if required
                    // if (type.requiresBottleCount) ...[
                    // if (provider.selectedSubOption == '5 Gallon Bottle' && provider.chosenComplaint != 'Quality') ...[
                    //   sizedBoxHT10,
                    //   _buildBottleCountWidget(context),
                    // ],
                    if (provider.selectedSubOption == '5 Gallon Bottle' && provider.chosenComplaint != 'Quality') ...[
                      sizedBoxHT10,
                      _buildBottleCountWidget(context),
                      _buildInlineError(provider.bottleCountError),
                    ],
                    if (provider.chosenComplaint == 'Quality' &&
                        (provider.selectedSubOption == 'Water Quality' || provider.selectedSubOption == 'Bottle Quality')) ...[
                      sizedBoxHT10,
                      _buildBottleCountWidget(context),
                      _buildInlineError(provider.bottleCountError),
                    ],
                    // Render text input if required
                    if (type.name=="Other") ...[
                      sizedBoxHT10,
                      Text_Widget(
                        text: 'Any additional complaints that do not fit into the above categories.',
                        fontSize: font11,
                        fontweight: wt400,
                        color: grey5454,
                      ),
                      sizedBoxHT10,
                      _buildOtherComplaintTextField(context),
                      _buildInlineError(provider.otherComplaintError),
                    ],
                  ],
                );
              }).toList(),
          ],
        ),
      ),
    );
  }
  // Validation function
}




// Build selectable complaint type
Widget _buildSelectableComplaintType(BuildContext context, String complaint,String complaintID) {
  final provider = context.watch<CustomerCareWebMainProvider>();
  bool isSelected = provider.chosenComplaint == complaint; // Updated field name
  bool isSelectedID = provider.chosenComplaintID == complaintID; // Updated field name

  return InkWell(
    onTap: () {
      print("complaint complaint $complaint");
        provider.updateComplaintSelection(complaint, !isSelected,complaintID);
    },
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: whiteFFFF,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text_Widget(
            text: complaint,
            fontSize: font14,
            fontweight: wt400,
            color: black1111,
          ),
          const SizedBox(width: 8),
          Container(
            width: 16,
            height: 16,
            decoration: BoxDecoration(
              border: Border.all(
                color: blue3F9D,
                width: 1,
              ),
              shape: BoxShape.circle,
              color: isSelected ? blue3F9D : Colors.transparent,
            ),
          ),
        ],
      ),
    ),
  );
}

// Build sub-option widget
Widget _buildSubOption(BuildContext context, String subOption, String parentComplaint) {
  final provider = context.watch<CustomerCareWebMainProvider>();
  bool isSelected = provider.selectedSubOption == subOption;

  return   GestureDetector(
      onTap: () {
          provider.updateSubOptionSelection(subOption, parentComplaint, !isSelected);
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: whiteFFFF,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text_Widget(
              text: subOption,
              fontSize: font14,
              fontweight: wt400,
              color: black1111,
            ),
            const SizedBox(width: 8),
            Container(
              width: 16,
              height: 16,
              decoration: BoxDecoration(
                border: Border.all(
                  color: blue3F9D,
                  width: 1,
                ),
                shape: BoxShape.circle,
                color: isSelected ? blue3F9D : Colors.transparent,
              ),
            ),

          ],
        ),
      ));
}

// Build sub-option detail widget
Widget _buildSubOptionDetail(BuildContext context, List<String> selectedDetails, String detail) {
  final provider = context.watch<CustomerCareWebMainProvider>();
  bool isSelected = selectedDetails.contains(detail);

  return InkWell(
    onTap: () {
        provider.updateSubOptionDetailSelection(detail, selectedDetails, !isSelected);
    },
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: whiteFFFF,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text_Widget(
            text: detail,
            fontSize: font14,
            fontweight: wt400,
            color: black1111,
          ),
          const SizedBox(width: 8),
          Container(
            width: 16,
            height: 16,
            decoration: BoxDecoration(
              border: Border.all(
                color: blue3F9D,
                width: 1,
              ),
              shape: BoxShape.circle,
              color: isSelected ? blue3F9D : Colors.transparent,
            ),
          ),
        ],
      ),
    ),
  );
}

// Build bottle count widget
Widget _buildBottleCountWidget(BuildContext context) {
  final provider = context.watch<CustomerCareWebMainProvider>();


  return Container(
    width: MediaQuery.of(context).size.width/4,
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
    decoration: BoxDecoration(
      color: whiteFFFF,
      borderRadius: BorderRadius.circular(8),
      border: provider.bottleCountError != null
          ? Border.all(color: Colors.red, width: 1)
          : null,
    ),
    child: Row(
      children: [
        Text_Widget(
          text: 'Bottle Count', // Updated label for clarity
          fontSize: font14,
          fontweight: wt400,
          color: black1111,
        ),
        const Spacer(),
        GestureDetector(
          onTap: () {
            if(provider.bottleQuantity>0) {
              provider.updateBottleQuantity(provider.bottleQuantity - 1);
            } // Updated method and getter
          },
          child: Container(
            height: 30,
            width: 30,
            decoration: const BoxDecoration(
              color: blueF3FF,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.remove, size: 20),
          ),
        ),
        const SizedBox(width: 8),
        Text_Widget(
          text: '${provider.bottleQuantity}', // Updated getter
          fontSize: font17,
          fontweight: wt400,
          color: black1111,
        ),
        const SizedBox(width: 8),
        Consumer<ActivityLogsProvider>(
            builder: (context, value12, child) {
            return GestureDetector(
              onTap: () {
                print("value12.selectedCustomerDsrBottles ${value12.selectedCustomerDsrBottles}   provider.bottleQuantity ${provider.bottleQuantity}");
                if(value12.selectedCustomerDsrBottles > provider.bottleQuantity) {
                  provider.updateBottleQuantity(provider.bottleQuantity + 1); // Updated method and getter
                }
              },
              child: Container(
                height: 30,
                width: 30,
                decoration: const BoxDecoration(
                  color: blueF3FF,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.add),
              ),
            );
          }
        ),
      ],
    ),
  );
}

// Build text input widget for "Other"
Widget _buildOtherComplaintTextField(BuildContext context) {
  final provider = context.watch<CustomerCareWebMainProvider>();

  return TextField(
    controller:provider.otherComplaintController,
    decoration: InputDecoration(
      hintText: 'Enter additional complaints',
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      filled: true,
      fillColor: whiteFFFF,
    ),
    maxLines: 3,
    onChanged: (value) {
      provider.updateOtherComplaintText(value);
    },
  );
}

Widget _buildInlineError(String? error) {
  if (error == null || error.isEmpty) {
    return const SizedBox.shrink();
  }
  return Padding(
    padding: const EdgeInsets.only(top: 6, left: 4),
    child: Text(
      error,
      style: const TextStyle(
        color: Colors.red,
        fontSize: 12,
        fontWeight: FontWeight.w500,
      ),
    ),
  );
}
