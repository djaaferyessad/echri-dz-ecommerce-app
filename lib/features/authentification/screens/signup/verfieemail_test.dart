import 'package:ecommerseapp/common/successScreen/sucessscreentest.dart';
import 'package:ecommerseapp/features/authentification/screens/login/login.dart';
import 'package:ecommerseapp/utils/constants/images.dart';
import 'package:ecommerseapp/utils/constants/sizes.dart';
import 'package:ecommerseapp/utils/constants/text_strings.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class VerfieemailTest extends StatelessWidget {
  const VerfieemailTest({super.key});

  @override
  Widget build(BuildContext context) {
    String Email = "emailaddress@gmail.com";
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          Padding(
            padding: EdgeInsetsGeometry.fromLTRB(0, 0, 20, 0),
            child: IconButton(
              onPressed: () {
                Get.off(LoginPage());
              },
              icon: Icon(CupertinoIcons.clear),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(ESizes.defaultSpace),
          child: Column(
            children: [
              Center(
                child: Image(image: AssetImage(EImages.emailsent), height: 350),
              ),

              SizedBox(height: ESizes.spaceBtwSections),
              Text(
                ETexts.verfieemail,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              SizedBox(height: ESizes.spaceBtwItems),
              Text(Email, style: Theme.of(context).textTheme.labelLarge),
              SizedBox(height: ESizes.spaceBtwItems),
              Text(
                ETexts.verifieemailsubtitle,
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: ESizes.spaceBtwSections),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Get.to(
                      Sucessscreentest(
                        image: EImages.verficationemailcompleted,
                        subtext: ETexts.subtitleofaccountcreatedsuccefully,
                        text: ETexts.accountcreatedsuccessfully,
                        onPressed: () {
                          Get.offAll(LoginPage());
                        },
                      ),
                    );
                  },
                  child: Text(ETexts.continued),
                ),
              ),
              SizedBox(height: ESizes.spaceBtwItems),
              TextButton(
                onPressed: () {},
                child: Text(ETexts.resendEmail, style: TextStyle(fontSize: 15)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
