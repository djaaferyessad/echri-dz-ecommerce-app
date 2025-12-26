import 'package:ecommerseapp/common/styles/spacing_styles.dart';
import 'package:ecommerseapp/utils/constants/sizes.dart';
import 'package:ecommerseapp/utils/constants/text_strings.dart';
import 'package:ecommerseapp/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';

class Sucessscreentest extends StatelessWidget {
  const Sucessscreentest({
    super.key,
    required this.image,
    required this.subtext,
    required this.text,
    required this.onPressed,
  });
  final String image, text, subtext;

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: ESpacingStyle.paddingwithappbarheight * 2,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image(
                image: AssetImage(image),
                width: EHelperFunctions.screenWidth() * 0.6,
              ),
              SizedBox(height: ESizes.spaceBtwSections),
              Text(
                text,
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: ESizes.spaceBtwItems),
              Text(
                subtext,
                style: Theme.of(context).textTheme.labelMedium,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: ESizes.spaceBtwSections),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: onPressed,
                  child: Text(ETexts.continued),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
