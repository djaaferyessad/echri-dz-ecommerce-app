import 'package:ecommerseapp/features/authentification/controllers/signup_controller.dart';
import 'package:ecommerseapp/features/authentification/screens/login/login.dart';
import 'package:ecommerseapp/features/authentification/screens/signup/verfieemail_test.dart';
import 'package:ecommerseapp/features/authentification/screens/signup/verifie_email.dart';
import 'package:ecommerseapp/utils/validators/validators.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:provider/provider.dart';

import '../../../../../common/widgets/login_signup/textformfield.dart';
import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/constants/text_strings.dart';

// ignore: must_be_immutable
class SignUpForm extends StatefulWidget {
  SignUpForm({super.key, required this.isDark});

  final dynamic isDark;

  @override
  State<SignUpForm> createState() => _SignUpFormState();
}

class _SignUpFormState extends State<SignUpForm> {
  bool isPressed = false;

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<SignupController>();
    return Form(
      key: controller.formkey,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: ESizes.spaceBtwSections),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: ETextFormFieldLoginSignup(
                    controller: controller.firstName,
                    validator: EValidator.validateTextField,
                    icon: Icon(Iconsax.user),
                    text: ETexts.username,
                  ),
                ),
                SizedBox(width: ESizes.spaceBtwInputFields),
                Flexible(
                  child: ETextFormFieldLoginSignup(
                    controller: controller.lastName,
                    validator: EValidator.validateTextField,
                    icon: Icon(Iconsax.user),
                    text: ETexts.lastname,
                  ),
                ),
              ],
            ),
            SizedBox(height: ESizes.spaceBtwInputFields),
            ETextFormFieldLoginSignup(
              controller: controller.username,
              validator: EValidator.validateTextField,
              icon: Icon(Iconsax.user_edit),
              text: ETexts.username,
            ),
            SizedBox(height: ESizes.spaceBtwInputFields),
            ETextFormFieldLoginSignup(
              controller: controller.email,
              validator: EValidator.validateEmail,
              icon: Icon(Iconsax.direct),
              text: ETexts.email,
            ),
            SizedBox(height: ESizes.spaceBtwInputFields),
            ETextFormFieldLoginSignup(
              validator: EValidator.validatePhoneNumber,
              controller: controller.phoneNumber,
              icon: Icon(Iconsax.call),
              text: ETexts.phoneNo,
            ),
            SizedBox(height: ESizes.spaceBtwInputFields),
            TextFormField(
              obscureText: !controller.pressed,
              validator: EValidator.validatePassword,
              controller: controller.password,
              decoration: InputDecoration(
                prefixIcon: Icon(Iconsax.password_check),
                suffixIcon: IconButton(
                  onPressed: () {
                    controller.handlePress();
                    // ignore: invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member
                    controller.notifyListeners();
                  },
                  icon: controller.pressed
                      ? Icon(Iconsax.eye)
                      : Icon(Iconsax.eye_slash),
                ),
                labelText: ETexts.password,
              ),
            ),
            SizedBox(height: ESizes.spaceBtwItems),
            Row(
              children: [
                Checkbox(
                  value: true,
                  onChanged: (value) {},
                  activeColor: EColors.primary,
                ),
                Expanded(
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: '${ETexts.iAgreeTo} ',
                          style: Theme.of(context).textTheme.bodySmall!,
                        ),
                        TextSpan(
                          text: '${ETexts.privacyPolicy} ',
                          style: Theme.of(context).textTheme.bodyMedium!.apply(
                            color: widget.isDark
                                ? EColors.white
                                : EColors.primary,
                            decorationColor: widget.isDark
                                ? EColors.white
                                : EColors.primary,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                        TextSpan(
                          text: 'and ',
                          style: Theme.of(context).textTheme.bodySmall!,
                        ),
                        TextSpan(
                          text: '${ETexts.termsofuse} ',
                          style: Theme.of(context).textTheme.bodyMedium!.apply(
                            color: widget.isDark
                                ? EColors.white
                                : EColors.primary,
                            decorationColor: widget.isDark
                                ? EColors.white
                                : EColors.primary,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: ESizes.spaceBtwItems),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: controller.isLoading
                    ? null
                    : () async {
                        final answer = await controller.register();
                        if (answer != null) {
                          Get.offAll(VerifieEmailView());
                        }
                      },
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                child: controller.isLoading
                    ? const Center(
                        child: CircularProgressIndicator(
                          backgroundColor: Colors.red,
                        ),
                      )
                    : Text(ETexts.createAccount),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
