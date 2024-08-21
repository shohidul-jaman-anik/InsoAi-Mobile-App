import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:insurance_app/Screens/DashBoard/Controller/bottom_nav_cubit.dart';
import 'package:insurance_app/Screens/DashBoard/Stock/Controller/profile_cubit.dart';
import 'package:insurance_app/Screens/Settings/Controller/setting_cubit.dart';
import 'package:insurance_app/Screens/SplashScreen/splash_screen.dart';

void main() {
  runApp(
      MultiBlocProvider(providers: [
        BlocProvider<BottomNavCubit>(create: (context) => BottomNavCubit()),
        BlocProvider<ProfileCubit>(create: (context) => ProfileCubit()),
        BlocProvider<SettingCubit>(create: (context) => SettingCubit()),
      ], child: const MyApp()),

      );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(

      builder: (context,child) {
        return const MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Flutter Demo',
          home: SplashScreen(),
        );
      }
    );
  }
}

