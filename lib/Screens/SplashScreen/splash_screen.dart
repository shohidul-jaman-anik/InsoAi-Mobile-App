
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:insurance_app/Screens/Application/Navigation/navigation.dart';
import 'package:insurance_app/Screens/OnBoarding/on_boarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    Future.delayed(Duration(
      milliseconds: 5000,
    ),
        (){
      Navigate.to(context, OnBoardingScreen());
        });
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: blueColor,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Stack(
          //   children: [
          //     // Align(
          //     //   alignment: Alignment.topLeft,
          //     //   child: Image.asset("Assets/Images/splash1.png"),
          //     // ),
          //     // Align(
          //     //   alignment: Alignment.bottomRight,
          //     //   child: Image.asset("Assets/Images/splash2.png"),
          //     // ),
          //     // Align(
          //     //   alignment: Alignment.center,
          //     //   child: Image.asset("Assets/Images/ason_text.png",
          //     //   color: Colors.white,height: 80.h,),
          //     // ),
          //   ],
          // ),
          Image.asset("assets/images/InsoLogo.png"),
        ],
      ),
    );
  }
}
