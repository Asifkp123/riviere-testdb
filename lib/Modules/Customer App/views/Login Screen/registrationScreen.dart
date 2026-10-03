import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/GoogleMapLocation/locationPicker.dart';
import 'package:riviere/Modules/Customer%20App/Customer%20Controller/CustomerApp%20Controller.dart';
import 'package:riviere/Widgets/locationTextfield_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Providers/MainProvider.dart';
import '../LoginCustomer/Views/LoginCustomerController/LogInController.dart';
import 'getOtpScreen.dart';

class RegistrationscreenForCA extends StatelessWidget {
  RegistrationscreenForCA({super.key});

  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    final provider = Provider.of<LoginProvider>(context, listen: false);

    return Scaffold(
      body: SingleChildScrollView(
        child: Form(
          key: formKey,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: const BoxDecoration(
                image: DecorationImage(
                    image: AssetImage('assets/CustomerApp/Register.png'),
                    fit: BoxFit.fill),
                color: clFFFFFF),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                sizedBoxHT45,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: () {
                        back(context);
                      },
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: const BoxDecoration(
                            shape: BoxShape.circle, color: clFFFFFF),
                        child: const Icon(
                          Icons.arrow_back_ios_new,
                          size: 18,
                          color: cl000000,
                        ),
                      ),
                    ),
                    Image.asset(
                        "assets/CustomerApp/customerAppHomeTopRiviereIcon.png",
                        height: 21),
                    const SizedBox(),
                  ],
                ),
                sizedBoxHT25,
                Text(
                  'Register',
                  style: GoogleFonts.poppins(
                    fontSize: 24,
                    fontWeight: wt700,
                    color: black0000,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Enter your details to proceed',
                  style: GoogleFonts.poppins(
                    fontSize: font14,
                    color: grey9B9B,
                    fontWeight: wt400,
                  ),
                ),
                const SizedBox(height: 20),

                // Name
                const _FieldLabel(label: 'Name', required: true),
                const SizedBox(height: 6),
                _OutlinedTextField(
                  controller: provider.customerNameController,
                  keyboardType: TextInputType.name,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your name';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // Phone Number
                // Primary Phone Number
                const _FieldLabel(
                    label: 'Primary Phone Number', required: true),
                const SizedBox(height: 6),
                Consumer<LoginProvider>(
                  builder: (context, logPro, _) {
                    return IntlPhoneField(
                      key: Key(logPro.primaryCountryCodeISO),
                      controller: logPro.mobileNumberController,
                      initialCountryCode: logPro.primaryCountryCodeISO,
                      languageCode: 'en',
                      keyboardType: TextInputType.phone,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        TextInputFormatter.withFunction(
                          (oldValue, newValue) {
                            // Allow clearing the field
                            if (newValue.text.isEmpty) {
                              return newValue;
                            }

                            // Don't allow 0 as the first digit
                            if (newValue.text.startsWith('0')) {
                              return oldValue;
                            }

                            return newValue;
                          },
                        ),
                      ],
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(
                              color: Color(0xffE7E7E7), width: 1),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(
                              color: Color(0xffE7E7E7), width: 1),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(
                              color: Color(0xffE7E7E7), width: 1),
                        ),
                      ),
                      style: GoogleFonts.poppins(
                          fontSize: font14, color: black3333),
                      onCountryChanged: (country) {
                        logPro.setPrimaryCountryCode(
                            '+${country.dialCode}', country.code);
                      },
                      onChanged: (phone) {
                        if (logPro.isSameAsMobileCA) {
                          logPro.updateWhatsAppNumber(phone.number);
                        }
                      },
                      validator: (phone) {
                        if (phone == null || phone.number.isEmpty) {
                          return 'Please enter your primary phone number';
                        }
                        return null;
                      },
                    );
                  },
                ),
                const SizedBox(height: 10),

