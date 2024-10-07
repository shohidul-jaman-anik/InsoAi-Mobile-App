import 'package:get/get.dart';
import 'package:inso_ai/screens/ContactUs/repo/contactus_repo.dart';
import 'package:inso_ai/screens/ForgotPassword/repo/forgotpassword_repo.dart';
import 'package:inso_ai/screens/LeaveFeedback/repo/feedback_repo.dart';
import 'package:inso_ai/screens/model/model_controller.dart';
import 'package:inso_ai/utils/constants.dart';
import 'package:inso_ai/utils/http_client.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../screens/Chat/repo/chat_repo.dart';
import '../screens/auth/controller/auth_controller.dart';
import '../screens/auth/repo/auth_repo.dart';
import '../screens/history/repo/chat_history_repo.dart';

Future<void> init() async {
  // Core
  final sharedPreferences = await SharedPreferences.getInstance();
  Get.lazyPut(() => sharedPreferences);
  Get.lazyPut(
    () => HttpClient(
      appBaseUrl: ApiConstants.baseUrl,
      sharedPreferences: Get.find(),
    ),
  );

  /// [Repository]
  // Auth repo
  Get.lazyPut(
    () => AuthRepo(apiClient: Get.find(), sharedPreferences: Get.find()),
  );
  Get.lazyPut(
    () => ChatRepo(apiClient: Get.find(), sharedPreferences: sharedPreferences),
  );
  Get.lazyPut(
    () => ForgotpasswordRepo(
        apiClient: Get.find(), sharedPreferences: sharedPreferences),
  );
  Get.lazyPut(
    () => ContactUsRepo(
        apiClient: Get.find(), sharedPreferences: sharedPreferences),
  );
  Get.lazyPut(
    () => Chathistoryrepo(
        apiClient: Get.find(), sharedPreferences: sharedPreferences),
  );
  Get.lazyPut(
    () => FeedbackRepo(
        apiClient: Get.find(), sharedPreferences: sharedPreferences),
  );

  //  Partner repo

  // [Controller]
  // Auth controller
  Get.lazyPut(() => AuthController(authRepo: Get.find()));

    Get.lazyPut(() => ModelController(sharedPreferences: Get.find() ));
  //  Partner controller
}
