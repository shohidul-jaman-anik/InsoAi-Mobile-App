import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:inso_ai/agents/agents.dart';
import 'package:inso_ai/screens/ContactUs/view/contactus_screen.dart';
import 'package:inso_ai/screens/LeaveFeedback/views/feedback_screen.dart';
import 'package:inso_ai/screens/Profile/verify_delete_account.dart';
import 'package:inso_ai/screens/chatbots/chatbots.dart';

import 'package:inso_ai/screens/model/model.dart';
import 'package:inso_ai/screens/terms_privacy/privacy_policy.dart';
import 'package:inso_ai/screens/terms_privacy/terms_of_use.dart';
import 'package:inso_ai/theme/theme_controller.dart';
import 'package:inso_ai/theme/theme_screen.dart';
import 'package:inso_ai/utils/common_utils.dart';
import 'package:inso_ai/utils/constants.dart';
import 'package:inso_ai/utils/text_styles.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../auth/controller/auth_controller.dart';

class AccountScreen extends StatefulWidget {
  final SharedPreferences pref;
  const AccountScreen({super.key, required this.pref});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  String? value = '7 days ';

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        init: ThemeController(),
        builder: (controller) {
          var isLight = controller.currentTheme == lightTheme;
          var isDark = controller.currentTheme == darkTheme;
          var isMidnight = controller.currentTheme == midnightTheme;
          var isAmerica = controller.currentTheme == americaTheme;
          var isNeutral = controller.currentTheme == neutralTheme;
          var isOcean = controller.currentTheme == oceanTheme;
          var isWolverine = controller.currentTheme == wolverineTheme;
          var isSpartan = controller.currentTheme == spartanTheme;

          return Scaffold(
            appBar: AppBar(
              automaticallyImplyLeading: false,
              backgroundColor: CupertinoColors.black,
              title: Text(
                'Account',

                style: titleMediumText(context).copyWith(color: Colors.white),
                // style: boldText.copyWith(
                //   fontSize: 18.sp,
                //   color: isWolverine
                //       ? wolverineYellow
                //       : isDark ||
                //               isMidnight ||
                //               isAmerica ||
                //               isOcean ||
                //               isSpartan
                //           ? Colors.white
                //           : isLight
                //               ? Colors.white
                //               : Colors.black,
                // ),
              ),
            ),
            body: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.all(16.0.r),
                child: Column(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: isDark
                            ? const Color(0xFF201F1F)
                            : isMidnight
                                ? midnightBoxColor
                                : isNeutral
                                    ? neutralGreen
                                    : isOcean
                                        ? oceanLight
                                        : const Color(0xffF7F7F7),
                        borderRadius: BorderRadius.circular(15.r),
                      ),
                      padding: EdgeInsets.all(5.r),
                      child: Column(
                        children: [
                          ListTile(
                            onTap: () {
                              Get.to(() => const ThemeScreen());
                            },
                            title: Text(
                              'Theme',
                              style: boldText.copyWith(
                                  color: isDark || isMidnight
                                      ? Colors.white
                                      : Colors.black),
                            ),
                            trailing: Icon(
                              Icons.arrow_forward_ios,
                              color: isDark || isMidnight
                                  ? Colors.white
                                  : Colors.black,
                            ),
                          ),


  const Divider(
                            indent: 10,
                            endIndent: 10,
                          ),


                           ListTile(
                            title: Text(
                              'Model',
                              style: boldText.copyWith(
                                color: isDark || isMidnight
                                    ? Colors.white
                                    : Colors.black,
                              ),
                            ),
                            trailing: Icon(
                              Icons.arrow_forward_ios,
                              color: isDark || isMidnight
                                  ? Colors.white
                                  : Colors.black,
                            ),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const ModelScreen(),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                    space2,
                    // Container(
                    //   decoration: BoxDecoration(
                    //     color: isDark
                    //         ? const Color(0xFF201F1F)
                    //         : isMidnight
                    //             ? midnightBoxColor
                    //             : isNeutral
                    //                 ? neutralGreen
                    //                 : isOcean
                    //                     ? oceanLight
                    //                     : const Color(0xffF7F7F7),
                    //     borderRadius: BorderRadius.circular(15.r),
                    //   ),
                    //   padding: EdgeInsets.all(5.r),
                    //   child: Column(
                    //     children: [
                    //       ListTile(
                    //         title: Text(
                    //           'Models',
                    //           style: boldText.copyWith(
                    //             color: isDark || isMidnight
                    //                 ? Colors.white
                    //                 : Colors.black,
                    //           ),
                    //         ),
                    //         trailing: Icon(
                    //           Icons.arrow_forward_ios,
                    //           color: isDark || isMidnight
                    //               ? Colors.white
                    //               : Colors.black,
                    //         ),
                    //         onTap: () {
                    //           Navigator.push(
                    //             context,
                    //             MaterialPageRoute(
                    //               builder: (context) => const ModelScreen(),
                    //             ),
                    //           );
                    //         },
                    //       ),

                    //          const Divider(
                    //         indent: 10,
                    //         endIndent: 10,
                    //       ),

                    //       ListTile(
                    //         onTap: () {
                    //           Navigator.push(
                    //             context,
                    //             MaterialPageRoute(
                    //               builder: (context) => const ChatbotsScreen(),
                    //             ),
                    //           );
                    //         },
                    //         title: Text(
                    //           'Chatbots',
                    //           style: boldText.copyWith(
                    //               color: isDark || isMidnight
                    //                   ? Colors.white
                    //                   : Colors.black),
                    //         ),
                    //         trailing: Icon(
                    //           Icons.arrow_forward_ios,
                    //           color: isDark || isMidnight
                    //               ? Colors.white
                    //               : Colors.black,
                    //         ),
                    //       ),

                    //          const Divider(
                    //         indent: 10,
                    //         endIndent: 10,
                    //       ),

                    //       ListTile(
                    //         onTap: () {
                    //           Navigator.push(
                    //             context,
                    //             MaterialPageRoute(
                    //               builder: (context) => const AgentsScreen(),
                    //             ),
                    //           );
                    //         },
                    //         title: Text(
                    //           'Agents',
                    //           style: boldText.copyWith(
                    //               color: isDark || isMidnight
                    //                   ? Colors.white
                    //                   : Colors.black),
                    //         ),
                    //         trailing: Icon(
                    //           Icons.arrow_forward_ios,
                    //           color: isDark || isMidnight
                    //               ? Colors.white
                    //               : Colors.black,
                    //         ),
                    //       ),
                    //     ],
                    //   ),
                    // ),
                    // space2,
                    Container(
                      decoration: BoxDecoration(
                        color: isDark
                            ? const Color(0xFF201F1F)
                            : isMidnight
                                ? midnightBoxColor
                                : isNeutral
                                    ? neutralGreen
                                    : isOcean
                                        ? oceanLight
                                        : const Color(0xffF7F7F7),
                        borderRadius: BorderRadius.circular(15.r),
                      ),
                      padding: EdgeInsets.all(5.r),
                      child: Column(
                        children: [
                          ListTile(
                              title: Text(
                                'Rate Us',
                                style:boldText.copyWith(
                                  color: isDark || isMidnight
                                      ? Colors.white
                                      : Colors.black,
                                ),
                              ),
                              trailing: Icon(
                                Icons.arrow_forward_ios,
                                color: isDark || isMidnight
                                    ? Colors.white
                                    : Colors.black,
                              ),
                              onTap: () async {
                                final InAppReview inAppReview =
                                    InAppReview.instance;
                                if (await inAppReview.isAvailable()) {
                                  inAppReview.requestReview();
                                }
                              }),
                          const Divider(
                            indent: 10,
                            endIndent: 10,
                          ),
                          ListTile(
                            title: Text(
                              'Contact Us',
                              style: boldText.copyWith(
                                color: isDark || isMidnight
                                    ? Colors.white
                                    : Colors.black,
                              ),
                            ),
                            trailing: Icon(
                              Icons.arrow_forward_ios,
                              color: isDark || isMidnight
                                  ? Colors.white
                                  : Colors.black,
                            ),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ContactUsScreen(),
                                ),
                              );
                            },
                          ),
                          const Divider(
                            indent: 10,
                            endIndent: 10,
                          ),
                          ListTile(
                            title: Text(
                              'Tell A Friend',
                              style: boldText.copyWith(
                                color: isDark || isMidnight
                                    ? Colors.white
                                    : Colors.black,
                              ),
                            ),
                            trailing: Icon(
                              Icons.arrow_forward_ios,
                              color: isDark || isMidnight
                                  ? Colors.white
                                  : Colors.black,
                            ),
                            onTap: () {
                              // ignore: avoid_print
                              Share.share(
                                  'https://apps.apple.com/app/inso-a-i/id6503697907',
                                  subject: 'INSO A.I.');
                            },
                          ),
                     
                        ],
                      ),
                    ),
                    space2,
                    Container(
                      decoration: BoxDecoration(
                        color: isDark
                            ? const Color(0xFF201F1F)
                            : isMidnight
                                ? midnightBoxColor
                                : isNeutral
                                    ? neutralGreen
                                    : isOcean
                                        ? oceanLight
                                        : const Color(0xffF7F7F7),
                        borderRadius: BorderRadius.circular(15.r),
                      ),
                      padding: EdgeInsets.all(5.r),
                      child: Column(
                        children: [
                          ListTile(
                            onTap: () {
                              Get.to(() => const PrivacyPolicy());
                            },
                            title: Text(
                              'Privacy Policy',
                              style: boldText.copyWith(
                                color: isDark || isMidnight
                                    ? Colors.white
                                    : Colors.black,
                              ),
                            ),
                            trailing: Icon(
                              Icons.arrow_forward_ios,
                              color: isDark || isMidnight
                                  ? Colors.white
                                  : Colors.black,
                            ),
                          ),
                          const Divider(
                            indent: 10,
                            endIndent: 10,
                          ),
                          ListTile(
                            onTap: () {
                              Get.to(() => const TermsOfUse());
                            },
                            title: Text(
                              'Terms of Use',
                              style: boldText.copyWith(
                                color: isDark || isMidnight
                                    ? Colors.white
                                    : Colors.black,
                              ),
                            ),
                            trailing: Icon(
                              Icons.arrow_forward_ios,
                              color: isDark || isMidnight
                                  ? Colors.white
                                  : Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                    space2,
                    Container(
                      decoration: BoxDecoration(
                        color: isDark
                            ? const Color(0xFF201F1F)
                            : isMidnight
                                ? midnightBoxColor
                                : isNeutral
                                    ? neutralGreen
                                    : isOcean
                                        ? oceanLight
                                        : const Color(0xffF7F7F7),
                        borderRadius: BorderRadius.circular(15.r),
                      ),
                      padding: EdgeInsets.all(5.r),
                      child: Column(
                        children: [
                          ListTile(
                            title: Text(
                              'Delete',
                              style: boldText.copyWith(
                                color: isDark || isMidnight
                                    ? Colors.white
                                    : Colors.black,
                              ),
                            ),
                            onTap: () {
                              showActionDialog(
                                  "Delete Account",
                                  "Are you sure you want to delete your account?",
                                  "Delete",
                                  context,
                                  isDark,
                                  isMidnight,
                                  isAmerica,
                                  isNeutral,
                                  isOcean,
                                  isWolverine,
                                  isSpartan,
                                  true, () {
                                Get.to(() => VerifyDeleteAccount(
                                      pref: widget.pref,
                                    ));
                              });
                            },
                          ),
                          const Divider(
                            indent: 10,
                            endIndent: 10,
                          ),
                          ListTile(
                            title: Text(
                              'Logout',
                              style: boldText.copyWith(
                                color: isDark || isMidnight
                                    ? Colors.white
                                    : Colors.black,
                              ),
                            ),
                            onTap: () {
                              showActionDialog(
                                  "Logout",
                                  "Are you sure you want to logout?",
                                  "Logout",
                                  context,
                                  isDark,
                                  isMidnight,
                                  isAmerica,
                                  isNeutral,
                                  isOcean,
                                  isWolverine,
                                  isSpartan,
                                  true, () {
                                controller.toggleTheme(0);
                                Get.find<AuthController>().logout();
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                    space1,
                  ],
                ),
              ),
            ),
          );
        });
  }
}
