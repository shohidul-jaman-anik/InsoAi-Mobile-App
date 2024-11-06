import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:inso_ai/utils/responsive.dart';
import 'package:inso_ai/utils/text_styles.dart';
import 'package:shared_preferences/shared_preferences.dart';
// import 'package:video_player/video_player.dart';

import '../auth/Views/register_screen.dart';

class OnboardingScreen extends StatefulWidget {
  final SharedPreferences prefs = Get.find();
   OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  // late VideoPlayerController _controller;

  @override
  void initState() {
    // _controller = VideoPlayerController.asset('assets/video/onboard.mov')
    //   ..initialize().then((_) {
    //     setState(() {
    //       _controller.play();
    //       _controller.setLooping(true);
    //     });
    //   });
    super.initState();
  }

  @override
  void dispose() {
    // _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // const SizedBox(height: 200,),
          200.hight,
          Container(
            color: Colors.white,
            child:
            // _controller.value.isInitialized
            //     ? AspectRatio(
            //   aspectRatio: _controller.value.aspectRatio,
            //   child: VideoPlayer(_controller),
            // )
            //     : const Center(
            //   child:
              const CircularProgressIndicator(),
            // ),
          ),
          const Spacer(),
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(20.r),
            ),
            padding: EdgeInsets.all(20.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset('assets/images/text_logo_white.png', height: 50.h),
                // Text(
                //   'Welcome to inso',
                //   style: normalText.copyWith(
                //     color: Colors.white,
                //     fontSize: 20,
                //   ),
                // ),
                SizedBox(height: 20.h),
                Text(
                  '''Private and secure artificial intelligence.
Chats automatically delete after 30 days.
All of your messages are fully encrypted. 
We do not read any of your messages. 
''',
                  style: lightText.copyWith(
                    color: Colors.white60,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w100,
                  ),
                ),
                SizedBox(height: 20.h),
                SizedBox(
                  height: 50.h,
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => LoginScreen(
                            prefs: widget.prefs,
                          ),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                    ),
                    child: Text(
                      'Get Started',
                      style: boldText.copyWith(
                        color: Colors.black,
                        fontSize: 16.sp,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 30.h),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
