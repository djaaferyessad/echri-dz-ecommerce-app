import 'package:ecommerseapp/data/services/auth_service.dart';
import 'package:ecommerseapp/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';

class SignupController extends ChangeNotifier {
  bool isLoading = false;
  bool isPressed = false;

  final formkey = GlobalKey<FormState>();
  final firstName = TextEditingController();
  final lastName = TextEditingController();
  final username = TextEditingController();
  final email = TextEditingController();
  final phoneNumber = TextEditingController();
  final password = TextEditingController();

  bool get pressed => isPressed;

  void handlePress() {
    isPressed = !isPressed;
  }

  Future<String?> register() async {
    if (!formkey.currentState!.validate()) {
      return null;
    }
    isLoading = true;
    String? respond;
    respond = await AuthService().register(
      email: email.text,
      firstName: firstName.text,
      lastName: lastName.text,
      password: password.text,
      phoneNumber: phoneNumber.text,
      username: username.text,
    );
    if (respond != null) {
      EHelperFunctions.showSnackBar("Registered Successfully");
      isLoading = false;
      notifyListeners();
      return "ok";
    } else {
      EHelperFunctions.showSnackBar("Somthing went wrong ");
    }
    isLoading = false;
    notifyListeners();
    return null;
  }

  void disposes() {
    firstName.dispose();
    lastName.dispose();
    phoneNumber.dispose();
    email.dispose();
    password.dispose();
  }
}