// Same as WhatsApp checkbox
                Consumer2<MainProvider, LoginProvider>(
                  builder: (context, value, logPro, child) {
                    return Row(
                      children: [
                        SizedBox(
                          width: 24,
                          height: 24,
                          child: Checkbox(
                            value: logPro.isSameAsMobileCA,
                            onChanged: (bool? value1) {
                              logPro.toggleSameAsMobileNumber(value1!);
                            },
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4),
                            ),
                            activeColor: blue2C3F,
                            checkColor: whiteFFFF,
                            side: const BorderSide(color: grey9B9B, width: 1.5),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Same as WhatsApp number',
                          style: GoogleFonts.poppins(
                            fontSize: font12,
                            color: black3333,
                            fontWeight: wt400,
                          ),
                        ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 16),

// WhatsApp Number
                const _FieldLabel(label: 'WhatsApp Number', required: true),
                const SizedBox(height: 6),
                Consumer<LoginProvider>(
                  builder: (context, logPro, _) {
                    return IntlPhoneField(
                      key: Key(logPro.whatsAppCountryCodeISO),
                      controller: logPro.whatsappNumberController,
                      initialCountryCode: logPro.whatsAppCountryCodeISO,
                      languageCode: 'en',
                      keyboardType: TextInputType.phone,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        TextInputFormatter.withFunction(
                          (oldValue, newValue) {
                            // Allow clearing the field
                            if (newValue.text.isEmpty) {
                              return newValue;
                            }

                            // Don't allow 0 as the first digit
                            if (newValue.text.startsWith('0')) {
                              return oldValue;
                            }

                            return newValue;
                          },
                        ),
                      ],
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide:
                              const BorderSide(color: greyDEDEDE, width: 1),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide:
                              const BorderSide(color: greyDEDEDE, width: 1),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide:
                              const BorderSide(color: greyDEDEDE, width: 1),
                        ),
                      ),
                      style: GoogleFonts.poppins(
                          fontSize: font14, color: black3333),
                      onCountryChanged: (country) {
                        logPro.setWhatsAppCountryCode(
                            '+${country.dialCode}', country.code);
                      },
                      validator: (phone) {
                        if (phone == null || phone.number.isEmpty) {
                          return 'Please enter your WhatsApp number';
                        }
                        return null;
                      },
                    );
                  },
                ),
                const SizedBox(height: 16),

                // Secondary Phone Number
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const _FieldLabel(
                        label: 'Secondary Phone Number', required: false),
                    Consumer<LoginProvider>(
                      builder: (context, provider, child) {
                        if (provider.additionalPhoneControllers.length >= 4) {
                          return const SizedBox();
                        }
                        return IconButton(
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                          icon: const Icon(Icons.add_circle,
                              color: blue2C3F, size: 24),
                          onPressed: () {
                            bool added = provider.addPhoneField();
                            if (!added) {
                              ScaffoldMessenger.of(context)
                                  .showSnackBar(const SnackBar(
                                backgroundColor: Colors.red,
                                content: Text(
                                    "Please fill the current phone number before adding a new one."),
                                duration: Duration(milliseconds: 2000),
                              ));
                            }
                          },
                        );
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Consumer<LoginProvider>(
                  builder: (context, logPro, _) {
                    return IntlPhoneField(
                      key: Key(logPro.secondaryCountryCodeISO),
                      controller: logPro.secondaryNumberController,
                      initialCountryCode: logPro.secondaryCountryCodeISO,
                      languageCode: 'en',
                      keyboardType: TextInputType.phone,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        TextInputFormatter.withFunction(
                          (oldValue, newValue) {
                            // Allow clearing the field
                            if (newValue.text.isEmpty) {
                              return newValue;
                            }

                            // Don't allow 0 as the first digit
                            if (newValue.text.startsWith('0')) {
                              return oldValue;
                            }

                            return newValue;
                          },
                        ),
                      ],
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(
                              color: Color(0xffE7E7E7), width: 1),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(
                              color: Color(0xffE7E7E7), width: 1),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(
                              color: Color(0xffE7E7E7), width: 1),
                        ),
                      ),
                      style: GoogleFonts.poppins(
                          fontSize: font14, color: black3333),
                      onCountryChanged: (country) {
                        logPro.setSecondaryCountryCode(
                            '+${country.dialCode}', country.code);
                      },
                      validator: (phone) {
                        if (phone == null || phone.number.isEmpty) {
                          return 'Please enter your Secondary phone number';
                        }
                        return null;
                      },
                    );
                  },
                ),
                const SizedBox(height: 5),

                Consumer<LoginProvider>(
                  builder: (context, provider, child) {
                    if (provider.additionalPhoneControllers.isEmpty) {
                      return const SizedBox();
                    }
                    return ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: provider.additionalPhoneControllers.length,
                      itemBuilder: (context, index) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                _FieldLabel(
                                    label:
                                        'Additional Phone Number ${index + 1}',
                                    required: false),
                                IconButton(
                                  padding: EdgeInsets.zero,
                                  constraints: const BoxConstraints(),
                                  icon: const Icon(Icons.remove_circle,
                                      color: Colors.red, size: 24),
                                  onPressed: () {
                                    provider.removePhoneField(index);
                                  },
                                ),
                              ],
                            ),
                            IntlPhoneField(
                              key: Key(
                                  '${index}_${provider.additionalCountryCodesISO[index]}'),
                              controller:
                                  provider.additionalPhoneControllers[index],
                              initialCountryCode:
                                  provider.additionalCountryCodesISO[index],
                              languageCode: 'en',
                              keyboardType: TextInputType.phone,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                                TextInputFormatter.withFunction(
                                  (oldValue, newValue) {
                                    // Allow clearing the field
                                    if (newValue.text.isEmpty) {
                                      return newValue;
                                    }

                                    // Don't allow 0 as the first digit
                                    if (newValue.text.startsWith('0')) {
                                      return oldValue;
                                    }

                                    return newValue;
                                  },
                                ),
                              ],
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: const BorderSide(
                                      color: Color(0xffE7E7E7), width: 1),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: const BorderSide(
                                      color: Color(0xffE7E7E7), width: 1),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: const BorderSide(
                                      color: Color(0xffE7E7E7), width: 1),
                                ),
                              ),
                              style: GoogleFonts.poppins(
                                  fontSize: font14, color: black3333),
                              onCountryChanged: (country) {
                                provider.setAdditionalCountryCode(index,
                                    '+${country.dialCode}', country.code);
                              },
                            ),
                            const SizedBox(height: 10),
                          ],
                        );
                      },
                    );
                  },
                ),
                // Email
                const _FieldLabel(label: 'Email', required: true),
                const SizedBox(height: 6),
                _OutlinedTextField(
                  controller: provider.customerEmailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter your email';
                    }
                    final emailRegex = RegExp(
                      r'^[\w\.-]+@[\w\.-]+\.\w+$',
                    );
                    if (!emailRegex.hasMatch(value.trim())) {
                      return 'Please enter a valid email address';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                // Region
                const _FieldLabel(label: 'Emirate', required: true),
                const SizedBox(height: 6),
                Consumer<CustomerProvider>(
                  builder: (context, custPro, _) {
                    return _OutlinedDropdown(
                      value: custPro.selectedRegionId.isEmpty
                          ? null
                          : custPro.selectedRegionId,
                      items: custPro.regionModelList.map((region) {
                        return DropdownMenuItem(
                          value: region.regionId,
                          child: Text(
                            region.regionName,
                            style: GoogleFonts.poppins(fontSize: font14),
                          ),
                        );
                      }).toList(),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please select an Emirate';
                        }
                        return null;
                      },
                      onChanged: (value) {
                        custPro.setSelectedRegion(value!);
                      },
                    );
                  },
                ),
                const SizedBox(height: 16),

                //location
                //    Consumer<LoginProvider>(
                //     builder: (context12, provider, child) {
                //   return TextFormField_Widget(
                //     onPressed: () {
                //       provider.setSelectedLocation();
                //       showLocationBottomSheet(
                //           context,
                //           provider.enquiryCustomerLocationCt.text,
                //           provider.selectedRoute,
                //           region,
                //           formKeyBottomSheet);
                //     },
                //     readOnly: true,
                //     controller: provider.enquiryCustomerLocationCt,
                //     showMandatoryIcon: true,
                //     title: "Location",
                //     validator: (value) {
                //       if (value == null || value.isEmpty) {
                //         return 'Please select your Location';
                //       }
                //       return null;
                //     },
                //   );
                // }),

                //location textfeild
                const _FieldLabel(label: 'Location', required: true),
                const SizedBox(height: 6),
                _OutlinedTextField(
                  controller: provider.customerLocationCt,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter your Location';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                // Building Name
                const _FieldLabel(
                  label: 'Building Name',
                ),
                const SizedBox(height: 6),
                _OutlinedTextField(
                  controller: provider.buildingNameController,
                  validator: (value) {
                    if ((value == null || value.trim().isEmpty) &&
                        provider.buildingNumberController.text.trim().isEmpty) {
                      return 'Enter Building Name or Building Number';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                //building number
                const _FieldLabel(
                  label: 'Building Number',
                ),
                const SizedBox(height: 6),
                _OutlinedTextField(
                  controller: provider.buildingNumberController,
                  validator: (value) {
                    if ((value == null || value.trim().isEmpty) &&
                        provider.buildingNameController.text.trim().isEmpty) {
                      return 'Enter Building Name or Building Number';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                // Consumer<LoginProvider>(builder: (context12, provider, child) {
                //   return DeliveryDaySelectionButton_WidgetForCustomer(
                //       provider: provider);
                // }),
                // Consumer<LoginProvider>(
                //   builder: (context, provider, child) {
                //     return SelectedDeliveryDaysChips_WidgetForCustomer(
                //         provider: provider);
                //   },
                // ),
                // const SizedBox(height: 10),
                // Floor & Room Number — side by side
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const _FieldLabel(label: 'Floor', required: false),
                          const SizedBox(height: 6),
                          _OutlinedTextField(
                            controller: provider.floorController,
                            // keyboardType: TextInputType.number,
                            // validator: (value) {
                            //   if (value == null || value.isEmpty) {
                            //     return 'Please enter Floor';
                            //   }
                            //   return null;
                            // },
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const _FieldLabel(
                              label: 'Room Number', required: false),
                          const SizedBox(height: 6),
                          _OutlinedTextField(
                            controller: provider.roomNumberController,
                            // keyboardType: TextInputType.number,
                            // validator: (value) {
                            //   if (value == null || value.isEmpty) {
                            //     return 'Please enter Room';
                            //   }
                            //   return null;
                            // },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                //building location
                const _FieldLabel(label: 'Building Location', required: false),
                const SizedBox(height: 6),
                Consumer<LoginProvider>(
                  builder: (context, logPro, _) {
                    return Container(
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xffE7E7E7)),
                      ),
                      child: LocationTextfield_Widget(
                        controller: logPro.buildingLocationController,
                        readOnly: true,
                        onPressed: () {
                          callNext(
                            DetailedMapScreen(
                              initialLocation: (logPro.buildingLocationLatitude != 0.0 &&
                                      logPro.buildingLocationLongitude != 0.0)
                                  ? LatLng(logPro.buildingLocationLatitude,
                                      logPro.buildingLocationLongitude)
                                  : null,
                              initialAddress: logPro.buildingLocationController.text.isNotEmpty
                                  ? logPro.buildingLocationController.text
                                  : null,
                              onLocationPicked: (LatLng location,
                                  String address, String streetName) {
                                logPro.pickBuildingLocation(
                                  location.latitude,
                                  location.longitude,
                                  address,
                                );
                                Navigator.pop(context);
                              },
                            ),
                            context,
                          );
                        },
                        validator: (_) => null,
                      ),
                    );
                  },
                ),
                const SizedBox(height: 16),

                // Street Name
                const _FieldLabel(label: 'Street Name', required: false),
                const SizedBox(height: 6),
                _OutlinedTextField(
                  controller: provider.streetNameController,
                  validator: (_) => null,
                ),
                const SizedBox(height: 16),

                // Main Road
                const _FieldLabel(label: 'Main Road', required: false),
                const SizedBox(height: 6),
                _OutlinedTextField(
                  controller: provider.mainRoadController,
                  validator: (_) => null,
                ),
                const SizedBox(height: 16),

                // Landmark
                const _FieldLabel(label: 'Landmark', required: false),
                const SizedBox(height: 6),
                _OutlinedTextField(
                  controller: provider.landmarkController,
                  validator: (_) => null,
                ),
                const SizedBox(height: 16),

                // Referral Code
                const _FieldLabel(label: 'Referral Code', required: false),
                const SizedBox(height: 6),
                _OutlinedTextField(
                  controller: provider.referralCodeController,
                  validator: (value) {
                    return null;
                  },
                ),
                const SizedBox(height: 15),
              ], // inner Column children
            ),
          ), // inner Column
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -5),
                ),
              ],
              borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(15), topRight: Radius.circular(15)),
              color: clFFFFFF),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              mainAxisSize: MainAxisSize.min,
              children: [
                sizedBoxHT10,
                // Get OTP Button
                Consumer<LoginProvider>(
                  builder: (context1, logPro, _) {
                    return logPro.registerLoad
                        ? const Center(
                            child: CircularProgressIndicator(color: blue2C3F))
                        : SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: ElevatedButton(
                              onPressed: () {
                                if (logPro.registerLoad) return;
                                if (formKey.currentState!.validate()) {
                                  // if (logPro.selectedDeliveryDays.isEmpty) {
                                  //   ScaffoldMessenger.of(context).showSnackBar(
                                  //     const SnackBar(
                                  //       backgroundColor: Colors.red,
                                  //       content: Text(
                                  //           "Please select at least one delivery day."),
                                  //       duration: Duration(milliseconds: 2000),
                                  //     ),
                                  //   );
                                  //   return;
                                  // }
                                  logPro.otpController.clear();
                                  logPro.registerCustomer(context);
                                  callNext(Getotpscreen(), context);
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: blue2C3F,
                                foregroundColor: whiteFFFF,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                elevation: 0,
                              ),
                              child: Text(
                                'Get OTP',
                                style: GoogleFonts.poppins(
                                  fontSize: font16,
                                  fontWeight: wt600,
                                  color: whiteFFFF,
                                ),
                              ),
                            ),
                          );
                  },
                ),
                const SizedBox(height: 20),
                // Already have an account? Login
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: 'Already have an account? ',
                            style: GoogleFonts.poppins(
                              fontSize: font14,
                              color: grey9B9B,
                              fontWeight: wt400,
                            ),
                          ),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        callNext(Getotpscreen(), context);
                      },
                      child: Text(
                        'Login',
                        style: GoogleFonts.poppins(
                          fontSize: font14,
                          fontWeight: wt600,
                          color: blue2C3F,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class EditSubscribedCustomer extends StatefulWidget {
  final String isNewRegistered;
  const EditSubscribedCustomer({super.key, required this.isNewRegistered});

  @override
  State<EditSubscribedCustomer> createState() => _EditSubscribedCustomerState();
}

class _EditSubscribedCustomerState extends State<EditSubscribedCustomer> {
  final formKey = GlobalKey<FormState>();

  void _showShiftLocationSnackBar() {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        backgroundColor: Colors.orange,
        content: Text(
          "Please use Shift Location if any changes are needed in the address.",
        ),
        duration: Duration(seconds: 3),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final provider = Provider.of<LoginProvider>(context, listen: false);
      final custPro = Provider.of<CustomerProvider>(context, listen: false);

      // Initial load if not already set
      if (provider.enquiryCustomerDeliveryDayCt.text.isEmpty &&
          custPro.customer.serviceDay != '_') {
        provider.enquiryCustomerDeliveryDayCt.text =
            custPro.customer.serviceDay;
        provider.setSelectedDeliveryDays();
      }

      if (provider.deliveryDayList.isEmpty) {
        provider.fetchDeliveryDays();
      }

      if (custPro.regionModelList.isEmpty && !custPro.isLoadingRegions) {
        custPro.getAllRegions();
      }

      if (custPro.selectedRegionId.isEmpty) {
        String reg = custPro.customer.regionId.isNotEmpty &&
                custPro.customer.regionId != '_'
            ? custPro.customer.regionId
            : custPro.customer.region;
        if (reg.isNotEmpty && reg != '_') {
          custPro.setSelectedRegion(reg);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    final provider = Provider.of<LoginProvider>(context, listen: false);
    final custPro = Provider.of<CustomerProvider>(context, listen: false);

    return Scaffold(
      body: SingleChildScrollView(
        child: Form(
          key: formKey,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: const BoxDecoration(
                image: DecorationImage(
                    image: AssetImage('assets/CustomerApp/Register.png'),
                    fit: BoxFit.fill),
                color: clFFFFFF),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                sizedBoxHT45,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: () {
                        back(context);
                      },
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: const BoxDecoration(
                            shape: BoxShape.circle, color: clFFFFFF),
                        child: const Icon(
                          Icons.arrow_back_ios_new,
                          size: 18,
                          color: cl000000,
                        ),
                      ),
                    ),
                    Image.asset(
                        "assets/CustomerApp/customerAppHomeTopRiviereIcon.png",
                        height: 21),
                    const SizedBox(),
                  ],
                ),
                sizedBoxHT25,
                Text(
                  'Edit Profile',
                  style: GoogleFonts.poppins(
                    fontSize: 24,
                    fontWeight: wt700,
                    color: black0000,
                  ),
                ),
                const SizedBox(height: 20),

                // Name
                const _FieldLabel(label: 'Name', required: true),
                const SizedBox(height: 6),
                _OutlinedTextField(
                  readOnly: widget.isNewRegistered == 'FALSE',
                  controller: provider.customerNameController,
                  keyboardType: TextInputType.name,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your name';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // Primary Phone Number
                const _FieldLabel(
                    label: 'Primary Phone Number', required: true),
                const SizedBox(height: 6),
                Consumer<LoginProvider>(
                  builder: (context, logPro, _) {
                    return IntlPhoneField(
                      key: Key(logPro.primaryCountryCodeISO),
                      // readOnly: widget.isNewRegistered == 'FALSE',
                      controller: logPro.mobileNumberController,
                      initialCountryCode: logPro.primaryCountryCodeISO,
                      languageCode: 'en',
                      keyboardType: TextInputType.phone,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        TextInputFormatter.withFunction(
                          (oldValue, newValue) {
                            // Allow clearing the field
                            if (newValue.text.isEmpty) {
                              return newValue;
                            }

                            // Don't allow 0 as the first digit
                            if (newValue.text.startsWith('0')) {
                              return oldValue;
                            }

                            return newValue;
                          },
                        ),
                      ],
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(
                              color: Color(0xffE7E7E7), width: 1),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(
                              color: Color(0xffE7E7E7), width: 1),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(
                              color: Color(0xffE7E7E7), width: 1),
                        ),
                      ),
                      style: GoogleFonts.poppins(
                          fontSize: font14, color: black3333),
                      onCountryChanged: (country) {
                        logPro.setPrimaryCountryCode(
                            '+${country.dialCode}', country.code);
                      },
                      onChanged: (phone) {
                        if (logPro.isSameAsMobileCA) {
                          logPro.updateWhatsAppNumber(phone.number);
                        }
                      },
                      validator: (phone) {
                        if (phone == null || phone.number.isEmpty) {
                          return 'Please enter your primary phone number';
                        }
                        return null;
                      },
                    );
                  },
                ),
                const SizedBox(height: 10),

                // Same as WhatsApp checkbox
                Consumer<LoginProvider>(
                  builder: (context, logPro, child) {
                    return Row(
                      children: [
                        SizedBox(
                          width: 24,
                          height: 24,
                          child: Checkbox(
                            value: logPro.isSameAsMobileCA,
                            onChanged: (bool? value1) {
                              logPro.toggleSameAsMobileNumber(value1!);
                            },
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4),
                            ),
                            activeColor: blue2C3F,
                            checkColor: whiteFFFF,
                            side: const BorderSide(color: grey9B9B, width: 1.5),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Same as WhatsApp number',
                          style: GoogleFonts.poppins(
                            fontSize: font12,
                            color: black3333,
                            fontWeight: wt400,
                          ),
                        ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 16),

                // WhatsApp Number
                const _FieldLabel(label: 'WhatsApp Number', required: true),
                const SizedBox(height: 6),
                Consumer<LoginProvider>(
                  builder: (context, logPro, _) {
                    return IntlPhoneField(
                      key: Key(logPro.whatsAppCountryCodeISO),
                      readOnly: widget.isNewRegistered == 'FALSE',
                      controller: logPro.whatsappNumberController,
                      initialCountryCode: logPro.whatsAppCountryCodeISO,
                      languageCode: 'en',
                      keyboardType: TextInputType.phone,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        TextInputFormatter.withFunction(
                          (oldValue, newValue) {
                            // Allow clearing the field
                            if (newValue.text.isEmpty) {
                              return newValue;
                            }

                            // Don't allow 0 as the first digit
                            if (newValue.text.startsWith('0')) {
                              return oldValue;
                            }

                            return newValue;
                          },
                        ),
                      ],
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(
                              color: Color(0xffE7E7E7), width: 1),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(
                              color: Color(0xffE7E7E7), width: 1),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(
                              color: Color(0xffE7E7E7), width: 1),
                        ),
                      ),
                      style: GoogleFonts.poppins(
                          fontSize: font14, color: black3333),
                      onCountryChanged: (country) {
                        logPro.setWhatsAppCountryCode(
                            '+${country.dialCode}', country.code);
                      },
                      validator: (phone) {
                        if (phone == null || phone.number.isEmpty) {
                          return 'Please enter your WhatsApp number';
                        }
                        return null;
                      },
                    );
                  },
                ),
                const SizedBox(height: 16),

                // Secondary Phone Number
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const _FieldLabel(
                        label: 'Secondary Phone Number', required: false),
                    Consumer<LoginProvider>(
                      builder: (context, logPro, child) {
                        if (logPro.additionalPhoneControllers.length >= 4) {
                          return const SizedBox();
                        }
                        return IconButton(
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                          icon: const Icon(Icons.add_circle,
                              color: blue2C3F, size: 24),
                          onPressed: () {
                            bool added = logPro.addPhoneField();
                            if (!added) {
                              ScaffoldMessenger.of(context)
                                  .showSnackBar(const SnackBar(
                                backgroundColor: Colors.red,
                                content: Text(
                                    "Please fill the current phone number before adding a new one."),
                                duration: Duration(milliseconds: 2000),
                              ));
                            }
                          },
                        );
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Consumer<LoginProvider>(
                  builder: (context, logPro, _) {
                    return IntlPhoneField(
                      key: Key(logPro.secondaryCountryCodeISO),
                      readOnly: widget.isNewRegistered == 'FALSE',
                      controller: logPro.secondaryNumberController,
                      initialCountryCode: logPro.secondaryCountryCodeISO,
                      languageCode: 'en',
                      keyboardType: TextInputType.phone,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        TextInputFormatter.withFunction(
                          (oldValue, newValue) {
                            // Allow clearing the field
                            if (newValue.text.isEmpty) {
                              return newValue;
                            }

                            // Don't allow 0 as the first digit
                            if (newValue.text.startsWith('0')) {
                              return oldValue;
                            }

                            return newValue;
                          },
                        ),
                      ],
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(
                              color: Color(0xffE7E7E7), width: 1),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(
                              color: Color(0xffE7E7E7), width: 1),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(
                              color: Color(0xffE7E7E7), width: 1),
                        ),
                      ),
                      style: GoogleFonts.poppins(
                          fontSize: font14, color: black3333),
                      onCountryChanged: (country) {
                        logPro.setSecondaryCountryCode(
                            '+${country.dialCode}', country.code);
                      },
                      validator: (phone) {
                        if (phone == null || phone.number.isEmpty) {
                          return 'Please enter your Secondary phone number';
                        }
                        return null;
                      },
                    );
                  },
                ),
                const SizedBox(height: 5),

                Consumer<LoginProvider>(
                  builder: (context, logPro, child) {
                    if (logPro.additionalPhoneControllers.isEmpty) {
                      return const SizedBox();
                    }
                    return ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: logPro.additionalPhoneControllers.length,
                      itemBuilder: (context, index) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                _FieldLabel(
                                    label:
                                        'Additional Phone Number ${index + 1}',
                                    required: false),
                                IconButton(
                                  padding: EdgeInsets.zero,
                                  constraints: const BoxConstraints(),
                                  icon: const Icon(Icons.remove_circle,
                                      color: Colors.red, size: 24),
                                  onPressed: () {
                                    logPro.removePhoneField(index);
                                  },
                                ),
                              ],
                            ),
                            IntlPhoneField(
                              key: Key(
                                  '${index}_${logPro.additionalCountryCodesISO[index]}'),
                              // readOnly: widget.isNewRegistered == 'FALSE',
                              controller:
                                  logPro.additionalPhoneControllers[index],
                              initialCountryCode:
                                  logPro.additionalCountryCodesISO[index],
                              languageCode: 'en',
                              keyboardType: TextInputType.phone,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                                TextInputFormatter.withFunction(
                                  (oldValue, newValue) {
                                    // Allow clearing the field
                                    if (newValue.text.isEmpty) {
                                      return newValue;
                                    }

                                    // Don't allow 0 as the first digit
                                    if (newValue.text.startsWith('0')) {
                                      return oldValue;
                                    }

                                    return newValue;
                                  },
                                ),
                              ],
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: const BorderSide(
                                      color: Color(0xffE7E7E7), width: 1),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: const BorderSide(
                                      color: Color(0xffE7E7E7), width: 1),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: const BorderSide(
                                      color: Color(0xffE7E7E7), width: 1),
                                ),
                              ),
                              style: GoogleFonts.poppins(
                                  fontSize: font14, color: black3333),
                              onCountryChanged: (country) {
                                logPro.setAdditionalCountryCode(index,
                                    '+${country.dialCode}', country.code);
                              },
                            ),
                            const SizedBox(height: 10),
                          ],
                        );
                      },
                    );
                  },
                ),
                const SizedBox(height: 16),

                // Email
                const _FieldLabel(label: 'Email', required: true),
                const SizedBox(height: 6),
                _OutlinedTextField(
                  //readOnly: widget.isNewRegistered == 'FALSE',
                  controller: provider.customerEmailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter your email';
                    }
                    final emailRegex = RegExp(
                      r'^[\w\.-]+@[\w\.-]+\.\w+$',
                    );
                    if (!emailRegex.hasMatch(value.trim())) {
                      return 'Please enter a valid email address';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // Region
                const _FieldLabel(label: 'Emirate', required: true),
                const SizedBox(height: 6),
                Consumer<CustomerProvider>(
                  builder: (context, custPro, _) {
                    return InkWell(
                      onTap: _showShiftLocationSnackBar,
                      child: IgnorePointer(
                        child: _OutlinedDropdown(
                          value: custPro.selectedRegionId.isEmpty
                              ? null
                              : custPro.selectedRegionId,
                          items: custPro.regionModelList.map((region) {
                            return DropdownMenuItem(
                              value: region.regionId,
                              child: Text(
                                region.regionName,
                                style: GoogleFonts.poppins(fontSize: font14),
                              ),
                            );
                          }).toList(),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please select an Emirate';
                            }
                            return null;
                          },
                          onChanged: null,
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 16),

                const _FieldLabel(label: 'Location', required: true),
                const SizedBox(height: 6),
                _OutlinedTextField(
                  readOnly: true,
                  controller: provider.customerLocationCt,
                  onTap: _showShiftLocationSnackBar,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter your Location';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // Building Name
                const _FieldLabel(
                  label: 'Building Name',
                ),
                const SizedBox(height: 6),
                _OutlinedTextField(
                  readOnly: true,
                  controller: provider.buildingNameController,
                  onTap: _showShiftLocationSnackBar,
                  validator: (value) {
                    if ((value == null || value.trim().isEmpty) &&
                        provider.buildingNumberController.text.trim().isEmpty) {
                      return 'Enter Building Name or Building Number';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                //building number
                const _FieldLabel(
                  label: 'Building Number',
                ),
                const SizedBox(height: 6),
                _OutlinedTextField(
                  readOnly: true,
                  controller: provider.buildingNumberController,
                  onTap: _showShiftLocationSnackBar,
                  validator: (value) {
                    if ((value == null || value.trim().isEmpty) &&
                        provider.buildingNameController.text.trim().isEmpty) {
                      return 'Enter Building Name or Building Number';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // Consumer<LoginProvider>(builder: (context12, provider, child) {
                //   return DeliveryDaySelectionButton_WidgetForCustomer(
                //       provider: provider);
                // }),
                // Consumer<LoginProvider>(
                //   builder: (context, provider, child) {
                //     return SelectedDeliveryDaysChips_WidgetForCustomer(
                //         provider: provider);
                //   },
                // ),
                // const SizedBox(height: 10),

                // Floor & Room Number
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const _FieldLabel(label: 'Floor', required: false),
                          const SizedBox(height: 6),
                          _OutlinedTextField(
                            readOnly: true,
                            controller: provider.floorController,
                            onTap: _showShiftLocationSnackBar,
                            // keyboardType: TextInputType.number,
                            // validator: (value) {
                            //   if (value == null || value.isEmpty) {
                            //     return 'Please enter Floor';
                            //   }
                            //   return null;
                            // },
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const _FieldLabel(
                              label: 'Room Number', required: false),
                          const SizedBox(height: 6),
                          _OutlinedTextField(
                            readOnly: true,
                            controller: provider.roomNumberController,
                            onTap: _showShiftLocationSnackBar,
                            // keyboardType: TextInputType.number,
                            // validator: (value) {
                            //   if (value == null || value.isEmpty) {
                            //     return 'Please enter Room';
                            //   }
                            //   return null;
                            // },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                //building location
                const _FieldLabel(label: 'Building Location', required: false),
                const SizedBox(height: 6),
                Consumer<LoginProvider>(
                  builder: (context, logPro, _) {
                    return InkWell(
                      onTap: _showShiftLocationSnackBar,
                      child: Container(
                        height: 50,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: const Color(0xffE7E7E7)),
                        ),
                        child: IgnorePointer(
                          child: LocationTextfield_Widget(
                            controller: logPro.buildingLocationController,
                            readOnly: true,
                            onPressed: widget.isNewRegistered == 'FALSE'
                                ? null
                                : () {
                                    callNext(
                                      DetailedMapScreen(
                                        initialLocation: (logPro.buildingLocationLatitude != 0.0 &&
                                                logPro.buildingLocationLongitude != 0.0)
                                            ? LatLng(logPro.buildingLocationLatitude,
                                                logPro.buildingLocationLongitude)
                                            : null,
                                        initialAddress: logPro.buildingLocationController.text.isNotEmpty
                                            ? logPro.buildingLocationController.text
                                            : null,
                                        onLocationPicked: (LatLng location,
                                            String address, String streetName) {
                                          logPro.pickBuildingLocation(
                                            location.latitude,
                                            location.longitude,
                                            address,
                                          );
                                          Navigator.pop(context);
                                        },
                                      ),
                                      context,
                                    );
                                  },
                            validator: (_) => null,
                          ),
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 16),

                // Street Name
                const _FieldLabel(label: 'Street Name', required: false),
                const SizedBox(height: 6),
                _OutlinedTextField(
                  readOnly: widget.isNewRegistered == 'FALSE',
                  controller: provider.streetNameController,
                  validator: (_) => null,
                ),
                const SizedBox(height: 16),

                // Main Road
                const _FieldLabel(label: 'Main Road', required: false),
                const SizedBox(height: 6),
                _OutlinedTextField(
                  readOnly: widget.isNewRegistered == 'FALSE',
                  controller: provider.mainRoadController,
                  validator: (_) => null,
                ),
                const SizedBox(height: 16),

                // Landmark
                const _FieldLabel(label: 'Landmark', required: false),
                const SizedBox(height: 6),
                _OutlinedTextField(
                  readOnly: widget.isNewRegistered == 'FALSE',
                  controller: provider.landmarkController,
                  validator: (_) => null,
                ),
                const SizedBox(height: 16),

                // Referral Code
                const _FieldLabel(label: 'Referral Code', required: false),
                const SizedBox(height: 6),
                _OutlinedTextField(
                  controller: provider.referralCodeController,
                  validator: (value) {
                    return null;
                  },
                ),
                const SizedBox(height: 15),
              ], // inner Column children
            ),
          ), // inner Column
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -5),
                ),
              ],
              borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(15), topRight: Radius.circular(15)),
              color: clFFFFFF),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              mainAxisSize: MainAxisSize.min,
              children: [
                sizedBoxHT10,
                Consumer<LoginProvider>(
                  builder: (context1, logPro, _) {
                    return logPro.registerLoad
                        ? const Center(
                            child: CircularProgressIndicator(color: blue2C3F))
                        : SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: ElevatedButton(
                              onPressed: () {
                                if (formKey.currentState!.validate()) {
                                  // if (logPro.selectedDeliveryDays.isEmpty) {
                                  //   ScaffoldMessenger.of(context).showSnackBar(
                                  //     const SnackBar(
                                  //       backgroundColor: Colors.red,
                                  //       content: Text(
                                  //           "Please select at least one delivery day."),
                                  //       duration: Duration(milliseconds: 2000),
                                  //     ),
                                  //   );
                                  //   return;
                                  // }
                                  logPro.editCustomer(context);
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: blue2C3F,
                                foregroundColor: whiteFFFF,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                elevation: 0,
                              ),
                              child: Text(
                                'Edit',
                                style: GoogleFonts.poppins(
                                  fontSize: font16,
                                  fontWeight: wt600,
                                  color: whiteFFFF,
                                ),
                              ),
                            ),
                          );
                  },
                ),
                sizedBoxHT20,
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  final String label;
  final bool required;

  const _FieldLabel({required this.label, this.required = false});

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: label,
            style: GoogleFonts.poppins(
              fontSize: font14,
              fontWeight: wt400,
              color: const Color(0xff6D6D6D),
            ),
          ),
          if (required)
            TextSpan(
              text: ' *',
              style: GoogleFonts.poppins(
                fontSize: font14,
                fontWeight: wt400,
                color: Colors.red,
              ),
            ),
        ],
      ),
    );
  }
}

class _OutlinedTextField extends StatelessWidget {
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final String? Function(String?)? validator;
  final ValueChanged<String>? onChanged;
  final String? hintText;
  final bool readOnly;
  final VoidCallback? onTap;

  const _OutlinedTextField({
    this.controller,
    this.keyboardType,
    this.inputFormatters,
    this.validator,
    this.onChanged,
    this.hintText,
    this.readOnly = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      readOnly: readOnly,
      controller: controller,
      keyboardType: keyboardType ?? TextInputType.text,
      inputFormatters: inputFormatters,
      validator: validator,
      onChanged: onChanged,
      onTap: onTap,
      style: GoogleFonts.poppins(
        fontSize: font14,
        color: black0000,
        fontWeight: wt400,
      ),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: GoogleFonts.poppins(
          fontSize: font14,
          color: grey9B9B,
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        filled: true,
        fillColor: whiteFFFF,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Color(0xffE7E7E7), width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Color(0xffE7E7E7), width: 1.2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Colors.red, width: 1),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Colors.red, width: 1.2),
        ),
      ),
    );
  }
}

