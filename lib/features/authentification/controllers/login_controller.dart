
import 'package:ecommerseapp/data/services/auth_service.dart';
import 'package:ecommerseapp/navigation_menu.dart';
import 'package:ecommerseapp/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';

class LoginController extends ChangeNotifier {

  final email = TextEditingController();
  final password = TextEditingController();
  final storage = FlutterSecureStorage();
  final formkey = GlobalKey<FormState>();

  Future<void> login() async {
    if (!formkey.currentState!.validate()) return;

    print(" email password : ${email.text} , ${password.text}");
    AuthService().deleteToken();
    final resault = await AuthService().login(
      email: email.text,
      password: password.text,
    );
    if (resault != null) {
      EHelperFunctions.showSnackBar("Login Successfully");
      Get.to(NavigationMenu());
    } else {
      EHelperFunctions.showSnackBar("Credentials are wrong");
    }
  }
}
