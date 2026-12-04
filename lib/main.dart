import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nimbus/constants/app_routes.dart';
import 'package:nimbus/controller/auth_controller.dart';
import 'package:nimbus/controller/theme_controller.dart';
import 'package:nimbus/utils/app_model.dart';
import 'package:nimbus/view/dashboard_screen.dart';
import 'package:nimbus/view/home_screen.dart';
import 'package:nimbus/view/login_screen.dart';
import 'package:nimbus/view/profile_screen.dart';
import 'package:nimbus/view/signup_screen.dart';
import 'package:nimbus/view/splash_screen.dart';

import 'app/app_theme.dart';
import 'constants/app_colors.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  AppModel appModel = Get.put(AppModel(), permanent: true);
  Get.put(AuthController());
  Get.put(ThemeController(), permanent: true);
  appModel.initPref();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      theme: AppTheme.lightTheme(),
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.dark,
      getPages: [
        GetPage(
          name: AppRoutes.splashRoute,
          page: () => ProfileScreen(),
          transition: Transition.fadeIn,
        ),

        GetPage(
          name: AppRoutes.loginRoute,
          page: () => LoginScreen(),
          transition: Transition.fadeIn,
        ),

        GetPage(
          name: AppRoutes.registerRoute,
          page: () => SignupScreen(),
          transition: Transition.rightToLeft,
        ),

        GetPage(
          name: AppRoutes.bottomNavRoute,
          page: () {
            final argument = Get.arguments;
            return DashboardScreen(user: argument['user']);
          },
          transition: Transition.fadeIn,
        ),
      ],
    );
  }
}
