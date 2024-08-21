import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:insurance_app/Common/app_text.dart';
import 'package:insurance_app/Data/DataSources/Extensions/extensions.dart';
import 'package:insurance_app/Data/DataSources/text_styles.dart';
import 'package:insurance_app/Screens/Application/Navigation/navigation.dart';
import 'package:insurance_app/Screens/DashBoard/Home/Notifications/notification.dart';
import 'package:insurance_app/Screens/OnBoarding/on_boarding_screen.dart';

import 'Chat/chatting_screen.dart';
import 'Notifications/notifications.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
      body: Column(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: blueColor,
              ),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Positioned(
                      top: 20.h,
                      left: 0,
                      child: SvgPicture.asset("assets/images/Ellipse13.svg")),
                  Positioned(
                      top: 20.h,
                      left: 30.w,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppText("Welcome back",
                              style: Styles.gothamMedium(context,
                                  color: Colors.white.withOpacity(0.3),
                                  fontSize: 12.sp)),
                          AppText("Shane William",
                              style: Styles.gothamBold(context,
                                  color: Colors.white)),
                        ],
                      )),
                  Positioned(
                      top: 20.h,
                      right: 0,
                      child: SvgPicture.asset("assets/images/Ellipse11.svg")),
                  Positioned(
                    left: 20.w,
                    right: 20.w,
                    bottom: 30.h,
                    child: Container(
                      width: 1.sw,
                      height: 50.h,
                      decoration: BoxDecoration(color: Color(0xFFF8F7F7)),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          CircleAvatar(
                            radius: 20.r,
                            backgroundColor: Colors.white,
                            child: SvgPicture.asset("assets/images/card-receive.svg"),
                          ),
                          CircleAvatar(
                            radius: 20.r,
                            backgroundColor: Colors.white,
                            child: SvgPicture.asset("assets/images/card-send.svg"),
                          ),
                          CircleAvatar(
                            radius: 20.r,
                            backgroundColor: Colors.white,
                            child: SvgPicture.asset("assets/images/arrange-circle-2.svg"),
                          ),
                          CircleAvatar(
                            radius: 20.r,
                            backgroundColor: Colors.white,
                            child: SvgPicture.asset("assets/images/money-4.svg"),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Container(
              padding: EdgeInsets.only(
                top: 20.h,
                left: 20.w,
                right: 20.w
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      AppText("Your cards",
                          style: Styles.gothamBold(context,
                          color: Colors.black,fontSize: 19.sp)),
                      AppText("View all",
                          style: Styles.gothamMedium(context,
                              color: Colors.black,fontSize: 12.sp)),
                    ],
                  ),
                  10.y,
                  Container(
                    width: 1.sw,
                    height: 200.h,
                    decoration: BoxDecoration(
                      color: blueColor,
                    ),
                    child: Stack(
                      children: [
                        Positioned(
                          left: 0,
                            child: SvgPicture.asset("assets/images/Ellipse 114.svg")),
                        Stack(
                          children: [
                            Positioned(
                                right: 0,
                                child: SvgPicture.asset("assets/images/Ellipse 115.svg")),
                            Positioned(
                                right: 10.w,
                                top: 15.h,
                                child: SvgPicture.asset("assets/images/Logo.svg")),
                          ],
                        ),
                        Positioned(
                            top: 70.h,
                            left: 30.w,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                AppText("124 6282 292 201",
                                    style: Styles.gothamBold(context,
                                        color: Colors.white,
                                        fontSize: 12.sp)),
                                AppText("Credit card",
                                    style: Styles.gothamMedium(context,
                                        color: Colors.white,fontSize: 8.sp)),
                              ],
                            )),
                        Positioned(
                          right: 20.w,
                            left: 20.w,
                            bottom: 20.h,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                AppText("Shane william",
                                    style: Styles.gothamMedium(context,
                                        color: Colors.white,
                                        fontSize: 10.sp)),
                                AppText("12/25",
                                    style: Styles.gothamMedium(context,
                                        color: Colors.white,fontSize: 10.sp)),
                              ],
                            )),
                        Positioned(
                          right: -20.w,
                            bottom: -25.h,
                            child: Transform(
                          transform: Matrix4.identity()..translate(0.0, 0.0)..rotateZ(-0.52),
                          child: Text(
                            'Slashpay',
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.07000000029802322),
                              fontSize: 55.sp,
                              fontFamily: 'Clash Grotesk',
                              fontWeight: FontWeight.w500,
                              height: 0.h,
                            ),
                          ),
                        ))
                      ],
                    ),
                  ),

                  20.y,
                  AppText("Recent Transactions",
                      style: Styles.gothamBold(context,
                          color: Colors.black,fontSize: 19.sp)),

                  Expanded(
                    child: ListView.separated(
                      padding: EdgeInsets.only(
                        bottom: 15.h,
                      ),
                        itemBuilder: (context,index){
                      return ListTile(
                        leading: Image.asset(transactions[index].icon),
                        title: AppText(transactions[index].title,style:
                          Styles.gothamBold(context,
                          color: Colors.black),),
                          subtitle: AppText(transactions[index].date,style:
                            Styles.gothamMedium(context,fontSize: 8.sp),),
                          trailing: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 65.w,
                                height: 18.h,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(

                              border: Border.all(color: Colors.black)
                            ),
                            child: AppText( index==1? "Expense": "Income",style:
                              Styles.gothamMedium(context,color: index==1?Colors.red:Colors.black),),),
                              AppText("\$${transactions[index].amount}",  style: Styles.gothamRegular(context)),
                            ],
                          ),
                      );

                    },
                        separatorBuilder: (context,index){
                      return SizedBox(
                        height: 5.h,
                      );
                        },
                        itemCount: transactions.length),
                  )

                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class Transaction {
  final String icon;
  final String title;
  final String date;
  final double amount;

  Transaction(this.icon, this.title, this.date, this.amount);
}
 final List<Transaction> transactions =[
  Transaction("assets/images/arsal1.png", "Arsal samir", "25 June, 2022", 13.23),
   Transaction("assets/images/joshi1.png", "Joshi", "25 June, 2022", 20.23),
   Transaction("assets/images/arsal1.png", "Arsal samir", "25 June, 2022", 13.23),
];