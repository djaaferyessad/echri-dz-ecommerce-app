import 'package:ecommerseapp/common/widgets/custom_shape/containers/search_bar.dart';
import 'package:ecommerseapp/common/widgets/texts/headline_section.dart';
import 'package:ecommerseapp/features/shop/screens/home/widgets/home_app_bar.dart';
import 'package:ecommerseapp/utils/constants/colors.dart';
import 'package:ecommerseapp/utils/constants/sizes.dart';
import 'package:ecommerseapp/utils/constants/text_strings.dart';
import 'package:ecommerseapp/utils/devices/device_utilities.dart';
import 'package:ecommerseapp/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../common/widgets/custom_shape/containers/container_header_primary.dart';

class HomeShopView extends StatelessWidget {
  const HomeShopView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            EPrimaryHeaderContainer(
              // app bar
              child: Column(
                children: [
                  // home app bar
                  const EHomeAppBar(),

                  const SizedBox(height: ESizes.spaceBtwSections),

                  // search bar
                  const ESearchBar(text: ETexts.searchBarTitle),
                  SizedBox(height: ESizes.defaultSpace),
                  // scroll
                  Padding(
                    padding: const EdgeInsets.only(left: ESizes.defaultSpace),
                    child: Column(
                      children: [
                        ESectionHeading(
                          text: "Popular Categories",
                          showButton: false,
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              // categories
            ),
          ],
        ),
      ),
    );
  }
}
