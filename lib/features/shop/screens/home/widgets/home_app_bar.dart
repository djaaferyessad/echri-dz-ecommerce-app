import 'package:flutter/material.dart';

import '../../../../../common/appbar/appbar.dart';
import '../../../../../common/productcart/shopingcountercart.dart';
import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/text_strings.dart';


class EHomeAppBar extends StatelessWidget {
  const EHomeAppBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return EAppBarCustom(
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(ETexts.hometitle , style: Theme.of(context).textTheme.labelMedium!.apply(color: Colors.white),) ,
          Text(ETexts.homesubtitle , style: Theme.of(context).textTheme.headlineSmall!.apply(color: Colors.white),) ,
        ],
      ),
      action: [
        EShopingCartIcon(iconColor: EColors.textwhite,)
      ],
    );
  }
}