class _OutlinedDropdown extends StatelessWidget {
  final String? value;
  final List<DropdownMenuItem<String>> items;
  final String? Function(String?)? validator;
  final ValueChanged<String?>? onChanged;

  const _OutlinedDropdown({
    this.value,
    required this.items,
    this.validator,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final bool hasMatchingItem =
        value != null && items.any((item) => item.value == value);
    final String? effectiveValue = hasMatchingItem ? value : null;

    return DropdownButtonFormField<String>(
      value: effectiveValue,
      items: items,
      validator: validator,
      onChanged: onChanged,
      icon: const Icon(Icons.keyboard_arrow_down_rounded, color: black0000),
      style: GoogleFonts.poppins(
        fontSize: font14,
        color: black0000,
        fontWeight: wt400,
      ),
      decoration: InputDecoration(
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        filled: true,
        fillColor: whiteFFFF,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Color(0xffE7E7E7), width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Color(0xffE7E7E7), width: 1.2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Colors.red, width: 1),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Colors.red, width: 1.2),
        ),
      ),
    );
  }
}

class CustomTextFormField_Widget extends StatelessWidget {
  final TextEditingController? controller;
  // final String hintText;
  final String? Function(String?) validator;
  final TextInputType? keyboardType;
  final String? title;
  final String? hintText;
  final List<TextInputFormatter>? inputFormatters;
  final ValueChanged<String>? onChanged;

