import 'package:errorfx/controller/nav_bar_controller.dart';
import 'package:errorfx/utils/consts/localization.dart';
import 'package:errorfx/utils/defaults/default_app_bar.dart';
import 'package:errorfx/utils/defaults/default_button.dart';
import 'package:errorfx/utils/defaults/default_form_field.dart';
import 'package:errorfx/utils/defaults/default_text.dart';
import 'package:errorfx/utils/defaults/loader.dart';
import 'package:errorfx/utils/defaults/pop_message.dart';
import 'package:errorfx/utils/helpers/navigation.dart';
import 'package:errorfx/view_model/user_v_m.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class DeleteAccount extends StatelessWidget {
  DeleteAccount({super.key});

  final TextEditingController _passwordController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    final userViewModel = Provider.of<UserViewModel>(context);

    return Stack(
      children: [
        Scaffold(
          body: Stack(
            children: [
              DefaultAppBar(title: ''),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: Form(
                    key: formKey,
                    child: Center(
                      child: ListView(
                        shrinkWrap: true,
                        children: [
                          // password txt
                          DefaultText(
                            txt: Strings.delete_account,
                            size: 28,
                            color: Colors.red.shade300,
                            font: true,
                            logo: false,
                            bold: false,
                          ),

                          const SizedBox(height: 30),

                          // password field
                          DefaultFormField(
                            validation: (value) {
                              if (value == null || value.isEmpty) {
                                return Strings.field_required;
                              } else if (value.length < 6) {
                                return Strings.password_validation;
                              } else {
                                return null;
                              }
                            },
                            backColor: Theme.of(context).colorScheme.onPrimary,
                            labelValue: Strings.password,
                            iconData: Icons.key,
                            hide: context.watch<UserViewModel>().obscureText,
                            controller: _passwordController, isPasswordField: true,
                            isAuthentication: true,
                          ),

                          const SizedBox(height: 50),

                          // create password btn
                          Consumer<NavBarController>( builder: (context, navBar, child) =>
                              DefaultButton(onTap: () {
                              if (formKey.currentState!.validate()) {
                                userViewModel.deleteAccount(userViewModel.user!, _passwordController.text).then((onValue) async {
                                  navBar.setCurrentPage(0);

                                  if(context.mounted){
                                    if(onValue == "deleted"){
                                      await userViewModel.logout().then((onValue){
                                        navigatorKey.currentState!.pushNamedAndRemoveUntil("/sign_in", (route) => false,);
                                        PopupMessage.showFeedBackMessage(navigatorKey.currentContext!, Strings.account_deleted, true);
                                      });

                                      //update credentials of user offline database with the new password
                                      userViewModel.user!.password =_passwordController.text;

                                    } else if (onValue == "not_deleted" && userViewModel.isActive){

                                      //show feedback
                                      PopupMessage.showFeedBackMessage(navigatorKey.currentContext!, Strings.account_not_deleted, false);
                                    }
                                  }
                                });
                              }
                              else {
                              }
                            }, title: Strings.confirm, margin: EdgeInsets.symmetric(vertical: 0)),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        if (userViewModel.isLoading)
          const Loader(),
      ],
    );
  }
}
