import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../utils/constants/colors.dart';

class EShopingCartIcon extends StatelessWidget {
  const EShopingCartIcon(
      {
        super.key,
        required this.iconColor ,
      }
      );
  final Color? iconColor ;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        IconButton(onPressed: () {} , icon: Icon(Iconsax.shopping_bag , color: iconColor,)) ,
        Positioned(
          right: 0,
          child: Container(
            height: 18,
            width: 18,
            decoration: BoxDecoration(
              color: EColors.black ,
              borderRadius: BorderRadius.circular(100) ,
            ),
            child: Center(child: Text('2' , style: Theme.of(context).textTheme.labelLarge!.apply(color: EColors.white , fontSizeFactor: 0.8),)),
          ),
        )
      ],
    );
  }
}