  const CustomTextFormField_Widget({
    super.key,
    this.controller,
    // required this.hintText,
    required this.validator,
    this.keyboardType,
    this.title,
    this.inputFormatters,
    this.onChanged,
    this.hintText,
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Container(
      height: height / 15.3,
      width: double.infinity,
      padding: const EdgeInsets.only(top: 10, bottom: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: whiteFFFF,
      ),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType ?? TextInputType.name,
        decoration: InputDecoration(
          label: Text_Widget(
            text: title!,
            fontSize: font12,
            color: grey9B9B,
          ),
          hintText: hintText,
          hintStyle:
              TextStyle(fontSize: font12, fontWeight: wt400, color: grey9B9B),
          // hintText: hintText,
          labelStyle: GoogleFonts.poppins(
            textStyle: TextStyle(
              fontSize: font16,
              color: black0000,
            ),
          ),
          floatingLabelBehavior: FloatingLabelBehavior.always,

          border: const OutlineInputBorder(
            borderSide: BorderSide.none,
          ),
        ),
        inputFormatters: inputFormatters,
        validator: validator,
        onChanged: onChanged,
      ),
    );
  }
}

class CustomDropdownFormField extends StatelessWidget {
  final String title;
  final String? value;
  final List<DropdownMenuItem<String>> items;
  final String? Function(String?)? validator;
  final ValueChanged<String?> onChanged;

