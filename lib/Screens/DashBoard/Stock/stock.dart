// import 'dart:io';
//
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:insurance_app/Common/app_buttons.dart';
// import 'package:insurance_app/Common/app_text.dart';
// import 'package:insurance_app/Data/DataSources/Extensions/extensions.dart';
// import 'package:insurance_app/Data/DataSources/text_styles.dart';
// import 'package:insurance_app/Screens/DashBoard/Profile/Controller/profile_cubit.dart';
//
// enum AvatarOption {
//   male,
//   female
// }
//
// ValueNotifier<AvatarOption> genderNotifier = ValueNotifier(AvatarOption.male);
// class Profile extends StatefulWidget {
//   const Profile({Key? key}) : super(key: key);
//
//   @override
//   State<Profile> createState() => _ProfileState();
// }
//
// class _ProfileState extends State<Profile> {
//   bool isHovered= false;
//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilder<ProfileCubit, String>(
//   builder: (context, state) {
//     return Scaffold(
//       body: SingleChildScrollView(
//         child: Padding(padding: EdgeInsets.only(
//           top: 30.h,
//           right: 10.w,
//           left: 20.w,
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//
//             IconButton(onPressed: (){
//               print(state);
//               Navigator.of(context).pop();
//             }, icon: Icon(Icons.arrow_back_ios)),
//             AppText('Profile',  style: Styles.gothamRegular(context,
//             color: Theme.of(context).hintColor)),
// 10.y,
//            // state!=null?  ProfileAvatar(imagePath: state,):
//            // Image.asset('assets/images/person.png'),
//             MouseRegion(
//               onEnter: (_){
//                 setState(() {
//                   isHovered=true;
//                 });
//               },
//               onExit: (_){
//                 setState(() {
//                   isHovered=false;
//                 });
//               },
//               child: GestureDetector(
//                 onTap: (){
//                   print("Clicked");
//                   print(state);
//                   showAvatarSelectionDialog(context);
//                 },
//                 child: Container(
//
//                   width:80.w,
//                   height: 80.h,
//                   decoration: BoxDecoration(
//                     image: DecorationImage(image:state==""?
//                     AssetImage('assets/images/person.png') : AssetImage(state),
//                     fit: BoxFit.cover),
//                     shape: BoxShape.circle,
//                     border: Border.all(color: Colors.black)
//                   ),
//                   child:isHovered==true? Icon(Icons.image,color: Colors.white,):null,
//                 ),
//               ),
//             )
//
//           ],
//         ),),
//       ),
//     );
//   },
// );
//   }
//   void showAvatarSelectionDialog(BuildContext context) {
//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return BlocBuilder<ProfileCubit, String>(
//   builder: (context, state) {
//     return AlertDialog(
//           title: Text('Select Avatar'),
//           // content:
//       content: Container(
//         height: 370.h,
//         width: double.maxFinite,
//         child: Column(
//           children: [
//             ValueListenableBuilder(
//               valueListenable: genderNotifier,
//               builder: (context,state,child) {
//                 return Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Expanded(
//                       child: CustomButton(onTap: (){
//                         genderNotifier.value=AvatarOption.male;
//                       }, text: 'Male',
//                         textSize: 14.sp,
//
//                       bgColor: state==AvatarOption.male?Colors.black:Colors.white,
//                           textColor: state==AvatarOption.male?Colors.white:Colors.black,
//                         textFontWeight: FontWeight.normal,
//
//                       isBorder:false,
//                       ),
//                     ),
//                     5.x,
//                     Expanded(
//                       child: CustomButton(onTap: (){
//                         genderNotifier.value=AvatarOption.female;
//                       }, text: 'Female',
//                           textSize: 14.sp,
//                       bgColor: state==AvatarOption.female?Colors.black:Colors.white,
//                       textColor: state==AvatarOption.female?Colors.white:Colors.black,
//                       textFontWeight: FontWeight.normal,isBorder:false),
//                     ),
//                   ],
//                 );
//               }
//             ),
//             10.y,
//             ValueListenableBuilder(
//               valueListenable: genderNotifier,
//               builder: (context,state,child) {
//                 return Wrap(
//                   spacing: 10.0, // Adjust the spacing between avatars
//                   runSpacing: 10.0, // Adjust the spacing between rows
//                   children:state==AvatarOption.male? List.generate(maleAvatars.length, (index) {
//                     final avatarPath = maleAvatars[index]; // Change to femaleAvatars if needed
//                     return GestureDetector(
//                       onTap: () {
//                         context.read<ProfileCubit>().setAvatar(avatarPath);
//                         Navigator.of(context).pop();
//                       },
//                       child: CircleAvatar(
//                         backgroundImage: AssetImage(avatarPath),
//                         radius: 20.0, // Adjust the size of the avatars
//                       ),
//                     );
//                   }): List.generate(femaleAvatars.length, (index) {
//                     final avatarPath = femaleAvatars[index]; // Change to femaleAvatars if needed
//                     return GestureDetector(
//                       onTap: () {
//                         context.read<ProfileCubit>().setAvatar(avatarPath);
//                         Navigator.of(context).pop();
//                       },
//                       child: CircleAvatar(
//                         backgroundImage: AssetImage(avatarPath),
//                         radius: 20.0, // Adjust the size of the avatars
//                       ),
//                     );
//                   }),
//                 );
//               }
//             ),
//           ],
//         ),
//       ),
//         );
//   },
// );
//       },
//     );
//   }
// }
//
// List<String> femaleAvatars = [
//   'assets/FemaleAvatars/cute-girl.png',
//   'assets/FemaleAvatars/cute-girl copy.png',
//   'assets/FemaleAvatars/cute-girl copy 2.png',
//   'assets/FemaleAvatars/cute-girl copy 3.png',
//   'assets/FemaleAvatars/cute-girl copy 4.png',
//   'assets/FemaleAvatars/cute-girl copy 5.png',
//   'assets/FemaleAvatars/cute-girl copy 6.png',
//   'assets/FemaleAvatars/cute-girl copy 7.png',
//   'assets/FemaleAvatars/cute-girl copy 8.png',
//   'assets/FemaleAvatars/cute-girl copy 9.png',
//   'assets/FemaleAvatars/cute-girl copy 10.png',
//   'assets/FemaleAvatars/cute-girl copy 11.png',
//   'assets/FemaleAvatars/cute-girl copy 12.png',
//   'assets/FemaleAvatars/cute-girl copy 13.png',
//   'assets/FemaleAvatars/cute-girl copy 14.png',
//   'assets/FemaleAvatars/cute-girl copy 15.png',
//   'assets/FemaleAvatars/cute-girl copy 16.png',
//   'assets/FemaleAvatars/cute-girl copy 17.png',
//   'assets/FemaleAvatars/cute-girl copy 18.png',
//   'assets/FemaleAvatars/cute-girl copy 19.png',
//   'assets/FemaleAvatars/cute-girl copy 20.png',
//   'assets/FemaleAvatars/cute-girl copy 21.png',
//   'assets/FemaleAvatars/cute-girl copy 22.png',
//   'assets/FemaleAvatars/female-chef.png',
//   'assets/FemaleAvatars/female-doctor.png',
//   'assets/FemaleAvatars/female-engineer.png',
//   'assets/FemaleAvatars/female-farmer.png',
//   'assets/FemaleAvatars/female-firefighter.png',
//   'assets/FemaleAvatars/female-pilot.png',
//   'assets/FemaleAvatars/female-police.png',
//   'assets/FemaleAvatars/female-tourist.png',
//   'assets/FemaleAvatars/female-worker.png',
//   'assets/FemaleAvatars/girl-student.png',
//   'assets/FemaleAvatars/happy-girl.png',
//   'assets/FemaleAvatars/happy-woman.png',
//   'assets/FemaleAvatars/islamic-girl.png',
//   'assets/FemaleAvatars/muslim-girl.png',
//   'assets/FemaleAvatars/styl.png',
//   'assets/FemaleAvatars/wateriest.png',
//   'assets/FemaleAvatars/young-girl.png',
// ];
// List<String> maleAvatars = [
//   'assets/MaleAvatars/boy.png',
//   'assets/MaleAvatars/businessman.png',
//   'assets/MaleAvatars/businessman copy.png',
//   'assets/MaleAvatars/businessman copy 2.png',
//   'assets/MaleAvatars/businessman copy 3.png',
//   'assets/MaleAvatars/businessman copy 4.png',
//   'assets/MaleAvatars/businessman copy 5.png',
//   'assets/MaleAvatars/businessman copy 6.png',
//   'assets/MaleAvatars/businessman copy 7.png',
//   'assets/MaleAvatars/businessman copy 9.png',
//   'assets/MaleAvatars/cool-boy.png',
//   'assets/MaleAvatars/curly-hair-man.png',
//   'assets/MaleAvatars/fireman.png',
//   'assets/MaleAvatars/happy-boy.png',
//   'assets/MaleAvatars/happy-boy copy.png',
//   'assets/MaleAvatars/happy-man.png',
//   'assets/MaleAvatars/happy-man copy.png',
//   'assets/MaleAvatars/happy-man copy 2.png',
//   'assets/MaleAvatars/islamic-man.png',
//   'assets/MaleAvatars/male-caption.png',
//   'assets/MaleAvatars/male-chef.png',
//   'assets/MaleAvatars/male-engineer.png',
//   'assets/MaleAvatars/male-farmer.png',
//   'assets/MaleAvatars/male-police.png',
//   'assets/MaleAvatars/male-student.png',
//   'assets/MaleAvatars/male-surgeon.png',
//   'assets/MaleAvatars/male-tourist.png',
//   'assets/MaleAvatars/male-worker.png',
//   'assets/MaleAvatars/man.png',
//   'assets/MaleAvatars/muslim-boy.png',
//   'assets/MaleAvatars/stylist-boy.png',
//   'assets/MaleAvatars/teenage-boy.png',
//   'assets/MaleAvatars/thief.png',
//   'assets/MaleAvatars/waiter.png',
//   'assets/MaleAvatars/welder-man.png',
//   'assets/MaleAvatars/young-boy.png',
//   'assets/MaleAvatars/young-boy copy.png',
//   'assets/MaleAvatars/young-boy copy 2.png',
//   'assets/MaleAvatars/young-man.png',
//   'assets/MaleAvatars/young-man copy.png',
// ];
//
//
//
// class ProfileAvatar extends StatelessWidget {
//   final String imagePath; // This should be the file path from SharedPreferences
//
//   ProfileAvatar({required this.imagePath});
//
//   @override
//   Widget build(BuildContext context) {
//     return Image.file(
//       File(imagePath), // Construct a File object from the path
//       width: 80,
//       height: 80,
//       fit: BoxFit.cover,
//     );
//   }
// }
import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:insurance_app/Common/app_buttons.dart';
import 'package:insurance_app/Common/app_text.dart';
import 'package:insurance_app/Data/DataSources/Extensions/extensions.dart';
import 'package:insurance_app/Data/DataSources/text_styles.dart';
import 'package:insurance_app/Domain/ChartData/chart_data.dart';
import 'package:insurance_app/Screens/Application/Navigation/navigation.dart';
import 'package:insurance_app/Screens/DashBoard/Home/Chat/chatting_screen.dart';
import 'package:insurance_app/Screens/DashBoard/Home/Notifications/notification.dart';
import 'package:insurance_app/Screens/OnBoarding/on_boarding_screen.dart';
import 'package:insurance_app/Screens/Settings/Controller/setting_cubit.dart';
import 'package:insurance_app/Utils/utils.dart';
import 'package:intl/intl.dart';

