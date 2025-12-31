import 'package:ecommerseapp/common/widgets/login_signup/login_divider.dart';
import 'package:ecommerseapp/common/widgets/login_signup/login_social.dart';
import 'package:ecommerseapp/features/authentification/controllers/signup_controller.dart';
import 'package:ecommerseapp/features/authentification/screens/signup/widgets/signupform.dart';
import 'package:ecommerseapp/utils/constants/sizes.dart';
import 'package:ecommerseapp/utils/constants/text_strings.dart';
import 'package:ecommerseapp/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

class Signupview extends StatefulWidget {
  const Signupview({super.key});

  @override
  State<Signupview> createState() => _SignupviewState();
}

class _SignupviewState extends State<Signupview> {
  @override
  Widget build(BuildContext context) {
    final isDark = EHelperFunctions.isDarkMode(context);
    return ChangeNotifierProvider(
      create: (_) => SignupController(),
      child: Scaffold(
        appBar: AppBar(),
        body: SingleChildScrollView(
          padding: EdgeInsets.all(ESizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                ETexts.signUpTitle,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              SignUpForm(isDark: isDark),
              ELoginDivider(
                isDark: isDark,
                text: ETexts.orSignUpWith.capitalize!,
              ),
              SizedBox(height: ESizes.spaceBtwSections),
              ELoginSocial(),
            ],
          ),
        ),
      ),
    );
  }
}
