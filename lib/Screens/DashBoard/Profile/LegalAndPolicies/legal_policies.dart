
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:insurance_app/Data/DataSources/Extensions/extensions.dart';
import 'package:insurance_app/Screens/OnBoarding/on_boarding_screen.dart';

class LegalPolicies extends StatefulWidget {
  const LegalPolicies({Key? key}) : super(key: key);

  @override
  State<LegalPolicies> createState() => _LegalPociliesState();
}

class _LegalPociliesState extends State<LegalPolicies> {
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
          'Legal and Policies',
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
        child: Padding(
          padding: EdgeInsets.only(
            left: 10.w,
            right: 10.w
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              20.y,
              Text(
                'Terms',
                style: TextStyle(
                  color: Color(0xFF111111),
                  fontSize: 16.sp,
                  fontFamily: 'Plus Jakarta Sans',
                  fontWeight: FontWeight.w700,
                ),
              ),
              10.y,
              SizedBox(
                width: 312.76.w,
                child: Opacity(
                  opacity: 0.50,
                  child: Text(
                    'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Eget ornare quam vel facilisis feugiat amet sagittis arcu, tortor. Sapien, consequat ultrices morbi orci semper sit nulla. Leo auctor ut etiam est, amet aliquet ut vivamus. Odio vulputate est id tincidunt fames.',
                    style: TextStyle(
                      color: Color(0xFF66707A),
                      fontSize: 14.sp,
                      fontFamily: 'Plus Jakarta Sans',
                      fontWeight: FontWeight.w500,

                    ),
                  ),
                ),
              ),
              10.y,
              SizedBox(
                width: 308.77.w,
                child: Opacity(
                  opacity: 0.50,
                  child: Text(
                    'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Eget ornare quam vel facilisis feugiat amet sagittis arcu, tortor. Sapien, consequat ultrices morbi orci semper sit nulla. Leo auctor ut etiam est, amet aliquet ut vivamus. Odio vulputate est id tincidunt fames.',
                    style: TextStyle(
                      color: Color(0xFF66707A),
                      fontSize: 14.sp,
                      fontFamily: 'Plus Jakarta Sans',
                      fontWeight: FontWeight.w500,

                    ),
                  ),
                ),
              ),
              10.y,
              Text(
                'Changes to the Service and/or Terms:',
                style: TextStyle(
                  color: Color(0xFF111111),
                  fontSize: 16.sp,
                  fontFamily: 'Plus Jakarta Sans',
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(
                width: 312.76.w,
                child: Opacity(
                  opacity: 0.50,
                  child: Text(
                    'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Eget ornare quam vel facilisis feugiat amet sagittis arcu, tortor. Sapien, consequat ultrices morbi orci semper sit nulla. Leo auctor ut etiam est, amet aliquet ut vivamus. Odio vulputate est id tincidunt fames.',
                    style: TextStyle(
                      color: Color(0xFF66707A),
                      fontSize: 14.sp,
                      fontFamily: 'Plus Jakarta Sans',
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              10.y,
              SizedBox(
                width: 308.77.w,
                child: Opacity(
                  opacity: 0.50,
                  child: Text(
                    'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Eget ornare quam vel facilisis feugiat amet sagittis arcu, tortor. Sapien, consequat ultrices morbi orci semper sit nulla. Leo auctor ut etiam est, amet aliquet ut vivamus. Odio vulputate est id tincidunt fames.',
                    style: TextStyle(
                      color: Color(0xFF66707A),
                      fontSize: 14.sp,
                      fontFamily: 'Plus Jakarta Sans',
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
