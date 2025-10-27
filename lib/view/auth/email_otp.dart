import 'package:errorfx/utils/consts/const_vars.dart';
import 'package:errorfx/utils/defaults/background_image.dart';
import 'package:errorfx/utils/defaults/default_app_bar.dart';
import 'package:errorfx/utils/defaults/loader.dart';
import 'package:errorfx/utils/defaults/pop_message.dart';
import 'package:errorfx/utils/helpers/navigation.dart';
import 'package:errorfx/view_model/user_v_m.dart';
import 'package:flutter/material.dart';
import 'package:otp_text_field/otp_field.dart';
import 'package:otp_text_field/otp_field_style.dart';
import 'package:otp_text_field/style.dart';
import 'package:provider/provider.dart';

class EmailOtp extends StatelessWidget {
  const EmailOtp({super.key});

  @override
  Widget build(BuildContext context) {
    final userViewModel = Provider.of<UserViewModel>(context);

    return Scaffold(
      body: Stack(
        children: [
          const BackgroundImage(),
          DefaultAppBar(
            title: "Verify OTP",
            titleColor: Colors.black,
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // description & otp fields
                  Column(
                    children: [
                      const SizedBox(height: 100),
                      // description
                      Text(
                        "We have sent a verification code to your email, check your inbox.",
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 16.0,
                          color: Colors.black,
                        ),
                      ),

                      const SizedBox(height: 80),

                      Directionality(
                        textDirection: TextDirection.ltr,
                        child: OTPTextField(
                          length: 6,
                          width: MediaQuery.of(context).size.width,
                          fieldWidth: 40,
                          style: const TextStyle(fontSize: 17, color: Colors.black),
                          textFieldAlignment: MainAxisAlignment.spaceAround,
                          fieldStyle: FieldStyle.underline,
                          otpFieldStyle: OtpFieldStyle(
                            enabledBorderColor: Theme.of(context)
                                .colorScheme
                                .tertiary
                                .withAlpha(Constants.OPACITY_05),
                          ),
                          onChanged: (value) {},
                          onCompleted: (verificationCode) {
                            userViewModel
                                .verifyOtp(verificationCode, userViewModel.user!.token)
                                .then(
                              (onValue) {
                                if (onValue == "verified") {
                                  navigatorKey.currentState!.pushNamed(
                                    "/create_password",
                                  );
                                } else if (onValue == "signed_up") {
                                  navigatorKey.currentState!.pushNamed(
                                    "/home",
                                  );
                                } else {
                                  PopupMessage.showFeedBackMessage(
                                    navigatorKey.currentContext!,
                                    "Wrong OTP",
                                    false,
                                  );
                                }
                              },
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          if (userViewModel.isLoading) const Loader(),
        ],
      ),
    );
  }
}
