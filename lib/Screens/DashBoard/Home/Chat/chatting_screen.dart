import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:insurance_app/Common/app_text.dart';
import 'package:insurance_app/Data/DataSources/Extensions/extensions.dart';
import 'package:insurance_app/Data/DataSources/colors_pallete.dart';
import 'package:insurance_app/Data/DataSources/text_styles.dart';
import 'package:insurance_app/Screens/Application/Navigation/navigation.dart';
import 'package:insurance_app/Screens/DashBoard/Home/Notifications/notification.dart';
import 'package:insurance_app/Screens/DashBoard/Stock/stock.dart';
import 'package:insurance_app/Screens/Settings/Controller/setting_cubit.dart';

import '../../../OnBoarding/on_boarding_screen.dart';

class ChattingScreen extends StatefulWidget {
  const ChattingScreen({Key? key}) : super(key: key);

  @override
  State<ChattingScreen> createState() => _ChattingScreenState();
}

class _ChattingScreenState extends State<ChattingScreen> {
  bool isChatting = false;
  final messageController = TextEditingController();
  final List<User> users = [
    User(name: 'John', lastMessage: 'Hi there!'),
    User(name: 'Alice', lastMessage: 'Hello!'),
    // Add more users with last messages here
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          // leading: Padding(
          //   padding: EdgeInsets.only(
          //     left: 15.w,
          //   ),
          //   child: GestureDetector(
          //     child: Image.asset(
          //       "assets/images/chatbot.png",
          //       height: 20.h,
          //       width: 20.w,
          //       fit: BoxFit.fitWidth,
          //     ),
          //   ),
          // ),
          centerTitle: true,
          backgroundColor: blueColor,
          title:
              // Theme.of(context).brightness==Brightness.dark?
              // Image.asset('assets/images/app_logo_dark.png',
              //   height: 25.h,):
              Image.asset(
            'assets/images/InsoTextLogo.png',
            height: 25.h,
            width: 100.w,
            fit: BoxFit.fitWidth,
          ),
          actions: [
            Padding(
              padding: EdgeInsets.only(
                right: 10.w,
              ),
              child: GestureDetector(
                onTap: () {
                  Navigate.to(context, const NotificationScreen());
                },
                child: const Icon(
                  Icons.notifications,
                  color: Colors.white,
                ),
              ),
            )
          ],
        ),
        body: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: 16,
                itemBuilder: (c, i) => i % 2 == 0
                    ? Align(
                        alignment: Alignment.centerRight,
                        child: Container(
                          alignment: Alignment.centerRight,
                          margin: const EdgeInsets.only(
                              right: 10, top: 10, bottom: 10),
                          constraints: BoxConstraints(
                            maxWidth: 0.5.sw,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade200,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(10.r),
                              topRight: Radius.circular(10.r),
                              bottomLeft: Radius.circular(10.r),
                            ),
                          ),
                          padding: EdgeInsets.only(
                            left: 10.w,
                            // right: 10.w,
                            top: 20.h,
                            bottom: 20.h,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    // AppText(
                                    //   'You',
                                    //   style: Styles.gothamBold(context),
                                    // ),
                                    10.y,
                                    AppText(
                                      'Hi there!',
                                      style: Styles.gothamMedium(context),
                                    ),
                                  ],
                                ),
                              ),
                              10.x,
                              Container(
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: blueColor,
                                ),
                                height: 40.h,
                                width: 40.w,
                              ),
                            ],
                          ),
                        ),
                      )
                    : Align(
                        alignment: Alignment.centerLeft,
                        child: Container(
                          alignment: Alignment.centerLeft,
                          margin: const EdgeInsets.only(left: 10),
                          constraints: BoxConstraints(
                            maxWidth: 0.6.sw,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade200,
                            borderRadius: BorderRadius.only(
                              topRight: Radius.circular(10.r),
                              bottomLeft: Radius.circular(10.r),
                              bottomRight: Radius.circular(10.r),
                            ),
                          ),
                          padding: EdgeInsets.only(
                            left: 10.w,
                            // right: 10.w,
                            top: 20.h,
                            bottom: 20.h,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: blueColor,
                                ),
                                height: 40.h,
                                width: 40.w,
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Image.asset(
                                    "assets/images/chatbot.png",
                                  ),
                                ),
                              ),
                              10.x,
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // AppText(
                                  //   'INSO AI',
                                  //   style: Styles.gothamBold(context),
                                  // ),
                                  10.y,
                                  AppText(
                                    'Hi there!',
                                    style: Styles.gothamMedium(context),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Theme.of(context).brightness == Brightness.dark
                            ? Colors.white
                            : blueColor,
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.only(left: 16, right: 8.0),
                        child: TextField(
                          style: Styles.gothamMedium(context,
                              color: getTextColor(
                                context,
                              )),
                          controller: messageController,
                          decoration: InputDecoration(
                            hintText: 'Ask anything ',
                            hintStyle: Styles.gothamMedium(context,
                                color: getTextColor(context)),
                            labelStyle: Styles.gothamMedium(context,
                                color: getTextColor(context)),
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                    ),
                  ),
                  10.x,
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: blueColor,
                    ),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 7.0, vertical: 8.0),
                    child: SvgPicture.asset(
                      'assets/images/send.svg',
                      height: 30.h,
                      width: 30.w,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ));
  }

  Widget _buildMessageInput() {
    return BlocBuilder<SettingCubit, int>(
      builder: (context, state) {
        return Container(
          padding: EdgeInsets.all(10.w),
          color: Colors.white,
          child: Row(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Colors.white
                      : Color(state),
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(left: 16, right: 8.0),
                  child: TextField(
                    style: Styles.gothamMedium(context,
                        color: getTextColor(
                          context,
                        )),
                    controller: messageController,
                    decoration: InputDecoration(
                      hintText: 'Ask anything ',
                      hintStyle: Styles.gothamMedium(context,
                          color: getTextColor(context)),
                      labelStyle: Styles.gothamMedium(context,
                          color: getTextColor(context)),
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ),
              10.x,
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Colors.white
                      : Color(state),
                ),
                padding:
                    const EdgeInsets.symmetric(horizontal: 7.0, vertical: 8.0),
                child: SvgPicture.asset(
                  'assets/icons/send.svg',
                  color: getIconColor(context),
                  height: 30.h,
                  width: 30.w,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildWelcomeScreen() {
    return BlocBuilder<SettingCubit, int>(
      builder: (context, state) {
        return Column(
          children: [
            Center(
              child: Column(
                children: [
                  Image.asset(
                    'assets/images/chat.png',
                    color: Theme.of(context).brightness == Brightness.dark
                        ? Colors.white
                        : Colors.black,
                  ),
                  AppText('Welcome to',
                      style: Styles.gothamMedium(context,
                          color: Theme.of(context).hintColor)),
                  AppText('Chat Hub',
                      style: Styles.gothamRegular(context,
                          color: Theme.of(context).hintColor,
                          fontStyle: FontStyle.italic)),
                  10.y,
                  SizedBox(
                    width: 200.w,
                    child: AppText(
                      'Start chatting to Chat Hub now. You can ask anything.',
                      style: Styles.gothamMedium(
                        context,
                        color: Theme.of(context).hintColor,
                        fontSize: 14.sp,
                      ),
                      maxLine: 2,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  20.y,
                  Padding(
                    padding: EdgeInsets.only(left: 10.w, right: 10.w),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: AppText(
                        'Previous Chats',
                        style: Styles.gothamRegular(context,
                            color: Theme.of(context).hintColor),
                        textAlign: TextAlign.start,
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(left: 10.w, right: 10.w),
                    child: SizedBox(
                      width: 1.sw,
                      height: 200.h,
                      child: ListView.builder(
                        itemCount: users.length,
                        itemBuilder: (context, index) {
                          final user = users[index];
                          return Padding(
                            padding: EdgeInsets.only(top: 10.h),
                            child: ListTile(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10.r),
                              ),
                              style: ListTileStyle.list,
                              tileColor: Theme.of(context).brightness ==
                                      Brightness.dark
                                  ? Colors.white
                                  : blueColor,
                              title: AppText(
                                user.name,
                                style: Styles.gothamRegular(context,
                                    color: getTextColor(context)),
                              ),
                              subtitle: AppText(
                                user.lastMessage,
                                style: Styles.gothamMedium(context,
                                    color: getTextColor(context)),
                              ),
                              onTap: () {
                                setState(() {
                                  isChatting = true;
                                });
                              },
                            ),
                          );
                        },
                      ),
                    ),
                  )
                ],
              ),
            ),
            SizedBox(height: 10.h),
            GestureDetector(
              onTap: () {
                setState(() {
                  isChatting = true;
                });
              },
              child: Container(
                width: 1.sw,
                height: 50.h,
                margin: EdgeInsets.only(
                  left: 20.w,
                  right: 20.w,
                ),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Colors.white
                      : blueColor,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: AppText(
                  'Start Typing',
                  style: Styles.gothamMedium(context,
                      color: getTextColor(context), fontSize: 14.sp),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
