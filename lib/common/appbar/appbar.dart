import 'package:ecommerseapp/utils/constants/sizes.dart';
import 'package:flutter/material.dart' ;
import 'package:get/get.dart' ;
import 'package:iconsax/iconsax.dart';

class EAppBarCustom extends StatelessWidget implements PreferredSizeWidget {
  const EAppBarCustom(
      {
        super.key ,
        this.showArrow = false ,
        this.icon  ,
        this.title ,
        this.action ,
        this.onpressed ,

      }
      );

  final bool showArrow ;
  final IconData? icon ;
  final VoidCallback? onpressed ;
  final Widget? title ;
  final List<Widget>? action ;

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: EdgeInsets.symmetric(horizontal: ESizes.md),
        child: AppBar(
          automaticallyImplyLeading: false,
          leading: showArrow ? IconButton(onPressed: () => Get.back(), icon:Icon(Iconsax.arrow_left)) :  icon == null ? null : IconButton(onPressed: onpressed, icon: Icon(icon)),
          title: title,
          actions: action,
        ),
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => throw UnimplementedError();
}
