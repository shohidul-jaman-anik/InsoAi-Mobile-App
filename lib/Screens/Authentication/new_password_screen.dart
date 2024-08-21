import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:insurance_app/Common/app_text.dart';
import 'package:insurance_app/Data/DataSources/Extensions/extensions.dart';
import 'package:insurance_app/Data/DataSources/text_styles.dart';
import 'package:insurance_app/Screens/OnBoarding/on_boarding_screen.dart';

import '../../Common/app_buttons.dart';

class NewPasswordScreen extends StatefulWidget {
  const NewPasswordScreen({Key? key}) : super(key: key);

  @override
  State<NewPasswordScreen> createState() => _NewPasswordScreenState();
}

class _NewPasswordScreenState extends State<NewPasswordScreen> {
  bool _passwordVisible = false;
  @override
  void initState() {
    _passwordVisible = false;
  }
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
                child: AppText("New password",style:
                Styles.gothamBold(context,fontSize: 24.sp,
                    color: Colors.black),),
              ),

              20.y,
              Padding(
                padding:  EdgeInsets.only(left: 20.w,right: 20.w),
                child: TextFormField(
                  // controller: _emailController,
                  obscureText: !_passwordVisible,
                  keyboardType: TextInputType.visiblePassword,
                  decoration: InputDecoration(

                    hintText: 'New password',
                    labelStyle: Styles.gothamRegular(context,color: Theme.of(context).hintColor ),
                    hintStyle:Styles.gothamRegular(context,color:  Theme.of(context).hintColor),
                    fillColor:Colors.white,
                    filled: true,
                    focusedBorder: const UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.black), // Set the border color here
                    ),
                    enabledBorder: const UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.black), // Set the border color here
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(

                        // Based on passwordVisible state choose the icon
                        _passwordVisible
                            ? Icons.visibility
                            : Icons.visibility_off,
                        color:Colors.black,
                      ),
                      onPressed: () {
                        // Update the state i.e. toogle the state of passwordVisible variable
                        setState(() {
                          _passwordVisible = !_passwordVisible;
                        });
                      },
                    ),

                  ),
                  showCursor: false,
                ),
              ),
              20.y,
              Padding(
                padding:  EdgeInsets.only(left: 20.w,right: 20.w),
                child: TextFormField(
                  // controller: _emailController,
                  obscureText: !_passwordVisible,
                  keyboardType: TextInputType.visiblePassword,
                  decoration: InputDecoration(

                    hintText: 'Re-type new password',
                    labelStyle: Styles.gothamRegular(context,color: Theme.of(context).hintColor ),
                    hintStyle:Styles.gothamRegular(context,color:  Theme.of(context).hintColor),
                    fillColor:Colors.white,
                    filled: true,
                    focusedBorder: const UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.black), // Set the border color here
                    ),
                    enabledBorder: const UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.black), // Set the border color here
                    ),
                    // suffixIcon: IconButton(
                    //   icon: Icon(
                    //
                    //     // Based on passwordVisible state choose the icon
                    //     _passwordVisible
                    //         ? Icons.visibility
                    //         : Icons.visibility_off,
                    //     color:Colors.black,
                    //   ),
                    //   onPressed: () {
                    //     // Update the state i.e. toogle the state of passwordVisible variable
                    //     setState(() {
                    //       _passwordVisible = !_passwordVisible;
                    //     });
                    //   },
                    // ),

                  ),
                  showCursor: false,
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

          },
            text: 'Save changes',
            bgColor:blueColor,
            isBorder: true,
            horizontalMargin: 20.w,
            borderColor: Colors.black,
            textColor:Colors.white,
            borderRadius: 0.r,
            textFontWeight: FontWeight.normal,textSize: 14.sp,),
          10.y,
          CustomButton(onTap: (){

          },
            text: 'Cancel',
            bgColor:Colors.white,
            isBorder: true,
            horizontalMargin: 20.w,
            borderColor: Colors.black,
            textColor:Colors.black,
            borderRadius: 0.r,
            textFontWeight: FontWeight.normal,textSize: 14.sp,),
          40.y,
        ],
      ),
    );
  }
}
