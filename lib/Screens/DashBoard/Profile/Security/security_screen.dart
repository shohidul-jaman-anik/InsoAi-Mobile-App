
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:insurance_app/Data/DataSources/Extensions/extensions.dart';
import 'package:insurance_app/Screens/OnBoarding/on_boarding_screen.dart';

class SecurityScreen extends StatefulWidget {
  const SecurityScreen({Key? key}) : super(key: key);

  @override
  State<SecurityScreen> createState() => _SecurityScreenState();
}

class _SecurityScreenState extends State<SecurityScreen> {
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
          'Security',
          textAlign: TextAlign.center,
          style: TextStyle(
            color:Colors.white,
            fontSize: 18.sp,
            fontFamily: 'Plus Jakarta Sans',
            fontWeight: FontWeight.w700,
          ),

        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Container(
            width: 1.sw,
            height: 240.h,
            decoration: ShapeDecoration(
              color: Color(0xFFFEFEFE),
              shape: RoundedRectangleBorder(
                side: BorderSide(width: 1.w, color: Color(0xFFE3E7EB)),
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),
            padding: EdgeInsets.only(
              left: 10.w,
              right: 10.w,
              top: 20.h,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Face ID',
                      style: TextStyle(
                        color: Color(0xFF111111),
                        fontSize: 16.sp,
                        fontFamily: 'Plus Jakarta Sans',
                        fontWeight: FontWeight.w600,

                      ),
                    ),
                    Switch(value: true, onChanged: (value){},
                      activeColor: Colors.black,)
                  ],
                ),
                10.y,
                Divider(),
                10.y,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Remember Password',
                      style: TextStyle(
                        color: Color(0xFF111111),
                        fontSize: 16.sp,
                        fontFamily: 'Plus Jakarta Sans',
                        fontWeight: FontWeight.w600,

                      ),
                    ),
                    Switch(value: true, onChanged: (value){},
                      activeColor: Colors.black,)
                  ],
                ),
                10.y,
                Divider(),
                10.y,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Touch ID',
                      style: TextStyle(
                        color: Color(0xFF111111),
                        fontSize: 16.sp,
                        fontFamily: 'Plus Jakarta Sans',
                        fontWeight: FontWeight.w600,

                      ),
                    ),
                    Switch(value: true, onChanged: (value){},
                      activeColor: Colors.black,)
                  ],
                ),

              ],
            ),
          )
        ],
      ),
    );
  }
}
