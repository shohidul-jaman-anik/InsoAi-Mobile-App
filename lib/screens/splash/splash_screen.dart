import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:inso_ai/utils/di.dart' as di;
import 'package:shared_preferences/shared_preferences.dart';

import '../../theme/theme_controller.dart';
import '../auth/controller/auth_controller.dart';

class SplashScreen extends StatefulWidget {
  final SharedPreferences prefs;

  const SplashScreen({super.key, required this.prefs});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    di.init();
    _middleware();
    super.initState();
  }

  _middleware() {
    Future.delayed(
      const Duration(seconds: 2),
      () {
        Get.find<AuthController>().checkLogin(widget.prefs);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        init: ThemeController(),
        builder: (controller) {
          var isDark = widget.prefs.getInt('theme') == 1;
          if (kDebugMode) {
            print("controller.currentTheme == darkTheme");
          }
          if (kDebugMode) {
            print(controller.currentTheme == darkTheme);
          }
          return Scaffold(
            body: Container(
              color: isDark ? Colors.black : Colors.white,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Image.asset(
                      'assets/images/vector_white_logo.png',
                      height: 55.h,
                      color: isDark ? Colors.white : null,
                    ),
                  ],
                ),
              ),
            ),
          );
        });
  }
}
