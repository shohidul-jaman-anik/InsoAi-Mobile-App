import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:inso_ai/screens/Profile/delete_account_controller.dart';

import 'package:inso_ai/screens/home/home_screen.dart';
import 'package:inso_ai/theme/theme_controller.dart';
import 'package:inso_ai/utils/constants.dart';
import 'package:inso_ai/utils/text_styles.dart';
// import 'package:otp_text_field/otp_field.dart';
// import 'package:otp_text_field/otp_field_style.dart';
// import 'package:otp_text_field/style.dart';
import 'package:pinput/pinput.dart';
import 'package:shared_preferences/shared_preferences.dart';

class VerifyDeleteAccount extends StatefulWidget {
final  SharedPreferences pref;

  const VerifyDeleteAccount({super.key, required this.pref});

  @override
  State<VerifyDeleteAccount> createState() => _VerifyDeleteAccountState();
}

class _VerifyDeleteAccountState extends State<VerifyDeleteAccount> {

    DeleteAccountController controller = Get.put(DeleteAccountController());
  Timer? _timer;
  Duration _duration = const Duration(minutes: 5);
  TextEditingController otpController = TextEditingController();
  @override
  void initState() {
    super.initState();
    controller.sendDeleteAccountOTP();
    // startTimer();
  }

  void startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_duration.inSeconds == 0) {
        timer.cancel();
      } else {
        setState(() {
          _duration = _duration - const Duration(seconds: 1);
        });
      }
    });
  }

  String get formattedTime {
    int minutes = _duration.inMinutes;
    int seconds = _duration.inSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var controller = Get.put(ThemeController());
    var isDark = controller.currentTheme == darkTheme;
    var isLight = controller.currentTheme == lightTheme;

    var isMidnight = controller.currentTheme == midnightTheme;

    var isAmerica = controller.currentTheme == americaTheme;
    var isNeutral = controller.currentTheme == neutralTheme;
    var isOcean = themeController.currentTheme == oceanTheme;
    var isWolverine = themeController.currentTheme == wolverineTheme;
    var isSpartan = controller.currentTheme == spartanTheme;

    return Scaffold(

      appBar: AppBar(

              backgroundColor: Colors.black,
        title: Text(
          'Delete Account',
          style:titleMediumText(context).copyWith(
            color: isWolverine
                ? wolverineYellow
                : isDark ||
                        isMidnight ||
                        isAmerica ||
                        isOcean ||
                        isSpartan ||
                        isLight
                    ? Colors.white
                    : Colors.black,
          ),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back,
              color: isWolverine
                  ? wolverineYellow
                  : isDark ||
                          isMidnight ||
                          isAmerica ||
                          isOcean ||
                          isSpartan ||
                          isLight
                      ? Colors.white
                      : Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding:  EdgeInsets.all(16.0.r),
          child: Column(
            children: [
              space2,
             Image.asset(
                      isDark
                          ? 'assets/images/insologos.png'
                          : 'assets/images/insologos.png',
                      height: 55.h,
                    ),
              space2,
              space1,
              space1,
              optFields(isDark, isMidnight, isAmerica, isNeutral, isOcean,
                  isWolverine, context),
            ],
          ),
        ),
      ),
    );
  }

  Column optFields(bool isDark, bool isMidnight, bool isAmerica, bool isNeutral,
      bool isOcean, bool isWolverine, BuildContext context) {
    return Column(
      children: [
        space2,
        Pinput(
          length: 6,
          controller: otpController,
        ),
        space2,
        space2,
        Text(
          'To confirm that you want delete your account\nenter the code sent to ${widget.pref.getString('email')}',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 1.sp,
            color: isDark || isMidnight ? Colors.white : Colors.black,
          ),
        ),
        space2,
        space2,
        SizedBox(
          height: 50.h,
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () async {
              if (otpController.text.length == 6) {
                await controller.deleteAccount(otpController.text);
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: isWolverine
                  ? wolverineBlue
                  : isDark
                      ? Colors.white
                      : isMidnight
                          ? midnightBoxColor
                          : isAmerica
                              ? americaBlue
                              : isNeutral
                                  ? neutralGreen
                                  : isOcean
                                      ? oceanPurple
                                      : Colors.black,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.r),
              ),
            ),
            child: Text(
              'Delete Account',
              style: boldText.copyWith(
                color: isWolverine
                    ? wolverineYellow
                    : isNeutral
                        ? Colors.black
                        : !isDark || isMidnight
                            ? Colors.white
                            : Colors.black,
                fontSize: 16.sp,
              ),
            ),
          ),
        ),
        space2,
        space2,
        Text.rich(TextSpan(
            text: 'Code is valid for 5 minutes.\n',
            style: TextStyle(
                fontSize: 13.sp,
                color: isDark || isMidnight ? Colors.white : Colors.black,
                height: 1.2.h),
            children: const [])),
        space2,
        space2,
        space2,
        space2,
        space2,
        space2,
        space2,
        InkWell(
          onTap: () {
            Get.offAll(() => HomeScreen(
                  prefs: widget.pref,
                ));
          },
          child: Text(
            'Cancel',
            style: TextStyle(
                fontSize: 13.sp,
                color: isDark || isMidnight ? Colors.white : Colors.black,
                height: 1.2.h),
          ),
        ),
      ],
    );
  }
}
