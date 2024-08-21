import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:insurance_app/Common/custom_drop_down.dart';
import 'package:insurance_app/Data/DataSources/Extensions/extensions.dart';
import 'package:insurance_app/Data/DataSources/text_styles.dart';
import 'package:insurance_app/Screens/Application/Navigation/navigation.dart';
import 'package:insurance_app/Screens/DashBoard/Home/Chat/chatting_screen.dart';
import 'package:insurance_app/Screens/DashBoard/Home/Notifications/notification.dart';

import '../../../Common/image_widgets.dart';
import '../../OnBoarding/on_boarding_screen.dart';

class Insurance extends StatefulWidget {
  const Insurance({Key? key}) : super(key: key);

  @override
  State<Insurance> createState() => _InsuranceState();
}

class _InsuranceState extends State<Insurance> {
  String? insurance;
  static const insuranceLevelList = [
    "Auto",
    "Homeowners",
    "Renters",
    "Life",
    "Pet",
    "Motorcycle",
    "Boat",
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: Padding(
          padding: EdgeInsets.only(
            left: 15.w,
          ),
          child: GestureDetector(
            onTap: () {
              Navigate.to(context, ChattingScreen());
            },
            child: Image.asset(
              "assets/images/chatbot.png",
              height: 20.h,
              width: 20.w,
              fit: BoxFit.fitWidth,
            ),
          ),
        ),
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
                Navigate.to(context, NotificationScreen());
              },
              child: const Icon(
                Icons.notifications,
                color: Colors.white,
              ),
            ),
          )
        ],
      ),
      body: Padding(
        padding: EdgeInsets.only(
          left: 20.w,
          right: 20.w,
          top: 30.h,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            100.y,
            Center(
              child: Text("What type of insurance",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16.sp,
                  )),
            ),
            5.y,
            Center(
              child: Text("would you like to purchase?",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16.sp,
                  )),
            ),
            30.y,
            Center(
              child: DropdownButton(
                value: insurance,

                hint: Text(
                  'Select',
                  style: Styles.gothamRegular(context),
                ),
                icon: const Icon(
                  Icons.arrow_circle_down,
                  color: Colors.black,
                ),
                iconSize: 20,
                elevation: 16,
                dropdownColor: Colors.white,
                style: const TextStyle(color: Colors.black),
                underline: const SizedBox(),

                // validationText: "Please select insurance type",
                onChanged: (v) {
                  setState(() {
                    insurance = v;
                  });
                },
                items: insuranceLevelList
                    .map(
                      (e) => DropdownMenuItem(
                          value: e.toString(),
                          child: Text(
                            e.toString(),
                            style: Styles.gothamRegular(
                              context,
                            ),
                          )),
                    )
                    .toList(),
              ),
            ),
            50.y,
            Center(
              child: Image.asset(
                "assets/images/nextButton.png",
                height: 50.h,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
