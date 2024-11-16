import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Widgets/textformfieldWidgets/TextFormField_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textformfieldWidgets/customizedFormField2.dart';
import 'package:riviere/Widgets/locationTextfield_Widget.dart';
import 'package:riviere/Widgets/textWidget/dropDownButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/calendarTextfield_Widget.dart';

class AddEnquiryCorporate_Screen extends StatelessWidget {
  const AddEnquiryCorporate_Screen({super.key});

  @override
  Widget build(BuildContext context) {
    bool? isSelected;

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        TextFormField_Widget(
          title: "Company Name",
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter Company Name';
            }
            return null;
          },
        ),
        TextFormField_Widget(
          title: "Company Phone Number",
          keyboardType: TextInputType.phone,
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(10),
          ],
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter your Company Phone Number';
            } else if (value.length != 10) {
              return 'Company Phone Number must be 10 digits long';
            }
            return null;
          },
        ),
        Row(
          children: [
            const SizedBox(
              width: 15,
            ),
            Transform.scale(
              scale: 0.9,
              child: Radio(
                value: true,
                fillColor: WidgetStateProperty.resolveWith(
                  (states) {
                    if (states.contains(WidgetState.selected)) {
                      return blue3F9D;
                    }
                    return grey9F9F;
                  },
                ),
                groupValue: isSelected,
                onChanged: (bool? value) {},
              ),
            ),
            Text('WhatsApp number same as above',
                style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                  color: black0000,
                  fontWeight: wt500,
                  fontSize: font10,
                ))),
          ],
        ),
        TextFormField_Widget(
          title: "WhatsApp Number",
          keyboardType: TextInputType.phone,
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(10),
          ],
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter your WhatsApp Number';
            } else if (value.length != 10) {
              return 'WhatsApp Number must be 10 digits long';
            }
            return null;
          },
        ),
        TextFormField_Widget(
          title: "Email",
          keyboardType: TextInputType.emailAddress,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter your email';
            } else if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
              return 'Please enter a valid email';
            }
            return null;
          },
        ),
        TextFormField_Widget(
          title: "Authority Name ",
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter your Street name';
            }
            return null;
          },
        ),
        TextFormField_Widget(
          title: "Designation",
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter your Main Road name';
            }
            return null;
          },
        ),
        TextFormField_Widget(
          title: "Mobile Number",
          keyboardType: TextInputType.phone,
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(10),
          ],
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter Mobile Number';
            } else if (value.length != 10) {
              return 'Mobile Number must be 10 digits long';
            }
            return null;
          },
        ),
        const SizedBox(
          height: 10,
        ),
        Align(
          alignment: const Alignment(-0.88, 0),
          child: Text_Widget(
            text: 'Location',
            fontSize: font12,
            color: grey9B9B,
          ),
        ),
        const SizedBox(
          height: 2,
        ),
        Container(
            padding: const EdgeInsets.only(left: 12, top: 2),
            height: height / 18.7,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              color: whiteFFFF,
            ),
            child: const LocationTextfield_Widget()),
        TextFormField_Widget(
          title: "Street Name ",
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter your Street name';
            }
            return null;
          },
        ),
        TextFormField_Widget(
          title: "Main Road",
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter your Main Road name';
            }
            return null;
          },
        ),
        TextFormField_Widget(
          title: "Landmark",
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter your Landmark';
            }
            return null;
          },
        ),
        const SizedBox(
          height: 10,
        ),
        Align(
          alignment: const Alignment(-0.88, 0),
          child: Text_Widget(
            text: 'Building Name',
            fontSize: font12,
            color: grey9B9B,
          ),
        ),
        const SizedBox(
          height: 2,
        ),
        Container(
          height: height / 18.7,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: whiteFFFF,
          ),
          child: const DropDownButton_Widget(
            items: ['building A', 'building B', 'building C'],
            // hint:'Building Name' ,
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextFormField2_Widget(
              title: "Region",
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your Region';
                }
                return null;
              },
            ),
            TextFormField2_Widget(
              title: "Route",
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your Route';
                }
                return null;
              },
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextFormField2_Widget(
              title: "Delivery Day",
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter Delivery Day';
                }
                return null;
              },
            ),
            TextFormField2_Widget(
              title: "Building Number",
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter Building Number';
                }
                return null;
              },
            ),
          ],
        ),
        TextFormField2_Widget(
          title: "Floor",
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter your Floor';
            }
            return null;
          },
        ),
        const SizedBox(
          height: 34,
        ),
        Align(
          alignment: const Alignment(-0.88, 0),
          child: Text_Widget(
            text: 'Current Supplier ',
            fontSize: font12,
            color: grey9B9B,
          ),
        ),
        const SizedBox(
          height: 2,
        ),
        Container(
          height: height / 18.7,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: whiteFFFF,
          ),
          child: const DropDownButton_Widget(
            items: ['Rainbow Water LLC', 'B', 'C'],
            // hint:'Rainbow Water LLC' ,
          ),
        ),
        TextFormField_Widget(
          title: "Current Weekly Consumption",
          keyboardType: TextInputType.phone,
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(20),
          ],
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter Current Weekly Consumption';
            }
            return null;
          },
        ),
        const SizedBox(
          height: 24,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextFormField2_Widget(
              title: "Weekly Consumption ",
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter Weekly Consumption ';
                }
                return null;
              },
            ),
            TextFormField2_Widget(
              title: "Bottle Prize",
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter Bottle Prize';
                }
                return null;
              },
            ),
          ],
        ),
        TextFormField_Widget(
          title: "Credit Limit",
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter Credit Limit';
            }
            return null;
          },
        ),
        const SizedBox(
          height: 10,
        ),
        Align(
          alignment: const Alignment(-0.88, 0),
          child: Text_Widget(
            text: 'Payment Mode',
            fontSize: font12,
            color: grey9B9B,
          ),
        ),
        const SizedBox(
          height: 2,
        ),
        Container(
          height: height / 18.7,
          width: width / 1.1,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: whiteFFFF,
          ),
          child: const DropDownButton_Widget(
            items: ['Cheque', 'B', 'C'],
            // hint:'Rainbow Water LLC' ,
          ),
        ),
        const SizedBox(height: 10),
        Align(
          alignment: const Alignment(-0.88, 0),
          child: Text_Widget(
            text: 'Payment Term',
            fontSize: font12,
            color: grey9B9B,
          ),
        ),
        const SizedBox(
          height: 2,
        ),
        Container(
          height: height / 18.7,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: whiteFFFF,
          ),
          child: const DropDownButton_Widget(
            items: ['6 month', '1 year', 'C'],
            //hint:'Rainbow Water LLC' ,
          ),
        ),
        TextFormField_Widget(
          title: "Number of Dispenser ",
          keyboardType: TextInputType.phone,
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(20),
          ],
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter Number of Dispenser';
            }
            return null;
          },
        ),
        const SizedBox(
          height: 10,
        ),
        Align(
          alignment: const Alignment(-0.88, 0),
          child: Text_Widget(
            text: 'Follow Up Date',
            fontSize: font12,
            color: grey9B9B,
          ),
        ),
        const SizedBox(
          height: 2,
        ),
        Container(
            padding: const EdgeInsets.only(left: 12, top: 2),
            height: height / 18.7,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              color: whiteFFFF,
            ),
            child: const CalendarTextfield_Widget()),
        TextFormField_Widget(
          title: "Remarks",
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter Remarks';
            }
            return null;
          },
        ),
        sizedBoxHT34,
        PrimaryButton_Widget(
          width: width,
          text: 'Save as Enquiry',
          onPressed: () {},
        ),
      ],
    );
  }
}
