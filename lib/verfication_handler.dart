import 'package:app_links/app_links.dart';
import 'package:ecommerseapp/common/successScreen/success_screen.dart';
import 'package:ecommerseapp/features/authentification/screens/login/login.dart';
import 'package:ecommerseapp/utils/constants/images.dart';
import 'package:ecommerseapp/utils/constants/text_strings.dart';
import 'package:get/get.dart';

class LinkHandler {
  static final AppLinks _appLinks = AppLinks();

  static void init() async {
    // 1️⃣ Handle links that opened the app from cold start
    try {
      final Uri? initialUri = await _appLinks.getInitialAppLink();
      if (initialUri != null) {
        _handleUri(initialUri);
      }
    } catch (e) {
      print("Failed to get initial app link: $e");
    }

    // 2️⃣ Handle links while the app is running
    _appLinks.uriLinkStream.listen((uri) {
      if (uri != null) _handleUri(uri);
    });
  }

  static void _handleUri(Uri uri) {
    if (uri.scheme == 'echridz' && uri.host == 'verify-email') {
      final token = uri.pathSegments.last;
      _verifyEmail(token);
    }
  }

  static Future<void> _verifyEmail(String token) async {
    // Call backend if needed
    Get.offAll(
      () => SuccessScreen(
        text: ETexts.accountcreatedsuccessfully,
        subtext: ETexts.subtitleofaccountcreatedsuccefully,
        image: EImages.verficationemailcompleted,
        onPressed: () {
          Get.offAll(() => LoginPage());
        },
      ),
    );
  }
}
