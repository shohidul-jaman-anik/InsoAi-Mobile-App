import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:insurance_app/Common/app_buttons.dart';
import 'package:insurance_app/Common/app_text.dart';
import 'package:insurance_app/Data/DataSources/Extensions/extensions.dart';
import 'package:insurance_app/Data/DataSources/text_styles.dart';
import 'package:insurance_app/Screens/Authentication/forgot_password_screen.dart';
import 'package:insurance_app/Screens/Authentication/sign_in_screen.dart';
import 'package:insurance_app/Screens/DashBoard/Home/home_screen.dart';
import 'package:insurance_app/Screens/DashBoard/dash_board.dart';
import 'package:insurance_app/Screens/OnBoarding/on_boarding_screen.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({Key? key}) : super(key: key);

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _emailController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            flex: 1,
              child: Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: blueColor
                ),
                child: Row(
                  children: [
                    Image.asset('assets/images/Spiral.png') ,
                    20.x,
                    AppText('Welcome to INSO',
                        style: Styles.gothamBold(context,
                        color: Colors.white,fontSize: 24.sp))
,                  ],
                ),
              )),
          Expanded(
            flex: 4,
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 20.w,
                ),
            decoration: BoxDecoration(
              color: Colors.white
            ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      20.y,
                      Center(
                        child: AppText("Sign Up",style: 
                          Styles.gothamBold(context,fontSize: 24.sp,
                          color: Colors.black),),
                      ),
                      
                      20.y,
                      
                      AppText("Email", style: Styles.gothamMedium(context,
                      )),
                      10.y,
                      TextFormField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          // hintText: 'Name',
                          labelStyle: Styles.gothamRegular(context,color: Theme.of(context).hintColor ),
                          hintStyle:Styles.gothamRegular(context,color:  Theme.of(context).hintColor),
                          fillColor: Color(0xFFF8F7F7),
                          filled: true,

                          border: InputBorder.none,
                          // focusedBorder: OutlineInputBorder(
                          //     borderRadius: BorderRadius.circular(10.r),
                          //     borderSide: BorderSide(color: Theme.of(context).hintColor,width: 2.0)
                          // ),
                        ),
                      ),
                      20.y,

                      AppText("Password", style: Styles.gothamMedium(context,
                      )),
                      10.y,
                      TextFormField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          // hintText: 'Name',
                          labelStyle: Styles.gothamRegular(context,color: Theme.of(context).hintColor ),
                          hintStyle:Styles.gothamRegular(context,color:  Theme.of(context).hintColor),
                          fillColor: Color(0xFFF8F7F7),
                          filled: true,

                          border: InputBorder.none,
                          // focusedBorder: OutlineInputBorder(
                          //     borderRadius: BorderRadius.circular(10.r),
                          //     borderSide: BorderSide(color: Theme.of(context).hintColor,width: 2.0)
                          // ),
                        ),
                      ),
                      10.y,
                      Align(
                        alignment: Alignment.topRight,
                        child: GestureDetector(
                          onTap: (){
                            Navigator.of(context).push(MaterialPageRoute(builder: (context)=>
                            const ForgotPassword()));
                          },
                          child: AppText("Forgot password",style:
                            Styles.gothamMedium(context,
                            fontSize: 12.sp) ,),
                        ),
                      ),

                      20.y,

                      Row(
                        children: [
                          Checkbox(value: false, onChanged: (value){
                            setState(() {

                            });
                          }),
                          Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(
                                  text: 'I have agree to our ',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 12.sp,
                                    fontFamily: 'Satoshi',
                                    fontWeight: FontWeight.w400,
                                    height: 0.10.h,
                                  ),
                                ),
                                TextSpan(
                                  text: 'terms and conditions.',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 12.sp,
                                    fontFamily: 'Satoshi',
                                    fontWeight: FontWeight.w500,
                                    decoration: TextDecoration.underline,
                                    height: 0.10.h,
                                  ),
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                      20.y,

                      CustomButton(onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder:
                            (context)=>const DashBoardScreen()));
                      }, text: 'Sign Up',
                      bgColor: blueColor,
                      textColor: Colors.white,borderRadius: 0.r,
                      textFontWeight: FontWeight.normal,textSize: 14.sp,),
                      10.y,

                      CustomButton(onTap: (){}, text: 'Sign up with Phone number',
                        bgColor: Colors.white,
                        isBorder: true,
                        borderColor: Colors.black,
                        textColor: Colors.black,borderRadius: 0.r,
                        textFontWeight: FontWeight.normal,textSize: 14.sp,),

                      40.y,

                      GestureDetector(
                        onTap: (){
                          Navigator.of(context).push(MaterialPageRoute(builder: (context)=>
                          const SignInScreen()));
                        },
                        child: Container(
                          child: Center(
                            child: Text.rich(
                              TextSpan(
                                children: [
                                  TextSpan(
                                    text: 'Already have an account ? ',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 14.sp,
                                      fontFamily: 'Satoshi',
                                      fontWeight: FontWeight.w400,
                                      height: 0.08.h,
                                    ),
                                  ),
                                  TextSpan(
                                    text: 'Sign in',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 14.sp,
                                      fontFamily: 'Satoshi',
                                      fontWeight: FontWeight.w700,
                                      height: 0.08.h
                                      ,
                                    ),
                                  ),
                                ],
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
          ))
        ],
      ),
    );
  }
}
