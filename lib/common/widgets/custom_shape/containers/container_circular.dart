import 'package:flutter/material.dart' ;

import '../../../../utils/constants/colors.dart';

class EContainer_Circuler extends StatelessWidget {
  const EContainer_Circuler({
    super.key,
    this.height = 400 ,
    this.width = 400 ,
    this.backgroundColor = EColors.textwhite  ,
    this.padding = 0 ,
    this.borderraduis = 400 ,
    this.child
  });

  final int height  ;
  final int width ;
  final Widget? child ;
  final Color backgroundColor ;
  final double padding ;
  final int borderraduis ;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(padding),
      height: 400,
      width: 400,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(400) ,
        color: EColors.textwhite.withOpacity(0.1),
      ),
      child: child,
    );
  }
}