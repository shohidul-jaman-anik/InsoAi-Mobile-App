
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:insurance_app/Data/DataSources/Extensions/extensions.dart';
import 'package:insurance_app/Screens/OnBoarding/on_boarding_screen.dart';

class LanguageScreen extends StatefulWidget {
  const LanguageScreen({Key? key}) : super(key: key);

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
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
        'Language',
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

      body: SingleChildScrollView(

        child: Column(
          children: [
            Container(
              width: 1.sw,
              height: 217.h,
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
                  Text(
                    'Suggested Languages',
                    style: TextStyle(
                      color: Color(0xFF66707A),
                      fontSize: 12.sp,
                      fontFamily: 'Plus Jakarta Sans',
                      fontWeight: FontWeight.w600,

                    ),
                  ),
                  10.y,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'English (UK)',
                        style: TextStyle(
                          color: Color(0xFF111111),
                          fontSize: 16.sp,
                          fontFamily: 'Plus Jakarta Sans',
                          fontWeight: FontWeight.w600,

                        ),
                      ),

                      CircleAvatar(
                        backgroundColor: Colors.black,
                        radius: 15.r,
                        child: Icon(Icons.check,
                        color: Colors.white,),
                      )
                    ],
                  ),
                  10.y,
                  Divider(),
                  10.y,
                  Text(
                    'English',
                    style: TextStyle(
                      color: Color(0xFF111111),
                      fontSize: 16.sp,
                      fontFamily: 'Plus Jakarta Sans',
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  10.y,
                  Divider(),
                  10.y,
                  Text(
                    'Bahasa Indonesia',
                    style: TextStyle(
                      color: Color(0xFF111111),
                      fontSize: 16.sp,
                      fontFamily: 'Plus Jakarta Sans',
                      fontWeight: FontWeight.w600,
                    ),
                  )
                ],
              ),
            ),
            20.y,

            Container(
              width: 1.sw,
              height: 400.h,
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
                  Text(
                    'Other Languages',
                    style: TextStyle(
                      color: Color(0xFF66707A),
                      fontSize: 12.sp,
                      fontFamily: 'Plus Jakarta Sans',
                      fontWeight: FontWeight.w600,

                    ),
                  ),
                  10.y,
                  Text(
                    'Chineses',
                    style: TextStyle(
                      color: Color(0xFF111111),
                      fontSize: 16.sp,
                      fontFamily: 'Plus Jakarta Sans',
                      fontWeight: FontWeight.w600,

                    ),
                  ),
                  10.y,
                  Divider(),
                  10.y,
                  Text(
                    'Croatian',
                    style: TextStyle(
                      color: Color(0xFF111111),
                      fontSize: 16.sp,
                      fontFamily: 'Plus Jakarta Sans',
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  10.y,
                  Divider(),
                  10.y,
                  Text(
                    'Czech',
                    style: TextStyle(
                      color: Color(0xFF111111),
                      fontSize: 16.sp,
                      fontFamily: 'Plus Jakarta Sans',
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  10.y,
                  Divider(),
                  10.y,
                  Text(
                    'Danish',
                    style: TextStyle(
                      color: Color(0xFF111111),
                      fontSize: 16.sp,
                      fontFamily: 'Plus Jakarta Sans',
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  10.y,
                  Divider(),
                  10.y,
                  Text(
                    'Filipino',
                    style: TextStyle(
                      color: Color(0xFF111111),
                      fontSize: 16.sp,
                      fontFamily: 'Plus Jakarta Sans',
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  10.y,
                  Divider(),
                  10.y,
                  Text(
                    'Finland',
                    style: TextStyle(
                      color: Color(0xFF111111),
                      fontSize: 16.sp,
                      fontFamily: 'Plus Jakarta Sans',
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
