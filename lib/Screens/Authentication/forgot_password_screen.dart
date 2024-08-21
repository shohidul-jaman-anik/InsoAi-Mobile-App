import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:insurance_app/Data/DataSources/Extensions/extensions.dart';
import 'package:insurance_app/Data/DataSources/text_styles.dart';
import 'package:insurance_app/Screens/Authentication/new_password_screen.dart';
import 'package:insurance_app/Screens/OnBoarding/on_boarding_screen.dart';
import '../../Common/app_buttons.dart';
import '../../Common/app_text.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({Key? key}) : super(key: key);

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  final _emailController = TextEditingController();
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
                child: AppText("Forgot password",style:
                Styles.gothamBold(context,fontSize: 24.sp,
                    color: Colors.black),),
              ),

              30.y,

              Center(child: SvgPicture.asset("assets/images/forgot.svg")),
              20.y,

              Padding(
                padding:  EdgeInsets.only(left: 20.w),
                child: AppText("Email", style: Styles.gothamMedium(context,
                )),
              ),
              10.y,
              Padding(
                padding:  EdgeInsets.only(left: 20.w),
                child: TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    // hintText: 'Name',
                    labelStyle: Styles.gothamRegular(context,color: Theme.of(context).hintColor ),
                    hintStyle:Styles.gothamRegular(context,color:  Theme.of(context).hintColor),
                    fillColor:Color(0xFFF8F7F7),
                    filled: true,

                    border: InputBorder.none,
                    // focusedBorder: OutlineInputBorder(
                    //     borderRadius: BorderRadius.circular(10.r),
                    //     borderSide: BorderSide(color: Theme.of(context).hintColor,width: 2.0)
                    // ),
                  ),
                ),
              ),
              20.y,
              Center(
                child: SizedBox(
                  width: 250.w,
                  child: AppText("Enter your registered email address to get reset instructions",style:
                  Styles.gothamMedium(context,fontSize: 12.sp,
                      color: Colors.black),maxLine: 2,textAlign: TextAlign.center,),
                ),
              ),
              10.y,

            ],),),


          CustomButton(onTap: (){
            Navigator.of(context).push(MaterialPageRoute(builder: (context)=>const NewPasswordScreen()));
          },
            text: 'Send',
            bgColor:blueColor,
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
