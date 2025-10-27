import 'package:errorfx/view_model/user_v_m.dart';
import 'package:errorfx/controller/nav_bar_controller.dart';
import 'package:errorfx/utils/consts/localization.dart';
import 'package:errorfx/utils/defaults/background_image.dart';
import 'package:errorfx/utils/defaults/default_button.dart';
import 'package:errorfx/utils/defaults/default_form_field.dart';
import 'package:errorfx/utils/defaults/loader.dart';
import 'package:errorfx/utils/helpers/navigation.dart';
import 'package:errorfx/view_model/user_v_m.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:provider/provider.dart';

class SignUp extends StatelessWidget {
  SignUp({super.key});
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final userViewModel = Provider.of<UserViewModel>(context);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          BackgroundImage(color: Theme.of(context).colorScheme.surface),
          SafeArea(
            child: Form(
              key: _formKey,
              child: Center(
                child: ListView(
                  shrinkWrap: true,
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.only(left: 20, top: 15, right: 20, bottom: 15),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          // Image.asset("assets/images/logo.png", height: 200, width: 200),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                "Sign Up",
                                overflow: TextOverflow.ellipsis,
                                textAlign: TextAlign.left,
                                style: TextStyle(
                                  fontSize: 22,
                                  color: Theme.of(context).colorScheme.tertiary,
                                ),
                              ),
                            ],
                          ),
                          Container(
                            width: 386.00,
                            margin: const EdgeInsets.only(top: 22, right: 1),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                //name
                                DefaultFormField(
                                  controller: _nameController,
                                  iconData: Iconsax.frame,
                                  labelValue: "Name",
                                  hide: false,
                                  isPasswordField: false,
                                  validation: (value) {
                                    if (value == null || value.isEmpty) {
                                      return "This field is required";
                                    } else {
                                      return null;
                                    }
                                  },
                                  isAuthentication: true,
                                ),
                                const SizedBox(height: 10),

                                //email
                                DefaultFormField(
                                  controller: _emailController,
                                  iconData: Iconsax.sms,
                                  labelValue: "Email",
                                  hide: false,
                                  isPasswordField: false,
                                  validation: (value) {
                                    final RegExp emailRegex = RegExp(
                                      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
                                    );

                                    if (value == null || value.isEmpty) {
                                      return "This field is required";
                                    } else if (!emailRegex.hasMatch(value)) {
                                      return "not valid email format";
                                    } else {
                                      return null;
                                    }
                                  },
                                  isAuthentication: true,
                                ),
                                const SizedBox(height: 10),

                                //password
                                DefaultFormField(
                                  controller: _passwordController,
                                  iconData: Iconsax.key,
                                  labelValue: "Password",
                                  hide: userViewModel.obscureText,
                                  isPasswordField: true,
                                  isAuthentication: true,
                                  validation: (value) {
                                    if (value == null || value.isEmpty) {
                                      return "This field is required";
                                    } else if (value.length < 6) {
                                      return Strings.password_validation;
                                    } else {
                                      return null;
                                    }
                                  },
                                ),
                                const SizedBox(height: 10),

                                //confirm
                                DefaultFormField(
                                  controller: _confirmController,
                                  iconData: Iconsax.key,
                                  labelValue: "${Strings.confirm} ${Strings.password}",
                                  hide: userViewModel.obscureText,
                                  isPasswordField: true,
                                  isAuthentication: true,
                                  validation: (value) {
                                    if (value == null || value.isEmpty) {
                                      return Strings.field_required;
                                    } else if (value.length < 6) {
                                      return Strings.password_validation;
                                    } else {
                                      return null;
                                    }
                                  },
                                ),
                                const SizedBox(height: 20),
                              ],
                            ),
                          ),
                          Consumer<NavBarController>(
                            builder: (context,navBar, child) => DefaultButton(
                              onTap: () {
                                if (_formKey.currentState!.validate()) {
                                  debugPrint("signing up with: ${_emailController.text}");

                                  userViewModel
                                      .signUp(
                                        _nameController.text,
                                        _emailController.text,
                                        _passwordController.text
                                      )
                                      .then((onValue) {
                                        if (onValue == "signed_up") {
                                          navBar.setCurrentPage(0);
                                          navigatorKey.currentState!.pushNamed('/email_otp');
                                        }
                                      });
                                }
                              },
                              title: Strings.sign_up,
                              margin: EdgeInsets.symmetric(vertical: 15),
                            ),
                          ),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "${Strings.have_account} ",
                                style: const TextStyle(
                                  color: Colors.grey,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  height: (1.08),
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  Navigator.pushReplacementNamed(context, '/sign_in');
                                },
                                child: Text(
                                  Strings.sign_in,
                                  style: TextStyle(
                                    color: Theme.of(context).colorScheme.tertiary,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (userViewModel.isLoading) const Loader(),
        ],
      ),
    );
  }
}
