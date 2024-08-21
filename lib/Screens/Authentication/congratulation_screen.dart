import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:insurance_app/Common/app_text.dart';
import 'package:insurance_app/Data/DataSources/Extensions/extensions.dart';
import 'package:insurance_app/Data/DataSources/text_styles.dart';

import '../../Common/app_buttons.dart';

class CongratulationsScreen extends StatefulWidget {
  const CongratulationsScreen({Key? key}) : super(key: key);

  @override
  State<CongratulationsScreen> createState() => _CongratulationsScreenState();
}

class _CongratulationsScreenState extends State<CongratulationsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Center(
                child: AppText("Congratulations!",style:
                Styles.gothamBold(context,fontSize: 24.sp,
                    color: Colors.black),),
              ),
              Center(
                child: SizedBox(
                  width: 250.w,
                  child: AppText("You have successfully created your account",
                    style:
                    Styles.gothamMedium(context,fontSize: 12.sp,
                        color: Colors.black),
                    maxLine: 3,textAlign: TextAlign.center,),
                ),
              ),
              20.y,

              Center(child: SvgPicture.asset("assets/images/TaskDone.svg")),
              20.y,

              Center(
                child: AppText("By clicking continue, you agree to our\n",style:
                Styles.gothamMedium(context,fontSize: 12.sp,
                    color: Colors.black),),
              ),
              10.y,
              Center(
                child: SizedBox(
                  width: 250.w,
                  child: AppText("Terms and Conditions",
                    style:
                    Styles.gothamBold(context,fontSize: 12.sp,
                        color: Colors.black,decoration: TextDecoration.underline),
                    textAlign: TextAlign.center,),
                ),
              ),

            ],),),


          CustomButton(onTap: (){

          },
            text: 'Continue',
            bgColor:Colors.black,
            isBorder: true,
            horizontalMargin: 20.w,
            borderColor: Colors.black,
            textColor:Colors.white,
            borderRadius: 0.r,
            textFontWeight: FontWeight.normal,textSize: 14.sp,),
          40.y,
        ],
      ),
    );
  }
}