import 'package:syncfusion_flutter_charts/charts.dart';


import '../../../../../main.dart';
import '../../../Common/custom_dropdown.dart';
enum TradeOptions {
  buy,sell
}
class User {
  final String name;
  final String lastMessage;

  User({required this.name, required this.lastMessage});
}
final ValueNotifier<TradeOptions> tradeOptions = ValueNotifier(TradeOptions.buy);
class Stock extends StatefulWidget {

  const Stock({Key? key}) : super(key: key);

  @override
  State<Stock> createState() => _StockState();
}

class _StockState extends State<Stock> {
  final priceController = TextEditingController();
  final nameController = TextEditingController();
  final sharesController = TextEditingController();
  var type;
  var duration;
  static const types = [
    "Market",
    "Limit",
  ];
  static const durations = [
    'Good Till Cancel',
    'End of Day',
  ];
  bool isChatting = false;
  final messageController = TextEditingController();
  final List<User> users = [
    User(name: 'John', lastMessage: 'Hi there!'),
    User(name: 'Alice', lastMessage: 'Hello!'),
    // Add more users with last messages here
  ];

  TabBar _tabBar = TabBar(
      labelColor: Colors.white,
      labelStyle: TextStyle(
          fontSize: 10.sp,
        color: Colors.white
      ),
      tabs: [
        Tab(
          text: "Portfolio",
        ),
        Tab(
          text: "Watchlist",
        ),
        Tab(
          text: "Trade",
        ),
        Tab(
          text: "Research",
        ),
        Tab(
          text: "Account",
        ),
      ]);

