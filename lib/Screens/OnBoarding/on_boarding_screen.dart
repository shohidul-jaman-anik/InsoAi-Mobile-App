
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:insurance_app/Common/app_text.dart';
import 'package:insurance_app/Data/DataSources/Extensions/extensions.dart';
import 'package:insurance_app/Data/DataSources/text_styles.dart';
import 'package:insurance_app/Screens/Application/Navigation/navigation.dart';
import 'package:insurance_app/Screens/Authentication/sign_up.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:lottie/lottie.dart';
class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({Key? key}) : super(key: key);

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  final introKey = GlobalKey<IntroductionScreenState>();
  int currentPageIndex = 0;
  @override
  Widget build(BuildContext context) {
    final theme=Theme.of(context).brightness;
    return Scaffold(
      backgroundColor: const Color(0xff100ff1),
      body: SafeArea(

        child: Padding(
          padding:  EdgeInsets.only(top: 10.h,
             ),
          child: Column(
            // crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Stack(
                  children: [
                    IntroductionScreen(
                      globalBackgroundColor:const Color(0xff100ff1),
                      key: introKey,
                      pages: [

                        ///1
                        PageViewModel(

                          titleWidget: AppText(
                            // Utils.textList[0],
                            '',
                            style: Styles.gothamBold(context, fontSize: 0.sp),
                            textAlign: TextAlign.center,

                          ),
                          bodyWidget: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [

                              100.y,
                              // Lottie.asset("assets/newAnimations/ason_icon.json",
                              //
                              //     // repeat: false,
                              //
                              //     height: 200.h),
                              Image.asset("assets/images/InsoLogo.png",
                              height: 200.h,),
                              // Image.asset("assets/appImages/logo_white.png",
                              // height: 180.h,
                              //   color: Colors.black,
                              // ),

                            ],
                          ),

                          decoration: pageDecoration(),
                        ),

                        ///2
                        PageViewModel(
                          titleWidget: AppText(
                            // Utils.textList[1],'
                            '',
                            style: Styles.gothamRegular(context, fontSize: 0.sp),
                            textAlign: TextAlign.center,
                            maxLine: 2,
                          ),
                          bodyWidget: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [

                              50.y,

                              Lottie.asset("assets/newAnimations/Request.json",

                              // repeat: false,

                                  height: 200.h),

                            ],
                          ),
                          decoration: pageDecoration(),
                        ),

                        ///3
                        PageViewModel(
                          titleWidget: AppText(
                            // Utils.textList[1],'
                            '',
                            style: Styles.gothamRegular(context, fontSize: 0.sp),
                            textAlign: TextAlign.center,
                            maxLine: 2,
                          ),
                          bodyWidget: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [

                              50.y,
                              Lottie.asset("assets/newAnimations/Quote.json",
                              // repeat: false,
                                height: 200.h,
                              ),
                            ],
                          ),
                          decoration: pageDecoration(),
                        ),
                        ///4
                        PageViewModel(
                          titleWidget: AppText(
                            // Utils.textList[1],'
                            '',
                            style: Styles.gothamRegular(context, fontSize: 0.sp),
                            textAlign: TextAlign.center,
                            maxLine: 2,
                          ),
                          bodyWidget: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [

                              50.y,
                              Lottie.asset("assets/newAnimations/Confirm.json",
                                // repeat: false,
                                height: 200.h,
                              ),
                            ],
                          ),
                          decoration: pageDecoration(),
                        ),
                        ///5
                        PageViewModel(
                          titleWidget: AppText(
                            // Utils.textList[1],'
                            '',
                            style: Styles.gothamRegular(context, fontSize: 0.sp),
                            textAlign: TextAlign.center,
                            maxLine: 2,
                          ),
                          bodyWidget: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [

                              50.y,
                              Padding(
                                padding: EdgeInsets.only(left: 0.w),
                                child: Lottie.asset("assets/newAnimations/Transport.json",
                                  // repeat: false,
                                  height: 200.h,
                                ),
                              ),
                            ],
                          ),
                          decoration: pageDecoration(),
                        ),

                        ///6
                        PageViewModel(
                          titleWidget: AppText(
                            // Utils.textList[1],'
                            '',
                            style: Styles.gothamRegular(context, fontSize: 0.sp),
                            textAlign: TextAlign.center,
                            maxLine: 2,
                          ),
                          bodyWidget: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [

                              50.y,
                              Padding(
                                padding: EdgeInsets.only(left: 0.w),
                                child: Lottie.asset("assets/newAnimations/Delivery.json",
                                  // repeat: false,
                                  height: 200.h,
                                ),
                              ),
                            ],
                          ),
                          decoration: pageDecoration(),
                        ),
                      ],
                      onChange: (index) {
                        setState(() {
                          currentPageIndex = index;
                        });
                      },
                      onDone: () {

                      },
                      done: ElevatedButton(
                        onPressed: () {

                        },
                        child: const Text("Get Started"),
                      ),
                      showNextButton: false,
                      showBackButton: false,
                      showSkipButton: false,
                      showBottomPart: false,
                      // onSkip: (){},
                    ),
                    // Positioned(
                    //   // bottom: 1.sh / 15,
                    //     bottom: 1.sh/6,
                    //     left: 1.sw/2.5,
                    //     child: Row(
                    //       mainAxisAlignment: MainAxisAlignment.center,
                    //       children: List.generate(
                    //           2, (index) => _buildDotIndicator(index,theme)),
                    //     )
                    // ),

                    Positioned(
                        bottom: 0.h,
                        child: Container(
                          width: 1.sw,
                          height: 200.h,
                          padding: EdgeInsets.only(
                            top: 40.h,
                            right: 10.w,
                            left: 10.w
                          ),

                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.only(
                              topRight: Radius.circular(20.r),
                              topLeft: Radius.circular(20.r),
                            ),
                            color: Colors.white,
                          ),

                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Center(
                                child: AppText("Insurance On Demand",
                                //   currentPageIndex==0?"INSO" :currentPageIndex==1?
                                // "Request":currentPageIndex==2?"Quote":currentPageIndex==3? "Confirm"
                                //       :currentPageIndex==4? "Transport": "Deliver",
                                    style: Styles.gothamBold(context,
                                color: Colors.black,fontSize: 24.sp,
                                    fontWeight: FontWeight.bold),maxLine: 2,),
                              ),
                              20.y,
                              Center(
                                child: SizedBox(
                                  width: 260.w,
                                  child: AppText(
                                    "Compare rates and shop policies for home, auto, life, and pet insurance"
                                  //     currentPageIndex==0?"A Supply Optimized Network" :currentPageIndex==1?
                                  // "Manufacturers request for transportation":currentPageIndex==2?"Trucks bid on the transportation requests"
                                  //         :currentPageIndex==3?
                                  // "Manufacturers select their carrier of choice" :currentPageIndex==4?
                                  // "Trucks load and transport the vehicles": "Trucks deliver the vehicles to the destination",,
                                      ,
                                      style: Styles.gothamMedium(context,
                                      color: Colors.black,fontSize: 16.sp,
                                      fontWeight: FontWeight.bold),maxLine: 2,
                                  textAlign: TextAlign.center,),
                                ),
                              ),
                              // Column(
                              //   crossAxisAlignment: CrossAxisAlignment.start,
                              //   children: [
                              //     AppText("A logistics technology company that connects manufacturers",
                              //
                              //         style: Styles.gothamRegular(context,color: Colors.white,
                              //         fontSize: 10.sp)),
                              //     AppText("looking to transport vehicles with trucks who can transport",
                              //
                              //         style: Styles.gothamRegular(context,color: Colors.white,
                              //             fontSize: 10.sp)),
                              //     AppText("the vehicles across the United States, Canada, and Mexico",
                              //
                              //         style: Styles.gothamRegular(context,color: Colors.white,
                              //             fontSize: 10.sp)),AppText("to comply with the North American Free Trade Agreement.",
                              //
                              //         style: Styles.gothamRegular(context,color: Colors.white,
                              //             fontSize: 10.sp)),
                              //   ],
                              // ),

                              20.y,

                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  // Row(
                                  //         mainAxisAlignment: MainAxisAlignment.center,
                                  //         children: List.generate(
                                  //             6, (index) => _buildDotIndicator(index,theme)),
                                  //       ),
                                  InkWell(
                                    onTap: (){
                                      // if (currentPageIndex == 0) {
                                      //   introKey.currentState?.animateScroll(1);
                                      // }else if(currentPageIndex==1){
                                      //   introKey.currentState?.animateScroll(2);
                                      // }else if(currentPageIndex==2){
                                      //   introKey.currentState?.animateScroll(3);
                                      // }else if(currentPageIndex==3){
                                      //   introKey.currentState?.animateScroll(4);
                                      // }else if(currentPageIndex==4){
                                      //   introKey.currentState?.animateScroll(5);
                                      // }
                                      // else if (currentPageIndex == 5) {
                                        Navigate.to(context, const SignUpScreen());
                                      // }
                                    },
                                    child: CircleAvatar(
                                      radius: 20.r,
                                       backgroundColor:const Color(0xff100ff1),
                                      child: Icon(Icons.arrow_forward_ios,color: Colors.white,),
                                        ),
                                  )

                                ],
                              ),
                            ],
                          ),
                        ),),

                    Positioned(
                        top: 30.h,
                        right: 20.w,
                        child: InkWell(
                      onTap: (){
                        // Navigate.to(context, const SignUpScreen());
                      },
                      child: AppText("Skip",style:
                        Styles.gothamMedium(context,
                        color: Colors.white),),
                    ))
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  Widget _buildDotIndicator(int index,theme) {
    bool isActive = index == currentPageIndex;

    Color color =
    index == currentPageIndex ? Colors.white : Colors.grey;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        width:isActive?20.w: 10.w,
        height:8.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          // shape: BoxShape.circle,
          color: color,
        ),
      ),
    );
  }

  pageDecoration() {
    return PageDecoration(
        titleTextStyle: Styles.gothamBold(context, fontSize: 24.sp),
        imageFlex: 1,
        imagePadding: EdgeInsets.only(top: 20.h),
        bodyTextStyle: Styles.gothamMedium(context, fontSize: 16.sp));
  }
}


// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:real_estate/Application/Navigation/navigation.dart';
// import 'package:real_estate/Common/app_buttons.dart';
// import 'package:real_estate/Common/app_text.dart';
// import 'package:real_estate/Data/Extensions/extensions.dart';
// import 'package:real_estate/Data/text_styles.dart';
// import 'package:real_estate/Screens/Authentication/Login/login_screen.dart';
// import 'package:real_estate/Screens/Authentication/SignUp/sign_up_screen.dart';
//
// class OnBoardingScreen extends StatefulWidget {
//   const OnBoardingScreen({Key? key}) : super(key: key);
//
//   @override
//   State<OnBoardingScreen> createState() => _OnBoardingScreenState();
// }
//
// class _OnBoardingScreenState extends State<OnBoardingScreen> {
//   @override
//   Widget build(BuildContext context) {
//     final theme=Theme.of(context).brightness;
//     return Scaffold(
//       body: Column(
//
//         children: [
//
//         ],
//       )
//
//       // Container(
//       //   padding: EdgeInsets.only(
//       //     // left: 20.w,
//       //     // right: 20.w,
//       //   ),
//       //   decoration: const BoxDecoration(
//       //     image: DecorationImage(image: AssetImage("assets/images/onBoarding.png"),
//       //     fit: BoxFit.cover),
//       //
//       //   ),
//       //   child:
//       //
//       //   Stack(
//       //     children: [
//       //       Positioned(
//       //         // left: 1.sw/6,
//       //         left: 20.w,
//       //         right: 20.w,
//       //         bottom: 50.h,
//       //           child: Column(
//       //
//       //         children: [
//       //           AppText("Enjoy the beautiful world", style: Styles.gothamBold(context,
//       //           fontWeight: FontWeight.w800,
//       //           fontSize: 24.sp,
//       //           color: Colors.white,
//       //           )),
//       //           10.y,
//       //           SizedBox(
//       //             width: 270.w,
//       //             child: AppText("Lorem Ipsum is simply dummy text of the printing and typesetting industry.", style: Styles.gothamBold(context,
//       //                 fontWeight: FontWeight.w800,
//       //                 fontSize: 14.sp,
//       //                 color: Colors.white),textAlign: TextAlign.center,maxLine: 3,),
//       //           ),
//       //
//       //           20.y,
//       //
//       //           Row(
//       //             mainAxisAlignment: MainAxisAlignment.center,
//       //             children: List.generate(
//       //                 2, (index) => _buildDotIndicator(index,theme,context)),
//       //           ),
//       //
//       //           60.y,
//       //
//       //           CustomButton(onTap: (){
//       //             Navigate.to(context, const SignUpScreen());
//       //           }, text: "Get Started",
//       //             bgColor: Colors.white,
//       //             textColor: Colors.black,
//       //             isBorder: false,
//       //             width: MediaQuery.of(context).size.width,
//       //             height: 50.h,
//       //           ),
//       //
//       //         ],
//       //       ))
//       //     ],
//       //   ),
//       // ),
//     );
//   }
//   Widget _buildDotIndicator(int index,theme,context) {
//     bool isActive = index == 0;
//
//     Color color =
//     index == 0 ? getColor(context) : Colors.grey;
//     return Padding(
//       padding: EdgeInsets.symmetric(horizontal: 4.w),
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 200),
//         curve: Curves.easeInOut,
//         width:isActive?30.w: 10.w,
//         height:8.h,
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(10),
//           // shape: BoxShape.circle,
//           color: color,
//         ),
//       ),
//     );
//   }
//
// }
// getColor(BuildContext context){
//   return Theme.of(context).brightness==Brightness.dark?Colors.black:Colors.white;
// }
const blueColor =  Color(0xff100ff1);