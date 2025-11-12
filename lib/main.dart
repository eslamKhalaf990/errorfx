import 'package:errorfx/service/home_service.dart';
import 'package:errorfx/service/user_services.dart';
import 'package:errorfx/utils/consts/theme.dart';
import 'package:errorfx/utils/helpers/navigation.dart';
import 'package:errorfx/view/auth/email_otp.dart';
import 'package:errorfx/view/auth/forget_password.dart';
import 'package:errorfx/view/auth/sign_in.dart';
import 'package:errorfx/view/auth/sign_up.dart';
import 'package:errorfx/view/home/home.dart';
import 'package:errorfx/view_model/user_v_m.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'controller/nav_bar_controller.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => NavBarController()),
        Provider<UserServices>(create: (_) => UserServices()),
        Provider<HomeService>(create: (_) => HomeService()),

        ChangeNotifierProvider<UserViewModel>(
          create: (context) =>
              UserViewModel(userServices: context.read<UserServices>()),
        ),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ErrorFX',
      theme: Themes.getMode(context),
      debugShowCheckedModeBanner: false,
      navigatorKey: navigatorKey,
      home: SignIn(),
      routes: {
        '/sign_in': (context) => SignIn(),
        '/sign_up': (context) => SignUp(),
        '/home': (context) => PostsTimelinePage(),
        '/forget_password': (context) => ForgetPassword(),
        '/email_otp': (context) => EmailOtp(),
      },
    );
  }
}
