import 'package:errorfx/utils/defaults/default_app_bar.dart';
import 'package:errorfx/utils/defaults/default_button.dart';
import 'package:errorfx/utils/defaults/default_form_field.dart';
import 'package:errorfx/utils/defaults/loader.dart';
import 'package:errorfx/utils/defaults/pop_message.dart';
import 'package:errorfx/utils/helpers/navigation.dart';
import 'package:errorfx/view_model/user_v_m.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:provider/provider.dart';

class ForgetPassword extends StatelessWidget {
  ForgetPassword({super.key});

  final TextEditingController _email = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    final userViewModel = Provider.of<UserViewModel>(context);
    return Scaffold(
      appBar: DefaultAppBar(title: "Forget Password", titleColor: Theme.of(context).colorScheme.onPrimary, backgroundColor: Colors.transparent,),
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          // default app bar
          //main content
          Form(
            key: formKey,
            child: ListView(
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              children: [
                // forget password txt
                Container(
                  color: Theme.of(context).colorScheme.tertiary,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 15.0, right: 15, top: 150, bottom: 15 ),
                    child: Text(
                      "Send OTP to your email",
                      style:
                      TextStyle(color: Theme.of(context).colorScheme.onPrimary, fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // email field
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15.0),
                  child: Column(
                    children: [
                      DefaultFormField(
                        controller: _email,
                        iconData: Iconsax.sms,
                        hintValue: "Email",
                        hide: false,
                        isPasswordField: false,
                        isAuthentication: true,
                        validation: (value) {
                          final RegExp emailRegex = RegExp(
                            r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
                          );

                          if (value == null || value.isEmpty) {
                            return "Kindly enter your email";
                          } else if (!emailRegex.hasMatch(value)) {
                            return "Email format is not valid";
                          } else {
                            return null;
                          }
                        },
                      ),

                      const SizedBox(height: 20),

                      // send otp to email btn
                      DefaultButton(
                        onTap: () {
                          if (formKey.currentState!.validate()) {
                            userViewModel.forgetPassword(_email.text)
                                .then((onValue) {
                              if (onValue == "sent") {
                                navigatorKey.currentState!.pushNamed(
                                  '/email_otp',
                                );
                              }else{
                                PopupMessage.showFeedBackMessage(navigatorKey.currentContext!, "Not Exist", false);
                              }
                            });
                          }
                        },
                        title: "Send OTP",
                        margin: EdgeInsets.symmetric(vertical: 15),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // loader triggered when the user take action
          if (userViewModel.isLoading) const Loader(),
        ],
      ),
    );
  }
}
