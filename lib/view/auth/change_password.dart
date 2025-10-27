// import 'package:code/utils/defaults/default_app_bar.dart';
// import 'package:code/utils/defaults/default_button.dart';
// import 'package:code/utils/defaults/default_form_field.dart';
// import 'package:code/utils/defaults/default_text.dart';
// import 'package:code/utils/defaults/loader.dart';
// import 'package:code/utils/defaults/pop_message.dart';
// import 'package:code/utils/helpers/secure_storage.dart';
// import 'package:code/view_model/user_v_m.dart';
// import 'package:errorfx/utils/defaults/default_app_bar.dart';
// import 'package:errorfx/utils/defaults/default_text.dart';
// import 'package:errorfx/view_model/user_v_m.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
//
// class ChangePassword extends StatelessWidget {
//   ChangePassword({super.key});
//
//   final TextEditingController _oldPasswordController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();
//   final TextEditingController _confirmPasswordController = TextEditingController();
//
//   final GlobalKey<FormState> formKey = GlobalKey();
//
//   @override
//   Widget build(BuildContext context) {
//     final userViewModel = Provider.of<UserViewModel>(context);
//
//     return Stack(
//       children: [
//         Scaffold(
//           backgroundColor: Theme.of(context).colorScheme.surfaceTint,
//           body: Stack(
//             children: [
//               DefaultAppBar(title: ""),
//               SafeArea(
//                 child: Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 15),
//                   child: Form(
//                     key: formKey,
//                     child: Center(
//                       child: ListView(
//                         shrinkWrap: true,
//                         children: [
//                           // create password txt
//                           DefaultText(
//                             txt: "Change Password",
//                             size: 28,
//                             font: true,
//                             logo: false,
//                             bold: false,
//                           ),
//
//                           const SizedBox(height: 30),
//
//                           // password field
//                           DefaultFormField(
//                             validation: (value) {
//                               if (value == null || value.isEmpty) {
//                                 return "Kindly fill your old password";
//                               } else if (value.length < 6) {
//                                 return "your password should be at least 6 characters";
//                               } else {
//                                 return null;
//                               }
//                             },
//                             backColor: Theme.of(context).colorScheme.onPrimary,
//                             labelValue: "Old password",
//                             iconData: Icons.key,
//                             hide: context.watch<UserViewModel>().obscureText,
//                             controller: _oldPasswordController,
//                             isPasswordField: true,
//                             isAuthentication: false,
//                           ),
//                           const SizedBox(height: 20),
//
//                           // password field
//                           DefaultFormField(
//                             validation: (value) {
//                               if (value == null || value.isEmpty) {
//                                 return "Kindly fill your new password";
//                               } else if (value.length < 6) {
//                                 return "your password should be at least 6 characters";
//                               } else {
//                                 return null;
//                               }
//                             },
//                             backColor: Theme.of(context).colorScheme.onPrimary,
//                             labelValue: "New password",
//                             iconData: Icons.key,
//                             hide: context.watch<UserViewModel>().obscureText,
//                             controller: _passwordController, isPasswordField: true,
//                             isAuthentication: false,
//                           ),
//
//                           const SizedBox(height: 20),
//
//                           // confirm password field
//                           DefaultFormField(
//                             isAuthentication: false,
//                             validation: (value) {
//                               if (value == null || value.isEmpty) {
//                                 return "Kindly type your password again";
//                               }
//                               else if (value != _passwordController.text) {
//                                 return "your password doesn't match";
//                               }  else {
//                                 return null;
//                               }
//                             },
//                             backColor: Theme.of(context).colorScheme.onPrimary,
//                             labelValue: 'Confirm new password',
//                             isPasswordField: true,
//                             iconData: Icons.key,
//                             hide: context.watch<UserViewModel>().obscureText,
//                             controller: _confirmPasswordController,
//                           ),
//                           const SizedBox(height: 50),
//
//                           // create password btn
//                           DefaultButton(
//                             onTap: () {
//                               if (formKey.currentState!.validate()) {
//                                 userViewModel.changePassword(_oldPasswordController.text, _passwordController.text).then((onValue) async {
//                                   if(context.mounted){
//                                     if(onValue == "changed"){
//
//                                       Navigator.pop(context);
//                                       Navigator.pop(context);
//
//                                       //update credentials of user offline database with the new password
//                                       userViewModel.user!.password =_passwordController.text;
//                                       await SecureStorage.write("password", _passwordController.text);
//
//                                       PopupMessage.showFeedBackMessage(context, "Password changed successfully", true);
//                                     } else if (onValue == "not_changed" && userViewModel.isActive){
//                                       Navigator.pop(context);
//                                       Navigator.pop(context);
//
//                                       //show feedback
//                                       PopupMessage.showFeedBackMessage(context, "Couldn't change your password", false);
//                                     }
//                                   }
//                                 });
//                               }
//                               else {
//                               }
//                             },
//                             title: "Confirm",
//                             margin: EdgeInsets.symmetric(vertical: 15),
//                           )
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//         if (userViewModel.isLoading)
//           const Loader(),
//       ],
//     );
//   }
// }