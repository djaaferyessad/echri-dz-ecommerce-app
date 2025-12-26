import 'package:ecommerseapp/utils/constants/colors.dart';
import 'package:ecommerseapp/utils/constants/sizes.dart';
import 'package:ecommerseapp/utils/devices/device_utilities.dart';
import 'package:ecommerseapp/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class ESearchBar extends StatelessWidget {
  const ESearchBar({
    super.key,
    this.showBackground = true,
    this.showBorder = false,
    this.icon = Iconsax.search_normal,
    required this.text,
  });

  final bool showBackground;
  final bool showBorder;
  final IconData? icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final isDark = EHelperFunctions.isDarkMode(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: ESizes.defaultSpace),
      child: Container(
        padding: EdgeInsets.all(ESizes.sm),
        width: EDeviceUtils.getScreenWidth(),
        decoration: BoxDecoration(
          color: showBackground
              ? isDark
                    ? EColors.dark
                    : EColors.light
              : Colors.transparent,
          borderRadius: BorderRadius.circular(ESizes.borderRadiusLg),
          border: showBorder
              ? Border.all(color: EColors.darkGrey)
              : Border.all(color: Colors.transparent),
        ),
        child: Row(
          children: [
            Icon(icon, color: EColors.darkGrey),
            SizedBox(width: ESizes.spaceBtwItems),
            Text(text, style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }
}