import 'package:flutter/material.dart' ;

import 'curvededge.dart';

class ECurvededgewidget extends StatelessWidget {
  const ECurvededgewidget({
    super.key,
    this.child ,
  });
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: ECurvedEdge(),
      child: child ,
    );
  }
}