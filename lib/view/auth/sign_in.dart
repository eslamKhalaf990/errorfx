
import 'package:errorfx/controller/nav_bar_controller.dart';
import 'package:errorfx/utils/consts/const_vars.dart';
import 'package:errorfx/utils/consts/localization.dart';
import 'package:errorfx/utils/defaults/background_image.dart';
import 'package:errorfx/utils/defaults/default_button.dart';
import 'package:errorfx/utils/defaults/default_form_field.dart';
import 'package:errorfx/utils/defaults/default_text.dart';
import 'package:errorfx/utils/defaults/loader.dart';
import 'package:errorfx/utils/helpers/navigation.dart';
import 'package:errorfx/view_model/user_v_m.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SignIn extends StatelessWidget {
  SignIn({super.key});

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final userViewModel = Provider.of<UserViewModel>(context);
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Stack(
        children: [
          // main content
          SafeArea(
            child: Form(
              key: _formKey,
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 15),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // main content
                    Expanded(
                      child: Center(
                        child: ListView(
                          shrinkWrap: true,
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 30.0),
                              child: DefaultText(txt: "ERRoR FX", size: 40, color: Theme.of(context).colorScheme.tertiary),
                            ),

                            // fields
                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                //email
                                DefaultFormField(
                                  controller: _emailController,
                                  iconData: Iconsax.sms,
                                  hintValue: Strings.email,
                                  // backColor: Theme.of(context).colorScheme.onPrimary,
                                  hide: false,
                                  isPasswordField: false,
                                  isAuthentication: true,
                                  validation: (value) {
                                    if (value == null || value.isEmpty) {
                                      return Strings.email_required;
                                    } else {
                                      return null;
                                    }
                                  },
                                ),

                                const SizedBox(height: 10),

                                //password
                                DefaultFormField(
                                  controller: _passwordController,
                                  iconData: Iconsax.key,
                                  hintValue: Strings.password,
                                  hide: Provider.of<UserViewModel>(context).obscureText,
                                  isAuthentication: true,
                                  isPasswordField: true,
                                  validation: (value) {
                                    if (value == null || value.isEmpty) {
                                      return Strings.password_required;
                                    } else if (value.length < 6) {
                                      return Strings.password_validation;
                                    } else {
                                      return null;
                                    }
                                  },
                                ),
                              ],
                            ),

                            // forget password btn
                            GestureDetector(
                              onTap: () {
                                Navigator.pushNamed(context, '/forget_password');
                              },
                              child: Row(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 15),
                                    child: DefaultText(
                                      txt: Strings.forget_password,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // log in btn
                            Padding(
                              padding: const EdgeInsets.only(top: 15.0, bottom: 10),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Consumer<NavBarController>(
                                      builder: (context, navBar, child) => DefaultButton(
                                        margin: EdgeInsets.zero,
                                        onTap: () async {
                                          if (_formKey.currentState!.validate()) {
                                            final status = await userViewModel.signIn(
                                              _emailController.text,
                                              _passwordController.text,
                                            );
                                            if (status == "signed_in") {
                                              navBar.setCurrentPage(0);
                                              Navigator.pushNamedAndRemoveUntil(
                                                navigatorKey.currentContext!,
                                                "/home",
                                                (route) => false,
                                              );
                                            }
                                          }
                                        },
                                        title: Strings.sign_in,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            DefaultText(txt: "or", color: Theme.of(context).colorScheme.tertiary,size: 16,),

                            SizedBox(height: 10),

                            DefaultButton(
                              backgroundColor: Theme.of(context).colorScheme.onPrimary,
                              onTap: () {
                                userViewModel.changeUserExist("exist");
                                Navigator.pushReplacementNamed(
                                  context,
                                  '/sign_up',
                                );
                              },
                              title: Strings.create_account,
                              margin: EdgeInsets.all(0),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          if (userViewModel.isLoading) Loader(),
        ],
      ),
    );
  }
}
