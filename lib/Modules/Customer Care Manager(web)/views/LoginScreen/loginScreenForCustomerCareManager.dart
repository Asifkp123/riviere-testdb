import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/Controllers/authProviderForCashier.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/homePage.dart/home_page_customercare_manager.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class LoginScreenForCustomerCareManager extends StatelessWidget {
  const LoginScreenForCustomerCareManager({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF4F4,
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Image.asset(
              "assets/riviere.png",
            ),
            Consumer<AuthProviderForCustomerCareManager>(
              builder: (context,log,child) {
                return Container(
                  width: width / 2.3,
                  height: height / 2,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    color: whiteFFFF,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.5),
                        spreadRadius: 5,
                        blurRadius: 7,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Padding(
                          padding: EdgeInsets.only(top: 20),
                          child: Text_Widget(
                            text: "Welcome !",
                            fontSize: font41,
                            fontweight: wt300,
                            color: black2129,
                          )),
                      Padding(
                          padding: EdgeInsets.only(bottom: 10),
                          child: Text_Widget(
                            text: "Log in with your username and password",
                            fontSize: font11,
                            fontweight: wt400,
                            color: black2129,
                          )),
                      sizedBoxHT20,
                      Container(
                        width: width / 2.8,
                        height: height / 13,
                        decoration: BoxDecoration(
                          color: greyF4F4,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: grey.withOpacity(0.1),
                              spreadRadius: 1,
                              blurRadius: 1,
                              offset: const Offset(0, 1),
                            ),
                          ],
                        ),
                        child: Padding(
                          padding:
                              EdgeInsets.symmetric(horizontal: 8, vertical: 16),
                          child: TextFormField(
                            keyboardType: TextInputType.name,
                            controller: log.usernameController,
                            decoration: const InputDecoration(
                                border: const OutlineInputBorder(
                                  borderSide: BorderSide.none,
                                ),
                                labelText: "Username",
                                labelStyle: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                  color: black454F,
                                )),
                          ),
                        ),
                      ),
                      sizedBoxHT20,
                      Container(
                        width: width / 2.8,
                        height: height / 13,
                        decoration: BoxDecoration(
                          color: greyF4F4,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: grey.withOpacity(0.1),
                              spreadRadius: 1,
                              blurRadius: 1,
                              offset: const Offset(0, 1),
                            ),
                          ],
                        ),
                        child: Padding(
                          padding:
                              EdgeInsets.symmetric(horizontal: 8, vertical: 16),
                          child: TextFormField(
                            onFieldSubmitted: (value) async {
                              Map<String, String> result = await log.loginCustomerCareManager(
                                log.usernameController.text,
                                log.passwordController.text,
                              );

                              if (result["status"] == "Login successful!") {
                                showGreenSnackbar(context, result["status"]!);
                                pushAndRemoveUntil(const HomePageForCustomerCareManager(), context);
                              } else {
                                print("Login error: ${result}");
                                showSnackbar(context, result["status"]!);
                              }
                            },

                            keyboardType: TextInputType.visiblePassword,
                            obscureText: !log.isPasswordVisible,
                            controller: log.passwordController,
                            decoration: InputDecoration(
                                border: const OutlineInputBorder(
                                  borderSide: BorderSide.none,
                                ),
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    log.isPasswordVisible
                                        ? Icons.visibility_outlined
                                        : Icons.visibility_off_outlined,
                                    size: 18,
                                  ),
                                  onPressed: () {
                                    log.togglePasswordVisible();
                                  },
                                ),
                                labelText: "Password",
                                labelStyle: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                  color: black454F,
                                )),
                          ),
                        ),
                      ),
                      sizedBoxHT25,
                      PrimaryButton_Widget(
                        text: "Log In",
                        width: width / 2.8,
                        height: height/18,
                        onPressed: () async {
                          Map<String, String> result = await log.loginCustomerCareManager(
                            log.usernameController.text, 
                            log.passwordController.text
                          );
                          if(result["status"] == "Login successful!"){
                            showGreenSnackbar(context, result["status"]!);
                            pushAndRemoveUntil(const HomePageForCustomerCareManager(), context);
                          }
                          else{
                            print("Login error: ${result}");
                            showSnackbar(context, result["status"]!);
                          }
                        },
                      ),
                    ],
                  ),
                );
              }
            ),
          ],
        ),
      ),
    );
  }
}