  @override
  Widget build(BuildContext context) {
final theme=Theme.of(context).brightness;
    return  WillPopScope(
      onWillPop: () async {
        if (isChatting) {
          setState(() {
            isChatting = false;
          });
          return false;
        } else {
          return true;
        }
      },
      child: BlocBuilder<SettingCubit, int>(
        builder: (context, state) {
          return
            DefaultTabController(
              length: 5,

              child: Scaffold(
              appBar: AppBar(

                bottom: PreferredSize(preferredSize: _tabBar.preferredSize,

                    child: ColoredBox(
                        color: blueColor,
                        child: _tabBar)) ,
                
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

              body: TabBarView(children: [
                SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      10.y,

                      Container(
                        width: 1.sw,
                        height: 50.h,
                        alignment: Alignment.centerRight,
                        margin: EdgeInsets.only(
                          left: 10.w,
                          right: 10.w,
                        ),
                        decoration: BoxDecoration(
                          color: Theme.of(context).brightness==Brightness.dark?
                          Colors.white:blueColor,
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        child: TextFormField(
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: 'Search Stocks',
                            hintStyle: Styles.gothamMedium(context,
                                color: getTextColor(context)),
                            prefixIcon: Icon(
                              Icons.search,
                              color: getTextColor(context),
                            ),
                          ),
                        ),
                      ),
                      20.y,
                      SizedBox(
                        width: 1.sw,
                        height: 1.sh - 300.h,
                        child: ListView.separated(
                            padding: EdgeInsets.only(
                              right: 10.w,
                              left: 10.w,
                              bottom: 10.h,
                            ),
                            itemBuilder: (context, index) {
                              return Container(
                                width: 1.sw,
                                height: 70.h,
                                padding: EdgeInsets.only(
                                  left: 10.w,
                                  right: 10.w,
                                  top: 5.h,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10.r),
                                  color: Theme.of(context).brightness==Brightness.dark?
                                  Colors.white:blueColor,
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        CircleAvatar(
                                          backgroundColor:
                                          Theme
                                              .of(context)
                                              .brightness ==
                                              Brightness.dark
                                              ? Color(0xFF3A3A3A)
                                              : Colors.white,
                                          child: SvgPicture.asset(
                                            Utils.watchListDataFolder[index].icon,
                                            height: index == 2 ? 20.h : 20.h,
                                          ),
                                        ),
                                        10.x,
                                        Column(
                                          mainAxisAlignment:
                                          MainAxisAlignment.center,
                                          crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                          children: [
                                            AppText(
                                                Utils.watchListDataFolder[index]
                                                    .title,
                                                style: Styles.gothamMedium(
                                                    context,
                                                    color: getTextColor(context),
                                                    fontSize: 14.sp)),
                                            AppText(
                                                '\$${Utils
                                                    .watchListDataFolder[index]
                                                    .amount}',
                                                style: Styles.gothamMedium(
                                                    context,
                                                    color: getTextColor(context),
                                                    fontSize: 14.sp)),
                                          ],
                                        ),
                                        20.x,
                                        Container(
                                          height: 100.h,
                                          width: 100.w,
                                          decoration: BoxDecoration(
                                              color:
                                              Theme
                                                  .of(context)
                                                  .brightness ==
                                                  Brightness.dark
                                                  ? Colors.white
                                                  : blueColor
                                          ),
                                          child: SfCartesianChart(
                                            primaryXAxis: NumericAxis(
                                              // Other axis properties...
                                              isVisible: false,
                                              majorGridLines:
                                              MajorGridLines(width: 0),
                                              // Set width to 0 to hide major grid lines
                                              minorGridLines: MinorGridLines(
                                                  width:
                                                  0), // Set width to 0 to hide minor grid lines
                                            ),
                                            plotAreaBorderWidth: 0,
                                            primaryYAxis: NumericAxis(
                                              axisLine: AxisLine(
                                                  color: Colors.transparent,

                                                  width: 0.w),
                                              isVisible: false,
                                              majorGridLines: MajorGridLines(
                                                  width: 1,
                                                  // Adjust the width of the grid lines as needed
                                                  dashArray: <double>[8, 6],
                                                  // Set dashArray to make the grid lines dotted
                                                  color: index.isEven
                                                      ? Colors.red
                                                      : Colors.green),
                                            ),
                                            series: <ChartSeries>[
                                              // Renders line chart

                                              LineSeries<ChartData, int>(
                                                markerSettings: MarkerSettings(
                                                    borderColor: Colors.green
                                                        .withOpacity(0.5),
                                                    // Color of the shadow (adjust opacity as needed)
                                                    borderWidth: 3.0,
                                                    shape: DataMarkerType.circle),
                                                color: index.isEven
                                                    ? Colors.red
                                                    : Colors.green,
                                                dataSource: Utils.chartDataHere,
                                                xValueMapper:
                                                    (ChartData data, _) => data.x,
                                                yValueMapper:
                                                    (ChartData data, _) => data.y,
                                              ),
                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                    Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      crossAxisAlignment: CrossAxisAlignment.end,
                                      children: [
                                        AppText(
                                            Utils.watchListDataFolder[index]
                                                .subTitle,
                                            style: Styles.gothamRegular(context,
                                                color: getTextColor(context))),
                                        AppText(
                                            Utils.watchListDataFolder[index]
                                                .percentage,
                                            style: Styles.gothamMedium(context,
                                                color: getTextColor(context))),
                                      ],
                                    )
                                  ],
                                ),
                              );
                            },
                            separatorBuilder: (context, index) {
                              return SizedBox(
                                height: 10.h,
                              );
                            },
                            itemCount: Utils.watchListDataFolder.length),
                      )
                    ],
                  ),
                ),
                SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      10.y,

                      Container(
                        width: 1.sw,
                        height: 50.h,
                        alignment: Alignment.centerRight,
                        margin: EdgeInsets.only(
                          left: 10.w,
                          right: 10.w,
                        ),
                        decoration: BoxDecoration(
                          color: Theme.of(context).brightness==Brightness.dark?
                          Colors.white:blueColor,
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        child: TextFormField(
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: 'Search Stocks',
                            hintStyle: Styles.gothamMedium(context,
                                color: getTextColor(context)),
                            prefixIcon: Icon(
                              Icons.search,
                              color: getTextColor(context),
                            ),
                          ),
                        ),
                      ),
                      20.y,
                      SizedBox(
                        width: 1.sw,
                        height: 1.sh - 300.h,
                        child: ListView.separated(
                            padding: EdgeInsets.only(
                              right: 10.w,
                              left: 10.w,
                              bottom: 10.h,
                            ),
                            itemBuilder: (context, index) {
                              return Container(
                                width: 1.sw,
                                height: 70.h,
                                padding: EdgeInsets.only(
                                  left: 10.w,
                                  right: 10.w,
                                  top: 5.h,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10.r),
                                  color: Theme.of(context).brightness==Brightness.dark?
                                  Colors.white:blueColor,
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        CircleAvatar(
                                          backgroundColor:
                                          Theme
                                              .of(context)
                                              .brightness ==
                                              Brightness.dark
                                              ? Color(0xFF3A3A3A)
                                              : Colors.white,
                                          child: SvgPicture.asset(
                                            Utils.watchListDataFolder[index].icon,
                                            height: index == 2 ? 20.h : 20.h,
                                          ),
                                        ),
                                        10.x,
                                        Column(
                                          mainAxisAlignment:
                                          MainAxisAlignment.center,
                                          crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                          children: [
                                            AppText(
                                                Utils.watchListDataFolder[index]
                                                    .title,
                                                style: Styles.gothamMedium(
                                                    context,
                                                    color: getTextColor(context),
                                                    fontSize: 14.sp)),
                                            AppText(
                                                '\$${Utils
                                                    .watchListDataFolder[index]
                                                    .amount}',
                                                style: Styles.gothamMedium(
                                                    context,
                                                    color: getTextColor(context),
                                                    fontSize: 14.sp)),
                                          ],
                                        ),
                                        20.x,
                                        Container(
                                          height: 100.h,
                                          width: 100.w,
                                          decoration: BoxDecoration(
                                              color:
                                              Theme
                                                  .of(context)
                                                  .brightness ==
                                                  Brightness.dark
                                                  ? Colors.white
                                                  : blueColor
                                          ),
                                          child: SfCartesianChart(
                                            primaryXAxis: NumericAxis(
                                              // Other axis properties...
                                              isVisible: false,
                                              majorGridLines:
                                              MajorGridLines(width: 0),
                                              // Set width to 0 to hide major grid lines
                                              minorGridLines: MinorGridLines(
                                                  width:
                                                  0), // Set width to 0 to hide minor grid lines
                                            ),
                                            plotAreaBorderWidth: 0,
                                            primaryYAxis: NumericAxis(
                                              axisLine: AxisLine(
                                                  color: Colors.transparent,

                                                  width: 0.w),
                                              isVisible: false,
                                              majorGridLines: MajorGridLines(
                                                  width: 1,
                                                  // Adjust the width of the grid lines as needed
                                                  dashArray: <double>[8, 6],
                                                  // Set dashArray to make the grid lines dotted
                                                  color: index.isEven
                                                      ? Colors.red
                                                      : Colors.green),
                                            ),
                                            series: <ChartSeries>[
                                              // Renders line chart

                                              LineSeries<ChartData, int>(
                                                markerSettings: MarkerSettings(
                                                    borderColor: Colors.green
                                                        .withOpacity(0.5),
                                                    // Color of the shadow (adjust opacity as needed)
                                                    borderWidth: 3.0,
                                                    shape: DataMarkerType.circle),
                                                color: index.isEven
                                                    ? Colors.red
                                                    : Colors.green,
                                                dataSource: Utils.chartDataHere,
                                                xValueMapper:
                                                    (ChartData data, _) => data.x,
                                                yValueMapper:
                                                    (ChartData data, _) => data.y,
                                              ),
                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                    Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      crossAxisAlignment: CrossAxisAlignment.end,
                                      children: [
                                        AppText(
                                            Utils.watchListDataFolder[index]
                                                .subTitle,
                                            style: Styles.gothamRegular(context,
                                                color: getTextColor(context))),
                                        AppText(
                                            Utils.watchListDataFolder[index]
                                                .percentage,
                                            style: Styles.gothamMedium(context,
                                                color: getTextColor(context))),
                                      ],
                                    )
                                  ],
                                ),
                              );
                            },
                            separatorBuilder: (context, index) {
                              return SizedBox(
                                height: 10.h,
                              );
                            },
                            itemCount: Utils.watchListDataFolder.length),
                      )
                    ],
                  ),
                ),

                SingleChildScrollView(
                  child: Column(
                    children: [
                      ValueListenableBuilder(
                          valueListenable: tradeOptions,
                          builder: (context,state,child) {
                            return Row(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Expanded(

                                  child: GestureDetector(
                                    onTap: (){
                                      tradeOptions.value=TradeOptions.buy;
                                    },
                                    child: Container(
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        border:Border(
                                            top: BorderSide(color: Colors.transparent),
                                            left: BorderSide(color: Colors.transparent),
                                            bottom:  BorderSide(color:blueColor,
                                                width: state==TradeOptions.buy? 2.0:1.0)
                                        ),

                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: AppText('BUY',
                                          style: Styles.gothamMedium(context,
                                              color: Theme.of(context).hintColor),),
                                      ),
                                    ),
                                  ),),
                                Container(
                                  height: 35.h,
                                  width: 1.w,
                                  decoration: BoxDecoration(
                                      color: Colors.black
                                  ),

                                ),
                                Expanded(

                                    child: GestureDetector(
                                      onTap: (){
                                        tradeOptions.value=TradeOptions.sell;
                                      },
                                      child: Container(
                                        alignment: Alignment.center,
                                        decoration: BoxDecoration(

                                          border:Border(
                                              top: BorderSide(color: Colors.transparent),
                                              right: BorderSide(color: Colors.transparent),
                                              bottom:  BorderSide(color:blueColor,
                                                  width:state==TradeOptions.sell? 2.0:1.0)
                                          ),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: AppText('SELL',
                                            style: Styles.gothamMedium(context,
                                                color: Theme.of(context).hintColor),),
                                        ),
                                      ),
                                    ))
                              ],
                            );
                          }
                      ),

                      ValueListenableBuilder(valueListenable:
                      tradeOptions, builder: (context,state,child){
                        return  state==TradeOptions.buy?
                        _buildBuyContents(context, theme)
                            :_buildSellContents(context, theme);
                      })
                    ],
                  ),
                ),
                isChatting
                    ? Column(

                  children: [
                    Expanded(
                      child: Column(
                        children: [
                          Image.asset('assets/images/chat.png',color:
                          Theme.of(context).brightness==Brightness.dark?Colors.white:Colors.black,
                            height: 30.h,),

                          AppText('Chat Hub', style: Styles.gothamRegular(context,color:
                          Theme.of(context).hintColor,fontStyle: FontStyle.italic,
                              fontSize: 12.sp)),
                          Align(
                              alignment: Alignment.centerRight,
                              child: Container(
                                margin: EdgeInsets.only(
                                  right: 10.w,
                                ),
                                alignment: Alignment.center,
                                width: 100.w,
                                height: 40.h,
                                decoration: BoxDecoration(
                                    color: blueColor,

                                    borderRadius: BorderRadius.only(
                                      topRight: Radius.circular(10.r),
                                      topLeft: Radius.circular(10.r),
                                      bottomLeft: Radius.circular(10.r),
                                    )
                                ),
                                child: AppText('Hi There',style:
                                Styles.gothamMedium(context,color:
                                getTextColor(context),),),
                              )
                          ),
                        ],
                      ),
                    ),
                    _buildMessageInput()
                  ],
                )
                    : _buildWelcomeScreen(),
                Padding(
                  padding: EdgeInsets.only(
                    left: 10.w,
                    right: 10.w,
                    top: 20.h,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 20.w,
                          vertical: 20.h,
                        ),
                        width: 1.sw,
                        height: 180.h,
                        decoration: BoxDecoration(
                          color: Theme.of(context).brightness==Brightness.dark?
                          Colors.white:blueColor,
                          borderRadius: BorderRadius.circular(10.r),

                        ),

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppText('Total Balance', style: Styles.gothamRegular(context,
                                color: getTextColor(context),
                                fontSize: 14.sp)),

                            Text.rich(
                              TextSpan(
                                children: [
                                  TextSpan(
                                    text: '\$12,031,82.',
                                    style:Styles.gothamBold(context,
                                        color: getTextColor(context),
                                        fontSize: 32.sp),
                                  ),

                                  TextSpan(
                                    text: ' 20',
                                    style:Styles.gothamRegular(context,
                                        color: getTextColor(context),fontSize: 14.sp),
                                  ),
                                ],
                              ),
                            ),

                            30.y,

                            Container(
                              padding: EdgeInsets.only(
                                right: 10.w,
                                left: 10.w,
                              ),
                              width: 1.sw,
                              height: 40.h,
                              decoration: BoxDecoration(
                                  color: Theme.of(context).brightness==Brightness.dark?
                                  Colors.black:Colors.white,
                                  borderRadius: BorderRadius.circular(
                                    10.r,
                                  )
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  AppText('Total Profit', style: Styles.gothamRegular(context,
                                      color: Theme.of(context).brightness==Brightness.dark?
                                      Colors.white
                                          :Colors.black,
                                      fontSize: 14.sp)),
                                  AppText('\$1,208.24', style:Styles.gothamBold(context,
                                      color: Theme.of(context).brightness==Brightness.dark?
                                      Colors.white
                                          :Colors.black,
                                      fontSize: 14.sp))
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                      20.y,

                      Text("Recent Transactions", style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16.sp,
                      )),
                      20.y,
                      SizedBox(
                        height: 200.h,
                        child: ListView.separated(
                            shrinkWrap: true,
                            padding: EdgeInsets.only(
                            ),
                            itemBuilder:
                                (context,index){
                              return SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(

                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    AppText(tradeHistoryData[index].name, style: Styles.gothamMedium(context,
                                        color: Theme.of(context).hintColor)),
                                    20.x,
                                    AppText(tradeHistoryData[index].order, style: Styles.gothamMedium(context,
                                        color: Theme.of(context).hintColor)),
                                    20.x,
                                    Padding(
                                      padding:  EdgeInsets.only(left: 15.w),
                                      child: AppText(tradeHistoryData[index].price, style: Styles.gothamMedium(context,
                                          color: Theme.of(context).hintColor)),
                                    ),
                                    20.x,
                                    Padding(
                                      padding:  EdgeInsets.only(left: 10.w),
                                      child: AppText(tradeHistoryData[index].quantity.toString(), style: Styles.gothamMedium(context,
                                          color: Theme.of(context).hintColor)),
                                    ),
                                    20.x,
                                    Padding(
                                      padding:  EdgeInsets.only(left:
                                      30.w,),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          AppText(DateFormat('MMM d, y').format(
                                              tradeHistoryData[index].timestamp
                                          ),style: Styles.gothamMedium(context,
                                              color: Theme.of(context).hintColor)),
                                          AppText(DateFormat('h:mm a').format(
                                              tradeHistoryData[index].timestamp
                                          ),style: Styles.gothamMedium(context,
                                              color: Theme.of(context).hintColor)),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }, separatorBuilder: (context,index){
                          return const Divider(
                            color: Colors.black,
                          );
                        }, itemCount: tradeHistoryData.length),
                      )
                    ],
                  ),
                ),

              ]),
          ),
            );
        },
      ),
    );
  }
  _buildBuyContents(BuildContext context,theme){
    return Padding(padding: EdgeInsets.only(
        top: 20.h,
        left: 20.w,
        right: 20.w
    ),
      child: Form(child: SingleChildScrollView(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //   children: [
            //     Row(
            //       children: [
            //         AppText('At Price', style: Styles.gothamMedium(context,
            //             color: Theme.of(context).hintColor)),
            //         5.x,
            //         Container(
            //           height: 20.h,
            //           width: 1.w,
            //           decoration: BoxDecoration(
            //               color: Colors.black
            //           ),
            //         ),
            //         5.x,
            //         AppText('0.09%', style: Styles.gothamMedium(context,
            //             color: Colors.green)),
            //       ],
            //     ),
            //     AppText('INR', style: Styles.gothamMedium(context,
            //     color: Theme.of(context).hintColor)),
            //   ],
            // ),
            AppText('Name', style: Styles.gothamMedium(context,
                color: Theme.of(context).hintColor)),
            10.y,

            TextFormField(
              controller: nameController,
              keyboardType: TextInputType.visiblePassword,
              decoration: InputDecoration(
                hintText: 'Name',
                labelStyle: Styles.gothamMedium(context,color: Theme.of(context).hintColor.withOpacity(0.3) ),
                hintStyle:Styles.gothamMedium(context,color:  Theme.of(context).hintColor.withOpacity(0.3)),
                fillColor: theme==Brightness.dark? const Color(0xFF222222):const Color(0xFFF4F4F4),

                filled: true,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.r),
                    borderSide: BorderSide(color: Theme.of(context).hintColor)
                ),
                focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.r),
                    borderSide: BorderSide(color: Theme.of(context).hintColor,width: 2.0)
                ),
              ),
            ),
            5.y,

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AppText('Price', style: Styles.gothamMedium(context,
                    color: Theme.of(context).hintColor)),
                // AppText('BTC', style: Styles.gothamMedium(context,
                //     color: Theme.of(context).hintColor)),
              ],
            ),
            10.y,
            TextFormField(
              controller: priceController,
              keyboardType: TextInputType.visiblePassword,
              decoration: InputDecoration(
                hintText: 'Price',
                labelStyle: Styles.gothamMedium(context,color: Theme.of(context).hintColor.withOpacity(0.3) ),
                hintStyle:Styles.gothamMedium(context,color:  Theme.of(context).hintColor.withOpacity(0.3)),
                fillColor: theme==Brightness.dark? const Color(0xFF222222):const Color(0xFFF4F4F4),

                filled: true,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.r),
                    borderSide: BorderSide(color: Theme.of(context).hintColor)
                ),
                focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.r),
                    borderSide: BorderSide(color: Theme.of(context).hintColor,width: 2.0)
                ),
              ),
            ),
            5.y,
            AppText('Shares', style: Styles.gothamMedium(context,
                color: Theme.of(context).hintColor)),
            10.y,

            TextFormField(
              controller: sharesController,
              keyboardType: TextInputType.visiblePassword,
              decoration: InputDecoration(
                hintText: 'Shares',
                labelStyle: Styles.gothamMedium(context,color: Theme.of(context).hintColor.withOpacity(0.3) ),
                hintStyle:Styles.gothamMedium(context,color:  Theme.of(context).hintColor.withOpacity(0.3)),
                fillColor: theme==Brightness.dark? const Color(0xFF222222):const Color(0xFFF4F4F4),

                filled: true,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.r),
                    borderSide: BorderSide(color: Theme.of(context).hintColor)
                ),
                focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.r),
                    borderSide: BorderSide(color: Theme.of(context).hintColor,width: 2.0)
                ),
              ),
            ),

            5.y,
            AppText('Type', style: Styles.gothamMedium(context,
                color: Theme.of(context).hintColor)),
            CustomDropDownWidget(
              hMargin: 0,
              vMargin: 8,
              hintText:'Select',
              value: type,
              // validationText: AppStrings.selectPlayerLevel,
              validationText: 'select',
              onChanged: (v) {
                setState(() {
                  type = v;
                });
              },
              itemsMap: types
                  .map(
                    (e) => DropdownMenuItem(
                    value: e.toString(),
                    child: Text(
                      e.toString(),
                      style: Styles.gothamMedium(
                        context,
                      ),
                    )),
              )
                  .toList(), prefixIcon: null,
            ),
            10.y,
            AppText('Duration', style: Styles.gothamMedium(context,
                color: Theme.of(context).hintColor)),
            CustomDropDownWidget(
              hMargin: 0,
              vMargin: 8,
              hintText:'Select',
              value: duration,
              // validationText: AppStrings.selectPlayerLevel,
              validationText: 'select',
              onChanged: (v) {
                setState(() {
                  duration = v;
                });
              },
              itemsMap: durations
                  .map(
                    (e) => DropdownMenuItem(
                    value: e.toString(),
                    child: Text(
                      e.toString(),
                      style: Styles.gothamMedium(
                        context,
                      ),
                    )),
              )
                  .toList(), prefixIcon: null,
            ),

            5.y,
            CustomButton(onTap: (){
              _showBuyConfirmationDialog(context);
            }, text: 'Buy',
                bgColor: blueColor,isBorder:false),
          ],
        ),
      )),);

  }
  Widget _buildWelcomeScreen() {
    return BlocBuilder<SettingCubit, int>(
      builder: (context, state) {
        return Stack(

          children: [
            Center(
              child: Column(

                children: [
                  Image.asset('assets/images/chat.png',color:
                  Theme.of(context).brightness==Brightness.dark?Colors.white:Colors.black,),
                  AppText('Welcome to', style: Styles.gothamMedium(context,color:
                  Theme.of(context).hintColor)),
                  AppText('Chat Hub', style: Styles.gothamRegular(context,color:
                  Theme.of(context).hintColor,fontStyle: FontStyle.italic)),
                  10.y,
                  SizedBox(
                    width: 200.w,
                    child: AppText('Start chatting to Chat Hub now. You can ask anything.',
                      style: Styles.gothamMedium(context,color:
                      Theme.of(context).hintColor,fontSize: 14.sp,),
                      maxLine: 2,textAlign: TextAlign.center,),
                  ),
                  20.y,
                  Padding(
                    padding: EdgeInsets.only(left: 10.w,right:
                    10.w),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: AppText('Previous Chats', style: Styles.gothamRegular(context,color:
                      Theme.of(context).hintColor) ,textAlign: TextAlign.start,),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(left: 10.w,right:
                    10.w),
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
                              tileColor: Theme.of(context).brightness==Brightness.dark?
                              Colors.white:blueColor,
                              title: AppText(user.name,style: Styles.gothamRegular(context,
                                  color: getTextColor(context)) ,),
                              subtitle: AppText(user.lastMessage,style: Styles.gothamMedium(context,
                                  color: getTextColor(context)) ,),
                              onTap: () {
                                setState(() {
                                  isChatting=true;
                                });
                              },
                            ),
                          );
                        },
                      ),
                    ),
                  )],
              ),
            ),
            SizedBox(height: 10.h),
            Positioned(
              bottom: 20.h,
              left: 10.w,
              right: 10.w,
              child: GestureDetector(
                onTap: (){
                  setState(() {
                    isChatting=true;
                  });
                },
                child: Container(
                  width: 1.sw,
                  height: 50.h,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Theme.of(context).brightness==Brightness.dark?
                    Colors.white:blueColor,
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: AppText('Start Typing',style: Styles.gothamMedium(context,
                      color: getTextColor(context),fontSize: 14.sp),
                  ),
                ),
              ) ,
            ),
          ],
        );
      },
    );
  }

  Widget _buildMessageInput() {
    return BlocBuilder<SettingCubit, int>(
      builder: (context, state) {
        return Container(

          padding: EdgeInsets.all(10.w),
          color: Colors.white,
          child: Row(
            children: [
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).brightness==Brightness.dark?
                    Colors.white:Color(state),
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 16, right: 8.0),
                    child: TextField(
                      style: Styles.gothamMedium(context,color: getTextColor(context,)),
                      controller: messageController,
                      decoration: InputDecoration(

                        hintText: 'Ask anything ',
                        hintStyle: Styles.gothamMedium(context,color: getTextColor(context)),
                        labelStyle: Styles.gothamMedium(context,color: getTextColor(context)),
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
                  color: Theme.of(context).brightness==Brightness.dark?
                  Colors.white:Color(state),
                ),
                padding: const EdgeInsets.symmetric(
                    horizontal: 7.0, vertical: 8.0),
                child: SvgPicture.asset('assets/icons/send.svg',
                  color:getIconColor(context),height: 30.h,width: 30.w,)
                ,
              ),
            ],
          ),
        );
      },
    );
  }
  _buildSellContents(BuildContext context,theme){
    return Padding(padding: EdgeInsets.only(
        top: 20.h,
        left: 20.w,
        right: 20.w
    ),
      child: Form(child: Column(crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText('Name', style: Styles.gothamMedium(context,
              color: Theme.of(context).hintColor)),
          10.y,

          TextFormField(
            controller: priceController,
            keyboardType: TextInputType.visiblePassword,
            decoration: InputDecoration(
              hintText: 'Name',
              labelStyle: Styles.gothamMedium(context,color: Theme.of(context).hintColor ),
              hintStyle:Styles.gothamMedium(context,color:  Theme.of(context).hintColor),
              fillColor: theme==Brightness.dark? const Color(0xFF222222):const Color(0xFFF4F4F4),

              filled: true,
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.r),
                  borderSide: BorderSide(color: Theme.of(context).hintColor)
              ),
              focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.r),
                  borderSide: BorderSide(color: Theme.of(context).hintColor,width: 2.0)
              ),
            ),
          ),
          5.y,

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AppText('Price', style: Styles.gothamMedium(context,
                  color: Theme.of(context).hintColor)),
              // AppText('BTC', style: Styles.gothamMedium(context,
              //     color: Theme.of(context).hintColor)),
            ],
          ),
          10.y,
          TextFormField(
            controller: priceController,
            keyboardType: TextInputType.visiblePassword,
            decoration: InputDecoration(
              hintText: 'Price',
              labelStyle: Styles.gothamMedium(context,color: Theme.of(context).hintColor ),
              hintStyle:Styles.gothamMedium(context,color:  Theme.of(context).hintColor),
              fillColor: theme==Brightness.dark? const Color(0xFF222222):const Color(0xFFF4F4F4),

              filled: true,
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.r),
                  borderSide: BorderSide(color: Theme.of(context).hintColor)
              ),
              focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.r),
                  borderSide: BorderSide(color: Theme.of(context).hintColor,width: 2.0)
              ),
            ),
          ),
          5.y,
          AppText('Shares', style: Styles.gothamMedium(context,
              color: Theme.of(context).hintColor)),
          10.y,

          TextFormField(
            controller: priceController,
            keyboardType: TextInputType.visiblePassword,
            decoration: InputDecoration(
              hintText: 'Shares',
              labelStyle: Styles.gothamMedium(context,color: Theme.of(context).hintColor ),
              hintStyle:Styles.gothamMedium(context,color:  Theme.of(context).hintColor),
              fillColor: theme==Brightness.dark? const Color(0xFF222222):const Color(0xFFF4F4F4),

              filled: true,
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.r),
                  borderSide: BorderSide(color: Theme.of(context).hintColor)
              ),
              focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.r),
                  borderSide: BorderSide(color: Theme.of(context).hintColor,width: 2.0)
              ),
            ),
          ),

          5.y,
          AppText('Type', style: Styles.gothamMedium(context,
              color: Theme.of(context).hintColor)),
          CustomDropDownWidget(
            hMargin: 0,
            vMargin: 8,
            hintText:'Type',
            value: type,
            // validationText: AppStrings.selectPlayerLevel,
            validationText: 'select type',
            onChanged: (v) {
              setState(() {
                type = v;
              });
            },
            itemsMap: types
                .map(
                  (e) => DropdownMenuItem(
                  value: e.toString(),
                  child: Text(
                    e.toString(),
                    style: Styles.gothamMedium(
                      context,
                    ),
                  )),
            )
                .toList(),
            prefixIcon: null,
          ),
          10.y,
          AppText('Duration', style: Styles.gothamMedium(context,
              color: Theme.of(context).hintColor)),
          CustomDropDownWidget(
            hMargin: 0,
            vMargin: 8,
            hintText:'Duration',
            value: duration,
            // validationText: AppStrings.selectPlayerLevel,
            validationText: 'select Duration',
            onChanged: (v) {
              setState(() {
                duration = v;
              });
            },
            itemsMap: durations
                .map(
                  (e) => DropdownMenuItem(
                  value: e.toString(),
                  child: Text(
                    e.toString(),
                    style: Styles.gothamMedium(
                      context,
                    ),
                  )),
            )
                .toList(), prefixIcon: null,
          ),
          5.y,

          CustomButton(onTap: (){
            _showSellConfirmationDialog(context);
          }, text: 'Sell',
              bgColor: blueColor,isBorder:false)
        ],
      )),);
  }


  void _showBuyConfirmationDialog(BuildContext context) {
    // Get the field values
    String name = nameController.text;
    String price = priceController.text;
    String shares = sharesController.text;
    String type = this.type ?? "N/A"; // Replace "N/A" with a default value
    String duration = this.duration ?? "N/A"; // Replace "N/A" with a default value

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          content: IntrinsicWidth(
            stepWidth:1.sw,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                AppText('Preview Order', style: Styles.gothamBold(context,
                    color: Theme.of(context).hintColor)),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppText('Name', style: Styles.gothamMedium(context,
                        color: Theme.of(context).hintColor)),
                    AppText(name??"N/A", style: Styles.gothamMedium(context,
                        color: Theme.of(context).hintColor)),
                  ],
                ),
                10.y,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppText('Price', style: Styles.gothamMedium(context,
                        color: Theme.of(context).hintColor)),
                    AppText(price, style: Styles.gothamMedium(context,
                        color: Theme.of(context).hintColor)),
                  ],
                ),
                10.y,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppText('Shares', style: Styles.gothamMedium(context,
                        color: Theme.of(context).hintColor)),
                    AppText(price, style: Styles.gothamMedium(context,
                        color: Theme.of(context).hintColor)),
                  ],
                ),
                10.y,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppText('Type', style: Styles.gothamMedium(context,
                        color: Theme.of(context).hintColor)),
                    AppText(type, style: Styles.gothamMedium(context,
                        color: Theme.of(context).hintColor)),
                  ],
                ),
                10.y,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppText('Duration', style: Styles.gothamMedium(context,
                        color: Theme.of(context).hintColor)),
                    AppText(duration, style: Styles.gothamMedium(context,
                        color: Theme.of(context).hintColor)),
                  ],
                ),
                10.y,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppText('Fees', style: Styles.gothamMedium(context,
                        color: Theme.of(context).hintColor)),
                    AppText("200\$", style: Styles.gothamMedium(context,
                        color: Theme.of(context).hintColor)),
                  ],
                ),
                10.y,
                SizedBox(
                  width: 1.sw,
                  child: DottedLine(
                    dashGapLength: 0,
                  ),

                ),
                10.y,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppText('Total Price', style: Styles.gothamMedium(context,
                        color: Theme.of(context).hintColor)),
                    AppText('500\$', style: Styles.gothamMedium(context,
                        color: Theme.of(context).hintColor)),
                  ],
                ),
                20.y,
                AppText("Are you sure you want to buy", style: Styles.gothamRegular(context,
                    color: Theme.of(context).hintColor),),

              ],
            ),
          ),
          actions: [
            Row(
              children: [

                Expanded(
                  child: CustomButton(onTap: (){
                    Navigator.of(context).pop();
                  }, text: 'Cancel',
                    bgColor: getColor(context),
                    textColor: getTextColor(context),
                    textFontWeight: FontWeight.normal,),
                ),
                Expanded(
                    child: CustomButton(onTap: (){
                      Navigator.of(context).pop();
                    }, text: 'Confirm',
                      bgColor: getColor(context),textColor: getTextColor(context),
                      textFontWeight: FontWeight.normal,)),
              ],
            )
          ],
        );
      },
    );
  }

  void _showSellConfirmationDialog(BuildContext context) {
    // Get the field values
    String name = nameController.text;
    String price = priceController.text;
    String shares = sharesController.text;
    String type = this.type ?? "N/A"; // Replace "N/A" with a default value
    String duration = this.duration ?? "N/A"; // Replace "N/A" with a default value

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          content: IntrinsicWidth(
            stepWidth:1.sw,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                AppText('Preview Order', style: Styles.gothamBold(context,
                    color: Theme.of(context).hintColor)),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppText('Name', style: Styles.gothamMedium(context,
                        color: Theme.of(context).hintColor)),
                    AppText(name??"N/A", style: Styles.gothamMedium(context,
                        color: Theme.of(context).hintColor)),
                  ],
                ),
                10.y,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppText('Price', style: Styles.gothamMedium(context,
                        color: Theme.of(context).hintColor)),
                    AppText(price, style: Styles.gothamMedium(context,
                        color: Theme.of(context).hintColor)),
                  ],
                ),
                10.y,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppText('Shares', style: Styles.gothamMedium(context,
                        color: Theme.of(context).hintColor)),
                    AppText(price, style: Styles.gothamMedium(context,
                        color: Theme.of(context).hintColor)),
                  ],
                ),
                10.y,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppText('Type', style: Styles.gothamMedium(context,
                        color: Theme.of(context).hintColor)),
                    AppText(type, style: Styles.gothamMedium(context,
                        color: Theme.of(context).hintColor)),
                  ],
                ),
                10.y,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppText('Duration', style: Styles.gothamMedium(context,
                        color: Theme.of(context).hintColor)),
                    AppText(duration, style: Styles.gothamMedium(context,
                        color: Theme.of(context).hintColor)),
                  ],
                ),
                10.y,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppText('Fees', style: Styles.gothamMedium(context,
                        color: Theme.of(context).hintColor)),
                    AppText("200\$", style: Styles.gothamMedium(context,
                        color: Theme.of(context).hintColor)),
                  ],
                ),
                10.y,
                SizedBox(
                  width: 1.sw,
                  child: DottedLine(

                  ),

                ),
                10.y,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppText('Total Price', style: Styles.gothamMedium(context,
                        color: Theme.of(context).hintColor)),
                    AppText('500\$', style: Styles.gothamMedium(context,
                        color: Theme.of(context).hintColor)),
                  ],
                ),
                20.y,
                AppText("Are you sure you want to sell", style: Styles.gothamRegular(context,
                    color: Theme.of(context).hintColor),),

              ],
            ),
          ),
          actions: [
            Row(
              children: [

                Expanded(
                  child: CustomButton(onTap: (){
                    Navigator.of(context).pop();
                  }, text: 'Cancel',
                    bgColor: getColor(context),
                    textColor: getTextColor(context),
                    textFontWeight: FontWeight.normal,),
                ),
                Expanded(
                    child: CustomButton(onTap: (){
                      Navigator.of(context).pop();
                    }, text: 'Confirm',
                      bgColor: getColor(context),textColor: getTextColor(context),
                      textFontWeight: FontWeight.normal,)),
              ],
            )
          ],
        );
      },
    );
  }

}
getColor(BuildContext context){
  return Theme.of(context).brightness==Brightness.dark?Colors.white:Colors.black;
}
getTextColor(BuildContext context){
  return Theme.of(context).brightness==Brightness.dark?const Color(0xff000000):const Color(0xffffffff);
}
getIconColor(BuildContext context){
  return Theme.of(context).brightness==Brightness.dark? Colors.black:Colors.white;
}
class TradeHistoryModel {
  String name;
  String price;
  String order;
  int quantity;
  DateTime timestamp;

  TradeHistoryModel(
      this.name, this.price, this.order, this.quantity, this.timestamp);
}
List<TradeHistoryModel> tradeHistoryData = [
  TradeHistoryModel("AAPL","60\$","Buy",10,DateTime.now()),
  TradeHistoryModel("AAPL","60\$","Buy",10,DateTime.now()),
  TradeHistoryModel("AAPL","60\$","Buy",10,DateTime.now()),
  TradeHistoryModel("AAPL","60\$","Buy",10,DateTime.now()),
];