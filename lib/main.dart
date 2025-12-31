import 'package:ecommerseapp/verfication_handler.dart';
import 'package:flutter/material.dart';

import 'app.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  LinkHandler.init();

  runApp(const App());
}
