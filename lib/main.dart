import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:inso_ai/screens/Chat/controller/agents_controller.dart';
import 'package:inso_ai/screens/Chat/controller/chat_controller.dart';
import 'package:inso_ai/screens/history/controller/history_controller.dart';
import 'package:inso_ai/screens/splash/splash_screen.dart';
import 'package:inso_ai/theme/theme_controller.dart';
import 'package:inso_ai/utils/di.dart' as di;
import 'package:inso_ai/utils/routes.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitDown,
    DeviceOrientation.portraitUp,
  ]);
  SharedPreferences prefs = await SharedPreferences.getInstance();
  Get.put(
      ThemeController()); // Initialize ThemeController before running the app

  final agents =
      Get.put(AgentsController(Get.find(), Get.find()), permanent: true);
  await agents.fetch();
  final history = Get.put(HistoryController(), permanent: true);
  final chat = Get.put(ChatController(), permanent: true);
  agents.addCallback(history);
  agents.addCallback(chat);
  runApp(MyApp(prefs: prefs));
}

class MyApp extends StatelessWidget {
  final SharedPreferences prefs;

  const MyApp({super.key, required this.prefs});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    var contr = Get.put(ThemeController());
    contr.toggleTheme(prefs.getInt('theme') ?? 0);
    return ScreenUtilInit(
      minTextAdapt: true,
      designSize: const Size(390, 850),
      splitScreenMode: true,
      builder: (_, child) {
        return Obx(() {
          return GetMaterialApp(
            debugShowCheckedModeBanner: false,
            initialRoute: RouteName.onboard,
            getPages: AppRoutes.routes,
            title: 'INSO A.I.',
            theme: contr.currentTheme,
            home: SplashScreen(),
          );
        });
      },
    );
  }
}
