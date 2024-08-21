
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:insurance_app/Data/DataSources/Extensions/extensions.dart';
import 'package:insurance_app/Screens/OnBoarding/on_boarding_screen.dart';

class HelpAndSupport extends StatefulWidget {
  const HelpAndSupport({Key? key}) : super(key: key);

  @override
  State<HelpAndSupport> createState() => _HelpAndSupportState();
}

class _HelpAndSupportState extends State<HelpAndSupport> {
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
          'Help and Support',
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
            20.y,

            Container(
              width: 1.sw,
              height: 40.h,
              margin: EdgeInsets.only(
                left: 10.w,
                right: 10.w,
              ),
              decoration: BoxDecoration(
                color: Color(0xFFF6F8FE),
                borderRadius: BorderRadius.circular(24.r),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(

                    children: [
                      5.x,
                      Icon(Icons.search),
                      5.x,
                      Text(
                        'Search...',
                        style: TextStyle(
                          color: Color(0xFF9CA4AB),
                          fontSize: 16.sp,
                          fontFamily: 'Plus Jakarta Sans',
                          fontWeight: FontWeight.w500,
                        ),
                      )
                    ],
                  ),
                  // Padding(
                  //   padding: EdgeInsets.only(
                  //     right: 10.w,
                  //   ),
                  //   child: SvgPicture.asset("assets/images/Filter.svg"),
                  // ),


                ],
              ),
            ),
            20.y,

            ExpansionTile(
              title: Text(
                'Lorem ipsum dolor sit amet',
                style: TextStyle(
                  color: Color(0xFF111111),
                  fontSize: 16.sp,
                  fontFamily: 'Plus Jakarta Sans',
                  fontWeight: FontWeight.w600,

                ),
              ),
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    'Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint. Velit officia consequat duis enim velit mollit. Exercitation veniam consequat sunt nostrud amet.',
                    style: TextStyle(
                      color: Color(0xFF6C6C6C),
                      fontSize: 14.sp,
                      fontFamily: 'Plus Jakarta Sans',
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
            20.y,

            ExpansionTile(
              title: Text(
                'Lorem ipsum dolor sit amet',
                style: TextStyle(
                  color: Color(0xFF111111),
                  fontSize: 16.sp,
                  fontFamily: 'Plus Jakarta Sans',
                  fontWeight: FontWeight.w600,

                ),
              ),
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    'Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint. Velit officia consequat duis enim velit mollit. Exercitation veniam consequat sunt nostrud amet.',
                    style: TextStyle(
                      color: Color(0xFF6C6C6C),
                      fontSize: 14.sp,
                      fontFamily: 'Plus Jakarta Sans',
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
            20.y,

            ExpansionTile(
              title: Text(
                'Lorem ipsum dolor sit amet',
                style: TextStyle(
                  color: Color(0xFF111111),
                  fontSize: 16.sp,
                  fontFamily: 'Plus Jakarta Sans',
                  fontWeight: FontWeight.w600,

                ),
              ),
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    'Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint. Velit officia consequat duis enim velit mollit. Exercitation veniam consequat sunt nostrud amet.',
                    style: TextStyle(
                      color: Color(0xFF6C6C6C),
                      fontSize: 14.sp,
                      fontFamily: 'Plus Jakarta Sans',
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
            20.y,

            ExpansionTile(
              title: Text(
                'Lorem ipsum dolor sit amet',
                style: TextStyle(
                  color: Color(0xFF111111),
                  fontSize: 16.sp,
                  fontFamily: 'Plus Jakarta Sans',
                  fontWeight: FontWeight.w600,

                ),
              ),
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    'Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint. Velit officia consequat duis enim velit mollit. Exercitation veniam consequat sunt nostrud amet.',
                    style: TextStyle(
                      color: Color(0xFF6C6C6C),
                      fontSize: 14.sp,
                      fontFamily: 'Plus Jakarta Sans',
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
            20.y,

            ExpansionTile(
              title: Text(
                'Lorem ipsum dolor sit amet',
                style: TextStyle(
                  color: Color(0xFF111111),
                  fontSize: 16.sp,
                  fontFamily: 'Plus Jakarta Sans',
                  fontWeight: FontWeight.w600,

                ),
              ),
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    'Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint. Velit officia consequat duis enim velit mollit. Exercitation veniam consequat sunt nostrud amet.',
                    style: TextStyle(
                      color: Color(0xFF6C6C6C),
                      fontSize: 14.sp,
                      fontFamily: 'Plus Jakarta Sans',
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
