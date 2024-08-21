

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:insurance_app/Data/DataSources/Extensions/extensions.dart';
import 'package:insurance_app/Screens/DashBoard/Home/Chat/chatting_screen.dart';
import 'package:insurance_app/Screens/DashBoard/Home/Notifications/notification.dart';
import 'package:insurance_app/Screens/OnBoarding/on_boarding_screen.dart';

import '../../../Common/app_buttons.dart';
import '../../Application/Navigation/navigation.dart';
import '../../Authentication/forgot_password_screen.dart';
import 'ChangePassword/change_password.dart';
import 'LanguagesScreen/language_screen.dart';
import 'LegalAndPolicies/legal_policies.dart';
import 'Profile/HelpAndSupport/help_support.dart';
import 'Profile/profile_setting.dart';
import 'Security/security_screen.dart';


class SettingsScreen extends StatefulWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // appBar: AppBar(
      //   backgroundColor: blueColor,
      //   leading:  GestureDetector(
      //     onTap: (){
      //       Navigator.of(context).pop();
      //
      //     },
      //     child: Container(
      //       width: 48.w,
      //       height: 48.h,
      //       margin: EdgeInsets.only(
      //         left: 10.w,
      //       ),
      //       decoration: const BoxDecoration(
      //         shape: BoxShape.circle,
      //         color: blueColor,
      //       ),
      //       alignment: Alignment.center,
      //       child: const Icon(Icons.arrow_back,
      //         color: Colors.white,),
      //     ),
      //   ),
      //   title: Text(
      //     'Profile',
      //     textAlign: TextAlign.center,
      //     style: TextStyle(
      //       color: Colors.white,
      //       fontSize: 18.sp,
      //       fontFamily: 'Plus Jakarta Sans',
      //       fontWeight: FontWeight.w700,
      //     ),
      //
      //   ),
      //   centerTitle: true,
      // ),
      appBar: AppBar(

        centerTitle: true,
        leading: Padding(
          padding:  EdgeInsets.only(
            left: 15.w,
          ),
          child: GestureDetector(
            onTap: (){
              Navigate.to(context,
                  ChattingScreen());
            },
            child: Image.asset("assets/images/chatbot.png",
              height: 20.h,width: 20.w,
              fit: BoxFit.fitWidth,),
          ),
        ),
        backgroundColor: blueColor,
        title:
        // Theme.of(context).brightness==Brightness.dark?
        // Image.asset('assets/images/app_logo_dark.png',
        //   height: 25.h,):
        Image.asset('assets/images/InsoTextLogo.png',
          height: 25.h,width: 100.w,fit: BoxFit.fitWidth,),
        actions: [
          Padding(
            padding: EdgeInsets.only(
              right: 10.w,
            ),
            child: GestureDetector(
              onTap: (){
                Navigate.to(context, NotificationScreen());
              },
              child: const Icon(Icons.notifications,color: Colors.white,),
            ),
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(
            left: 20.w,
            top: 20.h,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Image.asset("assets/images/profile.png"),
                  10.x,
                  Column(
                    children: [
                      Text(
                        'Wade Warren',
                        style: TextStyle(
                          color: Color(0xFF111111),
                          fontSize: 18.sp,
                          fontFamily: 'Plus Jakarta Sans',
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        '@WadeWarren',
                        style: TextStyle(
                          color: Color(0xFF66707A),
                          fontSize: 14.sp,
                          fontFamily: 'Plus Jakarta Sans',
                          fontWeight: FontWeight.w600,
                        ),
                      )
                    ],
                  )
                ],
              ),

              20.y,
              Text(
                'Personal Info',
                style: TextStyle(
                  color: Color(0xFF111111),
                  fontSize: 12.sp,
                  fontFamily: 'Plus Jakarta Sans',
                  fontWeight: FontWeight.w500,
                ),
              ),
              10.y,

              ListTile(
                onTap: (){
                  Navigate.to(context,const ProfileScreen());
                },
                leading: SvgPicture.asset("assets/images/person.svg"),
                title: Text(
                  'Profile',
                  style: TextStyle(
                    color: Color(0xFF111111),
                    fontSize: 16.sp,
                    fontFamily: 'Plus Jakarta Sans',
                    fontWeight: FontWeight.w600,
                  ),
                ),
                trailing: IconButton(

                  onPressed: (){},
                  icon: const Icon(Icons.arrow_forward_ios),
                ),
              ),
              ListTile(
                leading: SvgPicture.asset("assets/images/Wallet.svg"),
                title: Text(
                  'Payment Method',
                  style: TextStyle(
                    color: Color(0xFF111111),
                    fontSize: 16.sp,
                    fontFamily: 'Plus Jakarta Sans',
                    fontWeight: FontWeight.w600,
                  ),
                ),
                trailing: IconButton(

                  onPressed: (){},
                  icon: const Icon(Icons.arrow_forward_ios),
                ),
              ),
              Text(
                'Security',
                style: TextStyle(
                  color: Color(0xFF111111),
                  fontSize: 12.sp,
                  fontFamily: 'Plus Jakarta Sans',
                  fontWeight: FontWeight.w500,
                ),
              ),
              ListTile(
                onTap: (){
                  Navigate.to(context, const ChangePassword());
                },
                leading: SvgPicture.asset("assets/images/Lock.svg"),
                title: Text(
                  'Change password',
                  style: TextStyle(
                    color: Color(0xFF111111),
                    fontSize: 16.sp,
                    fontFamily: 'Plus Jakarta Sans',
                    fontWeight: FontWeight.w600,
                  ),
                ),
                trailing: IconButton(

                  onPressed: (){},
                  icon: const Icon(Icons.arrow_forward_ios),
                ),
              ),
              ListTile(
                onTap: (){
                  Navigate.to(context, const ForgotPassword());
                },
                leading: SvgPicture.asset("assets/images/Unlock.svg"),
                title: Text(
                  'Forgot password',
                  style: TextStyle(
                    color: Color(0xFF111111),
                    fontSize: 16.sp,
                    fontFamily: 'Plus Jakarta Sans',
                    fontWeight: FontWeight.w600,
                  ),
                ),
                trailing: IconButton(

                  onPressed: (){},
                  icon: const Icon(Icons.arrow_forward_ios),
                ),
              ),
              ListTile(
                onTap:(){
                  Navigate.to(context,const SecurityScreen());
                },
                leading: SvgPicture.asset("assets/images/Shield.svg"),
                title: Text(
                  'Security',
                  style: TextStyle(
                    color: Color(0xFF111111),
                    fontSize: 16.sp,
                    fontFamily: 'Plus Jakarta Sans',
                    fontWeight: FontWeight.w600,
                  ),
                ),
                trailing: IconButton(

                  onPressed: (){},
                  icon: const Icon(Icons.arrow_forward_ios),
                ),
              ),
              Text(
                'General',
                style: TextStyle(
                  color: Color(0xFF111111),
                  fontSize: 12.sp,
                  fontFamily: 'Plus Jakarta Sans',
                  fontWeight: FontWeight.w500,
                ),
              ),
              ListTile(
                onTap: (){
                  Navigate.to(context, const LanguageScreen());
                },
                leading: SvgPicture.asset("assets/images/globe.svg"),
                title: Text(
                  'Language',
                  style: TextStyle(
                    color: Color(0xFF111111),
                    fontSize: 16.sp,
                    fontFamily: 'Plus Jakarta Sans',
                    fontWeight: FontWeight.w600,
                  ),
                ),
                trailing: IconButton(

                  onPressed: (){},
                  icon: const Icon(Icons.arrow_forward_ios),
                ),
              ),
              ListTile(
                leading: SvgPicture.asset("assets/images/trash.svg"),
                title: Text(
                  'Clear cache',
                  style: TextStyle(
                    color: Color(0xFF111111),
                    fontSize: 16.sp,
                    fontFamily: 'Plus Jakarta Sans',
                    fontWeight: FontWeight.w600,
                  ),
                ),
                trailing: Text(
                  '88 MB',
                  style: TextStyle(
                    color: Color(0xFF111111),
                    fontSize: 12.sp,
                    fontFamily: 'Plus Jakarta Sans',
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Text(
                'About',
                style: TextStyle(
                  color: Color(0xFF111111),
                  fontSize: 12.sp,
                  fontFamily: 'Plus Jakarta Sans',
                  fontWeight: FontWeight.w500,
                ),
              ),
              ListTile(
                onTap: (){
                  Navigate.to(context, const LegalPolicies());
                },
                leading: SvgPicture.asset("assets/images/policy.svg"),
                title: Text(
                  'Legal and Policies',
                  style: TextStyle(
                    color: Color(0xFF111111),
                    fontSize: 16.sp,
                    fontFamily: 'Plus Jakarta Sans',
                    fontWeight: FontWeight.w600,
                  ),
                ),
                trailing: IconButton(

                  onPressed: (){},
                  icon: const Icon(Icons.arrow_forward_ios),
                ),
              ),
              ListTile(
                onTap:(){
                  Navigate.to(context,HelpAndSupport());
                },
                leading: SvgPicture.asset("assets/images/question.svg"),
                title: Text(
                  'Help & Support',
                  style: TextStyle(
                    color: Color(0xFF111111),
                    fontSize: 16.sp,
                    fontFamily: 'Plus Jakarta Sans',
                    fontWeight: FontWeight.w600,
                  ),
                ),
                trailing:  IconButton(

                  onPressed: (){},
                  icon: const Icon(Icons.arrow_forward_ios),
                ),
              ),

              30.y,
              Padding(
                padding: EdgeInsets.only(
                  right: 10.w,
                ),
                child: CustomButton(onTap: (){
                  // Navigate.to(context,const PaymentScreen());
                }, text: "Logout",
                  bgColor: Colors.white,
                  textColor: Colors.black,
                  borderRadius: 20.r,),
              ),
              30.y,
            ],
          ),
        ),
      ),
    );
  }
}
