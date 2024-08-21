
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:insurance_app/Data/DataSources/Extensions/extensions.dart';
import 'package:insurance_app/Screens/OnBoarding/on_boarding_screen.dart';

import '../../../../Common/app_buttons.dart';

class ChangePassword extends StatefulWidget {
  const ChangePassword({Key? key}) : super(key: key);

  @override
  State<ChangePassword> createState() => _ChangePasswordState();
}

class _ChangePasswordState extends State<ChangePassword> {
  bool _obscureText = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        backgroundColor: blueColor,
        leading:  GestureDetector(
          onTap: (){
            Navigator.of(context).pop();
          },
          child: Container(
            width: 48.w,
            height: 48.h,
            margin: EdgeInsets.only(
              left: 10.w,
            ),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: blueColor,
            ),
            alignment: Alignment.center,
            child: const Icon(Icons.arrow_back,
              color: Colors.white,),
          ),
        ),
        title: Text(
          'Change password',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.white,
            fontSize: 18.sp,
            fontFamily: 'Plus Jakarta Sans',
            fontWeight: FontWeight.w700,
          ),

        ),
        centerTitle: true,
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
         Expanded(
             flex: 12,
             child: Padding(
           padding: EdgeInsets.only(
             left: 10.w,
             right: 10.w,
           ),
           child: Column(
             crossAxisAlignment: CrossAxisAlignment.start,
             children: [
               SizedBox(
                 width: 327.w,
                 height: 58.h,
                 child: Text(
                   'The new password must be different from the current password',
                   style: TextStyle(
                     color: Color(0xFF111111),
                     fontSize: 18.sp,
                     fontFamily: 'Plus Jakarta Sans',
                     fontWeight: FontWeight.w500,

                   ),
                 ),
               ),
               10.y,

               Text(
                 'Password',
                 style: TextStyle(
                   color: Color(0xFF78828A),
                   fontSize: 14.sp,
                   fontFamily: 'Plus Jakarta Sans',
                   fontWeight: FontWeight.w500,
                 ),
               ),
               10.y,
               TextFormField(
                 obscureText: _obscureText,
                 decoration: InputDecoration(
                   hintText: "Enter your password",
                   border: OutlineInputBorder(
                     borderRadius: BorderRadius.circular(20.r),
                   ),

                   suffixIcon: IconButton(
                     icon: Icon(_obscureText ? Icons.visibility : Icons.visibility_off),
                     onPressed: () {
                       setState(() {
                         _obscureText = !_obscureText;
                       });
                     },
                   ),
                 ),
               ),
               10.y,
               Row(
                 children: [
                   Icon(Icons.check,
                     color: Colors.green,),
                   Text(
                     'There must be at least 8 characters',
                     style: TextStyle(
                       color: Color(0xFF00C566),
                       fontSize: 12.sp,
                       fontFamily: 'Plus Jakarta Sans',
                       fontWeight: FontWeight.w500,

                     ),
                   )
                 ],
               ),
               10.y,
               Row(
                 children: [
                   Icon(Icons.check,
                     color: Colors.green,),
                   Text(
                     'There must be a unique code like @!#',
                     style: TextStyle(
                       color: Color(0xFF00C566),
                       fontSize: 12.sp,
                       fontFamily: 'Plus Jakarta Sans',
                       fontWeight: FontWeight.w500,

                     ),
                   ),


                 ],
               ),
               10.y,
               Text(
                 'Confirm Password',
                 style: TextStyle(
                   color: Color(0xFF78828A),
                   fontSize: 14.sp,
                   fontFamily: 'Plus Jakarta Sans',
                   fontWeight: FontWeight.w500,
                 ),
               ),
               10.y,
               TextFormField(
                 obscureText: _obscureText,
                 decoration: InputDecoration(
                   hintText: "Enter your password",
                   border: OutlineInputBorder(
                     borderRadius: BorderRadius.circular(20.r),
                   ),

                   suffixIcon: IconButton(
                     icon: Icon(_obscureText ? Icons.visibility : Icons.visibility_off),
                     onPressed: () {
                       setState(() {
                         _obscureText = !_obscureText;
                       });
                     },
                   ),
                 ),
               ),
             ],
           ),
         )),
          Expanded(child: Padding(
            padding:  EdgeInsets.only(
              left: 10.w,
              right: 10.w
            ),
            child: CustomButton(onTap: (){},
              height: 40.h,
              bgColor: blueColor,
            text: "Submit",),
          )),
          10.y,
        ],
      ),
    );
  }
}
