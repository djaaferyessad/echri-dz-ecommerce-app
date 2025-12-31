import 'package:ecommerseapp/data/services/auth_service.dart';
import 'package:ecommerseapp/features/authentification/screens/onboarding/onborading.dart';
import 'package:ecommerseapp/features/shop/screens/home/home.dart';
import 'package:ecommerseapp/utils/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    AuthService().readToken;
    return GetMaterialApp(
      themeMode: ThemeMode.system,
      theme: EchriTheme.lightTheme,
      darkTheme: EchriTheme.darkTheme,
      home: OnBoardingView(),
    );
  }
}
