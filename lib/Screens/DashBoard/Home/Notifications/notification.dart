//
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:insurance_app/Common/app_text.dart';
// import 'package:insurance_app/Data/DataSources/Extensions/extensions.dart';
// import 'package:insurance_app/Data/DataSources/text_styles.dart';
// import 'package:insurance_app/Screens/OnBoarding/on_boarding_screen.dart';
//
// class NotificationScreen extends StatefulWidget {
//   const NotificationScreen({Key? key}) : super(key: key);
//
//   @override
//   State<NotificationScreen> createState() => _NotificationScreenState();
// }
//
// class _NotificationScreenState extends State<NotificationScreen> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor:blueColor,
//         leading: GestureDetector(
//           onTap: (){
//             Navigator.of(context).pop();
//           },
//           child: const Icon(Icons.arrow_back_ios_new,color: Colors.white,),
//         ),
//         actions: [
//
//           Padding(
//             padding: const EdgeInsets.only(right: 10),
//             child: CircleAvatar(
//               radius: 15.r,
//               backgroundColor: Colors.white,
//               child: CircleAvatar(
//                 radius: 14.r,
//                 backgroundColor: blueColor,
//                 child: Icon(Icons.settings,color: Colors.white,),
//               ),
//             ),
//           ),
//
//         ],
//         title: AppText("Notification",
//         style: Styles.gothamBold(context,color: Colors.white),),
//
//       ),
//       body: SingleChildScrollView(
//         child:
//         Padding(
//           padding: EdgeInsets.only(left: 10.w,
//           top: 10.h),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               AppText("Today", style: Styles.gothamBold(context,
//               fontSize: 18.sp)),
//               20.y
//               ,
//
//               Container(
//                 width: 1.sw,
//                 height: 190.h,
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(20.r),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.grey.withOpacity(0.5),
//                       spreadRadius: 5,
//                       blurRadius: 7,
//                       offset: Offset(0, 3), // changes position of shadow
//                     ),
//                   ],
//                 ),
//                 margin: EdgeInsets.only(
//                   left: 10.w,
//                   right: 10.w
//                   ,
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Padding(
//                       padding: EdgeInsets.only(left: 10.w,top: 10.h,right: 10.w),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Row(
//
//                             children: [
//                               CircleAvatar(
//                                 radius:20.r,
//                                 backgroundColor: const Color(0xFFF2F4F9),
//                                 child: SvgPicture.asset("assets/images/express.svg",
//                                   height: 30.h,),
//                               ),
//                               5.x,
//                               Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   AppText("#AZ776447194US", style: Styles.gothamMedium(context)),
//                                   AppText("Send . 19 November, 2022 ", style: Styles.gothamMedium(context)),
//
//                                 ],
//                               )
//                             ],
//                           ),
//
//
//                         ],
//                       ),
//                     ),
//                     Divider(
//                       thickness: 2.0,
//                     ),
//                     Padding(
//                       padding: EdgeInsets.only(left: 10.w,top: 10.h,right: 10.w),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Row(
//
//                             children: [
//                               CircleAvatar(
//                                 radius:20.r,
//                                 backgroundColor: const Color(0xFFF2F4F9),
//                                 child: SvgPicture.asset("assets/images/Box.svg",
//                                   height: 30.h,),
//                               ),
//                               5.x,
//                               Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   AppText("#AZ776447194US", style: Styles.gothamMedium(context)),
//                                   AppText("Delivered . 19 November, 2022 ", style: Styles.gothamMedium(context)),
//
//                                 ],
//                               )
//                             ],
//                           ),
//
//
//                         ],
//                       ),
//                     ),
//                     Divider(
//                       thickness: 2.0,
//                     ),
//                     Padding(
//                       padding: EdgeInsets.only(left: 10.w,top: 10.h,right: 10.w),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Row(
//
//                             children: [
//                               CircleAvatar(
//                                 radius:20.r,
//                                 backgroundColor: const Color(0xFFF2F4F9),
//                                 child: SvgPicture.asset("assets/images/Box.svg",
//                                   height: 30.h,),
//                               ),
//                               5.x,
//                               Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   AppText("#AZ776447194US", style: Styles.gothamMedium(context)),
//                                   AppText("Delivered . 19 November, 2022 ", style: Styles.gothamMedium(context)),
//
//                                 ],
//                               )
//                             ],
//                           ),
//
//
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               20.y,
//
//               AppText("Previously", style: Styles.gothamBold(context,
//                   fontSize: 18.sp)),
//               20.y,
//
//               Container(
//                 width: 1.sw,
//                 height: 190.h,
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(20.r),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.grey.withOpacity(0.5),
//                       spreadRadius: 5,
//                       blurRadius: 7,
//                       offset: Offset(0, 3), // changes position of shadow
//                     ),
//                   ],
//                 ),
//                 margin: EdgeInsets.only(
//                   left: 10.w,
//                   right: 10.w
//                   ,
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Padding(
//                       padding: EdgeInsets.only(left: 10.w,top: 10.h,right: 10.w),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Row(
//
//                             children: [
//                               CircleAvatar(
//                                 radius:20.r,
//                                 backgroundColor: const Color(0xFFF2F4F9),
//                                 child: SvgPicture.asset("assets/images/express.svg",
//                                   height: 30.h,),
//                               ),
//                               5.x,
//                               Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   AppText("#AZ776447194US", style: Styles.gothamMedium(context)),
//                                   AppText("Send . 19 November, 2022 ", style: Styles.gothamMedium(context)),
//
//                                 ],
//                               )
//                             ],
//                           ),
//
//
//                         ],
//                       ),
//                     ),
//                     Divider(
//                       thickness: 2.0,
//                     ),
//                     Padding(
//                       padding: EdgeInsets.only(left: 10.w,top: 10.h,right: 10.w),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Row(
//
//                             children: [
//                               CircleAvatar(
//                                 radius:20.r,
//                                 backgroundColor: const Color(0xFFF2F4F9),
//                                 child: SvgPicture.asset("assets/images/Box.svg",
//                                   height: 30.h,),
//                               ),
//                               5.x,
//                               Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   AppText("#AZ776447194US", style: Styles.gothamMedium(context)),
//                                   AppText("Delivered . 19 November, 2022 ", style: Styles.gothamMedium(context)),
//
//                                 ],
//                               )
//                             ],
//                           ),
//
//
//                         ],
//                       ),
//                     ),
//                     Divider(
//                       thickness: 2.0,
//                     ),
//                     Padding(
//                       padding: EdgeInsets.only(left: 10.w,top: 10.h,right: 10.w),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Row(
//
//                             children: [
//                               CircleAvatar(
//                                 radius:20.r,
//                                 backgroundColor: const Color(0xFFF2F4F9),
//                                 child: SvgPicture.asset("assets/images/Box.svg",
//                                   height: 30.h,),
//                               ),
//                               5.x,
//                               Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   AppText("#AZ776447194US", style: Styles.gothamMedium(context)),
//                                   AppText("Delivered . 19 November, 2022 ", style: Styles.gothamMedium(context)),
//
//                                 ],
//                               )
//                             ],
//                           ),
//
//
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }


import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:insurance_app/Data/DataSources/Extensions/extensions.dart';
import 'package:insurance_app/Data/DataSources/text_styles.dart';
import 'package:insurance_app/Screens/OnBoarding/on_boarding_screen.dart';

import '../../../../Common/app_text.dart';


class NotificationScreen extends StatelessWidget {
  const NotificationScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).brightness;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: blueColor,
        centerTitle: true,
        title: Text(
          'Notification',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.white,
            fontSize: 14.sp,
            fontFamily: 'Plus Jakarta Display',
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          PopupMenuButton(itemBuilder: (context){
            return [

            ];
          })
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(padding:EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            children: [
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //   children: [
              //     IconButton(
              //         onPressed: () {
              //           Navigator.of(context).pop();
              //         },
              //         icon: const Icon(Icons.arrow_back)),
              //     Text(
              //       'Notification',
              //       textAlign: TextAlign.center,
              //       style: TextStyle(
              //         color: Theme.of(context).hintColor,
              //         fontSize: 14.sp,
              //         fontFamily: 'Plus Jakarta Display',
              //         fontWeight: FontWeight.bold,
              //       ),
              //     ),
              //     PopupMenuButton(itemBuilder: (context){
              //       return [
              //
              //       ];
              //     })
              //   ],
              // ),

              SizedBox(
                width: 1.sw,
                height: 1.sh,
                child: ListView.separated(

                    itemBuilder: (context,index){
                      return Padding(
                        padding: EdgeInsets.only(top: 20.h,bottom: 10.h),
                        child: Row(crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(

                              width: 60.w,
                              height: 60.h,
                              decoration: BoxDecoration(
                                  color: blueColor,
                                  shape: BoxShape.circle
                              )

                              ,                            child: Stack(
                              children: [
                                Align(
                                  alignment:Alignment.center,
                                  child: SvgPicture.asset(notifications[index].icon,
                                    color: theme==Brightness.dark?Colors.white:Colors.black,),),
                                Align(
                                  alignment: Alignment.topRight,
                                  child: CircleAvatar(
                                    radius: 8.r,
                                    backgroundColor: Colors.white,
                                    child: CircleAvatar(
                                      radius: 6.r,
                                      backgroundColor: Colors.red,
                                    ),
                                  ),
                                )
                              ],
                            ),
                            ),
                            10.x,
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  width:200.w,
                                  child: AppText(notifications[index].title,
                                    style: Styles.gothamRegular(context,color:
                                    Theme.of(context).hintColor,fontSize: 14.sp),maxLine: 3,),
                                ),
                                AppText(notifications[index].time,
                                    style: Styles.gothamRegular(context,color: Theme.of(context).hintColor.withOpacity(0.2)))
                              ],
                            )
                          ],
                        ),
                      );
                    },
                    separatorBuilder: (context,index){
                      return Divider(
                        color: Theme.of(context).hintColor.withOpacity(0.2),
                      );
                    }, itemCount: notifications.length),
              ),

            ],
          ),),
      ),
    );
  }

  Color getRandomColor() {
    final random = Random();
    return Color.fromARGB(
      255,
      random.nextInt(256),
      random.nextInt(256),
      random.nextInt(256),
    );
  }
}
 List<NotificationModel> notifications = [
  NotificationModel('Molestie libero neque sem cras enim, amet.', 'assets/icons/Discount.svg', '2 min ago'),
  NotificationModel('Molestie libero neque sem cras enim, amet.', 'assets/icons/noti2.svg', '2 min ago'),
  NotificationModel('Molestie libero neque sem cras enim, amet.', 'assets/icons/noti3.svg', '2 min ago'),
  NotificationModel('Molestie libero neque sem cras enim, amet.', 'assets/icons/Location.svg', '2 min ago'),
  NotificationModel('Molestie libero neque sem cras enim, amet.', 'assets/icons/noti4.svg', '2 min ago'),
  NotificationModel('Molestie libero neque sem cras enim, amet.', 'assets/icons/noti3.svg', '2 min ago'),
  NotificationModel('Molestie libero neque sem cras enim, amet.', 'assets/icons/noti3.svg', '2 min ago'),

];

class NotificationModel {
  final String title;
  final String icon;
  final String time;

  NotificationModel(this.title, this.icon, this.time);
}
/// PersonalizationSection
//  List<AccountSection> personalization = [
//   AccountSection('Notification', 'assets/icons/Notification.svg', const NotificationScreen()),
//   AccountSection('Preferences', 'assets/icons/preferences.svg', const CookiePreferences()),
//
//
// ];

// class AccountSection {
//   final String title;
//   final String icon;
//   final  Widget widgetToNavigate;
//
//   AccountSection(this.title, this.icon, this.widgetToNavigate);
// }