import 'package:flutter/material.dart';

import '../../../../utils/constants/colors.dart';
import '../curvedEdges/curved_edge_widget.dart';
import 'container_circular.dart';

class EPrimaryHeaderContainer extends StatelessWidget {
  const EPrimaryHeaderContainer({
    super.key, required this.child,
  });
  final Widget child ;
  @override
  Widget build(BuildContext context) {
    return ECurvededgewidget( child:
    Container(
      color: EColors.primary.withOpacity(0.95),
      padding: const EdgeInsets.all(0),
      child: SizedBox(
        height: 400,
        child: Stack(
            children: [
              Positioned( top: -150 ,right: -250, child: EContainer_Circuler(backgroundColor: EColors.textwhite.withOpacity(0.1),)),
              Positioned(top: 100 , right:-300 , child: EContainer_Circuler(backgroundColor: EColors.textwhite.withOpacity(0.1),)),
              child ,
            ]
        ),
      ),
    ),
    );
  }
}