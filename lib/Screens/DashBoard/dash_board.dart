import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:insurance_app/Screens/DashBoard/Home/home_screen.dart';
import 'package:insurance_app/Screens/DashBoard/Insurance/insurance_screen.dart';
import 'package:insurance_app/Screens/DashBoard/Pet/pet_screen.dart';
import 'package:insurance_app/Screens/DashBoard/Profile/Profile/profile_setting.dart';
import 'package:insurance_app/Screens/DashBoard/Profile/profile.dart';
import 'package:insurance_app/Screens/DashBoard/Stock/stock.dart';
import 'package:insurance_app/Screens/OnBoarding/on_boarding_screen.dart';

import 'Controller/bottom_nav_cubit.dart';

class DashBoardScreen extends StatefulWidget {
  const DashBoardScreen({Key? key}) : super(key: key);

  @override
  State<DashBoardScreen> createState() => _DashBoardScreenState();
}

class _DashBoardScreenState extends State<DashBoardScreen> {
  final List<Widget> pages = [
    HomeScreen(),
    Insurance(),
    Stock(),
    SettingsScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    final theme  = Theme.of(context).brightness;
    return BlocBuilder<BottomNavCubit, int>(
  builder: (context, state) {
    return Scaffold(
      body: pages[state],
      bottomNavigationBar: Material(
        color: Colors.white,
        child: Theme(
          data: Theme.of(context).copyWith(
              canvasColor:
              theme == Brightness.light ? Colors.white : Colors.black),
          child: Padding(
            padding:  EdgeInsets.only(top: 10.h),
            child: BottomNavigationBar(
              selectedFontSize: 12.sp,
              unselectedFontSize: 12.sp,
              selectedLabelStyle: TextStyle(
                fontSize: 12.sp,
              ),

                unselectedLabelStyle: TextStyle(
                    fontSize: 12.sp
                ),
              selectedItemColor: Colors.white,
                unselectedItemColor: Colors.white,
                currentIndex: state,
                // selectedItemColor: getColor(context),
                type: BottomNavigationBarType.fixed,
                backgroundColor: blueColor,

                onTap: (index) {
                  context.read<BottomNavCubit>().updateIndex(index);
                },
                items: [
                  BottomNavigationBarItem(
                      icon: Padding(
                        padding: EdgeInsets.only(
                          bottom: 7.h,
                        ),
                        child: Icon(Icons.home,size: 25.r,),
                      ),
                      // Theme.of(context).brightness
                      //     ==Brightness.dark?Image.asset('assets/images/HomeWhite.png',height: 20.h,width: 20.w,fit: BoxFit.cover):
                      // Image.asset('assets/images/Home.png',height: 20.h,width: 20.w,fit: BoxFit.cover),
                      label: 'Home'),
                  BottomNavigationBarItem(
                      icon: Padding(
                        padding: EdgeInsets.only(
                          bottom: 8.h,
                          top: 3.h
                        ),
                        child: Image.asset("assets/images/umbrella.png",
                          color: Colors.white,height: 20.h,),
                      ),
                      // Theme.of(context).brightness
                      //     ==Brightness.dark?Image.asset('assets/images/ExchangeWhite.png',height: 20.h,width: 20.w,fit: BoxFit.cover):
                      // Image.asset('assets/images/Exchange.png',height: 20.h,width: 20.w,fit: BoxFit.cover),
                      label: 'Insurance'),

                  BottomNavigationBarItem(
                      icon: Padding(
                        padding: EdgeInsets.only(
                          bottom: 8.h,
                          top: 3.h

                        ),
                        child: Image.asset("assets/images/stock.png",
                          color: Colors.white,height: 20.h,),
                      ),
                      // Theme.of(context).brightness
                      //     ==Brightness.dark?Image.asset('assets/images/FoldersWhite.png',
                      //     height: 20.h,width: 20.w,fit: BoxFit.cover):
                      // Image.asset('assets/images/Folders.png',height: 20.h,width: 20.w,fit: BoxFit.cover,),
                      label: 'Stocks'),
                  BottomNavigationBarItem(
                      icon:Padding(
                        padding: EdgeInsets.only(
                            bottom: 11.h,
                            top: 4.h

                        ),
                        child: Image.asset("assets/images/profile.png",
                          color: Colors.white,height: 15.h,),
                      ),
                      // Theme.of(context).brightness
                      //     ==Brightness.dark?Image.asset('assets/images/ChatbotWhite.png',height: 20.h,width: 20.w,fit: BoxFit.cover):
                      // Image.asset('assets/images/Chatbot.png',height: 20.h,width: 20.w,fit: BoxFit.cover),
                      label: 'Profile'),

                ]),
          ),
        ),
      ),
    );
  },
);
  }
}
