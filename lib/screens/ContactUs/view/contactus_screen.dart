import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:inso_ai/theme/theme_controller.dart';
import 'package:inso_ai/utils/constants.dart';
import 'package:inso_ai/utils/text_styles.dart';

import '../../../utils/common_utils.dart';
import '../controller/contactus_controller.dart';

// ignore: must_be_immutable
class ContactUsScreen extends StatelessWidget {
  ContactusController contactusController = Get.put(ContactusController());

  ContactUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var controller = Get.put(ThemeController());
    var isDark = controller.currentTheme == darkTheme;

    var isLight = controller.currentTheme == lightTheme;
    var isMidnight = controller.currentTheme == midnightTheme;
    var isAmerica = controller.currentTheme == americaTheme;
    var isNeutral = controller.currentTheme == neutralTheme;
    var isOcean = controller.currentTheme == oceanTheme;
    var isWolverine = controller.currentTheme == wolverineTheme;
    var isSpartan = controller.currentTheme == spartanTheme;
    final formKey = GlobalKey<FormState>();

    return Scaffold(
        appBar: AppBar(

           backgroundColor: CupertinoColors.black,
          iconTheme: IconThemeData(
              color: isWolverine
                  ? wolverineYellow
                  : isNeutral
                      ? Colors.black
                      : isOcean || isSpartan || isAmerica || isLight
                          ? Colors.white
                          : null),
          title: const Text('Contact Us'),
          titleTextStyle: titleMediumText(context).copyWith(
           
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

          // backgroundColor: Colors.black,
        ),
        body: Center(
            child: Padding(
          padding: EdgeInsets.all(10.0.r),
          child: Form(
            key: formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                TextFormField(
                  controller: contactusController.firstController,
                  keyboardType: TextInputType.emailAddress,
                  validator: (val) {
                    if (val!.isEmpty) {
                      return "Required";
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    hintText: 'First Name',
                    filled: true,
                    fillColor: isMidnight
                        ? midnightTextFieldColor
                        : const Color(0xffACACAC).withOpacity(0.1),
                    border:  OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.all(
                        Radius.circular(10.r),
                      ),
                    ),
                    enabledBorder:  OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.all(
                        Radius.circular(10.r),
                      ),
                    ),
                    focusedBorder:  OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.all(
                        Radius.circular(10.r),
                      ),
                    ),
                  ),
                ),
                space2,
                TextFormField(
                  controller: contactusController.lastController,
                  keyboardType: TextInputType.emailAddress,
                  validator: (val) {
                    if (val!.isEmpty) {
                      return "Required";
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    hintText: 'Last Name',
                    filled: true,
                    fillColor: isMidnight
                        ? midnightTextFieldColor
                        : const Color(0xffACACAC).withOpacity(0.1),
                    border: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.all(
                        Radius.circular(10.r),
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.all(
                        Radius.circular(10.r),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.all(
                        Radius.circular(10.r),
                      ),
                    ),
                  ),
                ),
                space2,
                TextFormField(
                  controller: contactusController.emailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: (val) {
                    if (val!.isEmpty) {
                      return "Required";
                    }
                    if (!GetUtils.isEmail(val)) {
                      return "Invalid Email";
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    hintText: 'Email',
                    filled: true,
                    fillColor: isMidnight
                        ? midnightTextFieldColor
                        : const Color(0xffACACAC).withOpacity(0.1),
                    border: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.all(
                        Radius.circular(10.r),
                      ),
                    ),
                    enabledBorder:  OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.all(
                        Radius.circular(10.r),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.all(
                        Radius.circular(10.r),
                      ),
                    ),
                  ),
                ),
                space2,
                TextFormField(
                  controller: contactusController.subjectController,
                  keyboardType: TextInputType.emailAddress,
                  validator: (val) {
                    if (val!.isEmpty) {
                      return "Required";
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    hintText: 'Subject',
                    filled: true,
                    fillColor: isMidnight
                        ? midnightTextFieldColor
                        : const Color(0xffACACAC).withOpacity(0.1),
                    border:  OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.all(
                        Radius.circular(10.r),
                      ),
                    ),
                    enabledBorder:  OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.all(
                        Radius.circular(10.r),
                      ),
                    ),
                    focusedBorder:  OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.all(
                        Radius.circular(10.r),
                      ),
                    ),
                  ),
                ),
                space2,
                TextFormField(
                  controller: contactusController.messageController,
                  maxLength: 255,
                  maxLines: 5,
                  validator: (val) {
                    if (val!.isEmpty) {
                      return "Required";
                    }
                    return null;
                  },
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    alignLabelWithHint: true,
                    hintText: 'Message',
                    filled: true,
                    fillColor: isMidnight
                        ? midnightTextFieldColor
                        : const Color(0xffACACAC).withOpacity(0.1),
                    border:  OutlineInputBorder(
                      borderRadius: BorderRadius.all(
                        Radius.circular(10.r),
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.all(
                        Radius.circular(10.r),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.all(
                        Radius.circular(10.r),
                      ),
                    ),
                  ),
                ),
                space2,
                SizedBox(
                  height: 50.h,
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () async {
                      if (formKey.currentState!.validate()) {
                        if (await contactusController.contactus()) {
                          showActionDialog(
                              "Contact Us",
                              "You will be contacted shortly. Thank you!",
                              "Ok",
                              // ignore: use_build_context_synchronously
                              context,
                              isDark,
                              isMidnight,
                              isAmerica,
                              isNeutral,
                              isOcean,
                              isWolverine,
                              isSpartan,
                              false,
                              () {});
                        }
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isDark
                          ? Colors.white
                          : isMidnight
                              ? midnightBoxColor
                              : isAmerica
                                  ? americaBlue
                                  : isNeutral
                                      ? neutralGreen
                                      : isOcean
                                          ? oceanPurple
                                          : isWolverine
                                              ? wolverineBlue
                                              : Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                    ),
                    child: Obx(() {
                      return contactusController.isLoading.value
                          ? Padding(
                              padding: EdgeInsets.only(right: 5.w),
                              child: const CupertinoActivityIndicator(
                                color: Colors.white,
                              ),
                            )
                          : Text(
                              'Submit',
                              style: boldText.copyWith(
                                color: isWolverine
                                    ? wolverineYellow
                                    : isNeutral
                                        ? Colors.black
                                        : !isDark
                                            ? Colors.white
                                            : Colors.black,
                                fontSize: 16.sp,
                              ),
                            );
                    }),
                  ),
                ),
                const Spacer(),
              ],
            ),
          ),
        )));
  }
}