  const CustomDropdownFormField({
    super.key,
    required this.title,
    required this.value,
    required this.items,
    this.validator,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    final bool hasMatchingItem =
        value != null && items.any((item) => item.value == value);
    final String? effectiveValue = hasMatchingItem ? value : null;

    return Container(
      height: 60,
      padding: const EdgeInsets.only(
        top: 10,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: whiteFFFF,
      ),
      child: DropdownButtonFormField<String>(
        value: effectiveValue,
        items: items,
        validator: validator,
        onChanged: onChanged,
        decoration: InputDecoration(
          label: Text_Widget(
            text: title,
            fontSize: font12,
            color: grey9B9B,
          ),
          floatingLabelBehavior: FloatingLabelBehavior.always,
          border: const OutlineInputBorder(borderSide: BorderSide.none),
        ),
        style: TextStyle(
          fontSize: font14,
          fontWeight: wt500,
          color: black0000,
        ),
      ),
    );
  }
}

class DeliveryDaySelectionButton_WidgetForCustomer extends StatelessWidget {
  final LoginProvider provider;

  const DeliveryDaySelectionButton_WidgetForCustomer(
      {super.key, required this.provider});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              "Delivery day",
              style: GoogleFonts.poppins(
                textStyle: const TextStyle(
                  color: grey5454,
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            const Text(
              ' *',
              style: TextStyle(
                color: Colors.red,
                fontSize: 13,
              ),
            ),
          ],
        ),
        const SizedBox(height: 5),
        InkWell(
          onTap: () {
            provider.setSelectedDeliveryDays();
            showWeekBottomSheet(
                context, provider.enquiryCustomerDeliveryDayCt.text);
          },
          child: Container(
            height: 48,
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xffE7E7E7), width: 1),
              borderRadius: BorderRadius.circular(8),
              color: whiteFFFF,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    provider.selectedDeliveryDays.isEmpty
                        ? "Select Days"
                        : "Selected (${provider.selectedDeliveryDays.length})",
                    style: GoogleFonts.poppins(
                      color: provider.selectedDeliveryDays.isEmpty
                          ? greyB2B2
                          : black0000,
                      fontSize: 13,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const Icon(Icons.calendar_month_rounded,
                    color: grey9B9B, size: 20),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

void showWeekBottomSheet(BuildContext context, String weekController) {
  TextEditingController searchController = TextEditingController();
  searchController.text = weekController;

  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    barrierColor: Colors.black54,
    isScrollControlled: true,
    builder: (context) {
      return Container(
        height: MediaQuery.of(context).size.height * 0.65,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(24),
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
            child: Consumer<LoginProvider>(
              builder: (context, provider, child) {
                bool isAllSelected = provider.selectedDeliveryDays.length ==
                    provider.deliveryDayList.length;

                return Column(
                  children: [
                    /// Drag Indicator
                    Container(
                      height: 4,
                      width: 40,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),

                    const SizedBox(height: 18),

                    /// Header
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Select Delivery Day",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(Icons.close),
                        )
                      ],
                    ),

                    const SizedBox(height: 6),

                    /// Selected Count + Select All
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "${provider.selectedDeliveryDays.length} Selected",
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 13,
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            provider
                                .toggleSelectAllDays(provider.deliveryDayList);
                          },
                          child: Text(
                            isAllSelected ? "Clear All" : "Select All",
                            style: const TextStyle(
                              color: violet3F9D,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    const Divider(height: 1),

                    const SizedBox(height: 10),

                    /// Scrollable List
                    Expanded(
                      child: ListView.builder(
                        itemCount: provider.deliveryDayList.length,
                        itemBuilder: (context, index) {
                          String day = provider.deliveryDayList[index].day;

                          bool isSelected =
                              provider.selectedDeliveryDays.contains(day);

                          return InkWell(
                            borderRadius: BorderRadius.circular(10),
                            onTap: () {
                              provider
                                  .pickWeekkk(provider.deliveryDayList[index]);
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 12),
                              margin: const EdgeInsets.only(bottom: 6),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? violet3F9D.withOpacity(0.08)
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      day,
                                      style: GoogleFonts.poppins(
                                        fontSize: 15,
                                        fontWeight: isSelected
                                            ? FontWeight.w600
                                            : FontWeight.w400,
                                        color:
                                            isSelected ? violet3F9D : black3333,
                                      ),
                                    ),
                                  ),
                                  Checkbox(
                                    value: isSelected,
                                    activeColor: violet3F9D,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    onChanged: (_) {
                                      provider.pickWeekkk(
                                          provider.deliveryDayList[index]);
                                    },
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                    const SizedBox(height: 12),

                    /// Done Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: violet3F9D,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: const Text(
                          "Done",
                          style: TextStyle(fontSize: 16, color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      );
    },
  );
}

class SelectedDeliveryDaysChips_WidgetForCustomer extends StatelessWidget {
  final LoginProvider provider;

  const SelectedDeliveryDaysChips_WidgetForCustomer(
      {super.key, required this.provider});

  @override
  Widget build(BuildContext context) {
    if (provider.selectedDeliveryDays.isEmpty) return const SizedBox.shrink();

    return Container(
      height: 40,
      margin: const EdgeInsets.only(top: 10),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: provider.selectedDeliveryDays.length,
        itemBuilder: (context, index) {
          String day = provider.selectedDeliveryDays[index];
          return Container(
            margin: const EdgeInsets.only(right: 8),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: violet3F9D.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: violet3F9D.withOpacity(0.3)),
            ),
            child: Center(
              child: Text(
                day.length >= 3 ? day.substring(0, 3) : day,
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  color: violet3F9D,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
