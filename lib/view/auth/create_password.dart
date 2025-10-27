import 'package:errorfx/utils/defaults/default_app_bar.dart';
import 'package:errorfx/utils/defaults/default_form_field.dart';
import 'package:errorfx/view_model/user_v_m.dart';
import 'package:errorfx/utils/defaults/default_button.dart';
import 'package:errorfx/utils/defaults/loader.dart';
import 'package:errorfx/utils/helpers/navigation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CreatePassword extends StatelessWidget {
  CreatePassword({super.key});

  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  final GlobalKey<FormState> formKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    final userViewModel = Provider.of<UserViewModel>(context);
    return Stack(
      children: [
        Scaffold(
          appBar: DefaultAppBar(title: "Create Password", titleColor: Colors.black,),
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Form(
              key: formKey,
              child: Center(
                child: ListView(
                  shrinkWrap: true,
                  children: [
                    // password field
                    DefaultFormField(
                      validation: (value) {
                        if (value == null || value.isEmpty) {
                          return "Kindly type your password";
                        } else if (value.length < 6) {
                          return "Password must be at least 6 characters";
                        } else {
                          return null;
                        }
                      },
                      // hintValue: 'Type Password',
                      labelValue: "Password",
                      iconData: Icons.key,
                      hide: context.watch<UserViewModel>().obscureText,
                      controller: _passwordController, isPasswordField: true,
                      isAuthentication: true,
                    ),

                    const SizedBox(height: 20),

                    // confirm password field
                    DefaultFormField(
                      validation: (value) {
                        if (value != _passwordController.text) {
                          return "Password unmatched";
                        } else {
                          return null;
                        }
                      },
                      labelValue: 'Confirm Password',
                      isPasswordField: true,
                      iconData: Icons.key,
                      hide: context.watch<UserViewModel>().obscureText,
                      controller: _confirmPasswordController,
                      isAuthentication: true,
                    ),

                    const SizedBox(height: 50),

                    // create password btn
                    DefaultButton(
                        onTap: () async {
                          if (formKey.currentState!.validate()) {
                            userViewModel
                                .createPassword(_passwordController.text, userViewModel.user!)
                                .then((onValue) {
                              debugPrint(onValue);
                              if (onValue == "created") {
                                navigatorKey.currentState!.pushNamedAndRemoveUntil(
                                  "/sign_in",
                                      (route) => false,
                                );
                              }
                            });
                          }
                        },
                        title: "Confirm",
                        margin: EdgeInsets.all(0))
                  ],
                ),
              ),
            ),
          ),
        ),
        if (userViewModel.isLoading) const Loader(),
      ],
    );
  }
}
