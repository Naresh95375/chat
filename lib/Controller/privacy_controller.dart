// controllers/privacy_controller.dart
import 'package:get/get.dart';

class PrivacyController extends GetxController {
  // Privacy Settings
  var stealthMode = false.obs;
  var accountSafety = false.obs;
  var inThreadMediaControl = false.obs;

  // Profile Control
  var hideGender = false.obs;
  var hideAge = false.obs;
  var hideLocation = false.obs;
  var hideSexuality = false.obs;
}
