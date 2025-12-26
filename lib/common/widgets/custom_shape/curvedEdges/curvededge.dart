import 'package:flutter/material.dart' ;

class ECurvedEdge extends CustomClipper<Path>
{
  @override
  Path getClip(Size size) {
    var path  = Path() ;
    path.lineTo(0, size.height ) ;

    final firstpoint = Offset(0, size.height - 20 ) ;
    final secondpoint = Offset(30 , size.height - 20) ;
    path.quadraticBezierTo(firstpoint.dx, firstpoint.dy, secondpoint.dx, secondpoint.dy) ;

    final thirdpoint = Offset(0 , size.height - 20)  ;
    final forthpoint = Offset(size.width - 30 , size.height - 20) ;
    path.quadraticBezierTo(thirdpoint.dx, thirdpoint.dy, forthpoint.dx, forthpoint.dy) ;

    final fifthpoint = Offset(size.width, size.height - 20)  ;
    final sixthpoint = Offset(size.width  , size.height ) ;
    path.quadraticBezierTo(fifthpoint.dx, fifthpoint.dy, sixthpoint.dx, sixthpoint.dy) ;

    path.lineTo(size.width , 0) ;
    path.close() ;
    return path ;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    // TODO: implement shouldReclip
    return true ;
  }

}