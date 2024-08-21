
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:insurance_app/Data/DataSources/Extensions/extensions.dart';
import 'package:insurance_app/Screens/OnBoarding/on_boarding_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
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
              color:blueColor,
            ),
            alignment: Alignment.center,
            child: const Icon(Icons.arrow_back,
              color: Colors.white,),
          ),
        ),
        title: Text(
          'Profile',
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


      body: Stack(
        children: [

          Positioned(
            top: 0.h, // Adjust the position based on your design
            left: 0,
            right: 0,
            height: 1.sh,
            child: Container(
              width: 1.sw,
              height: 1.sh,
            ),
          ),

          // Positioned(child: Container(
          //   width: 1.sw,
          //   height: 200.h,
          //   decoration: BoxDecoration(
          //     image: DecorationImage(image: AssetImage("assets/images/bg.png"),
          //     fit: BoxFit.cover),
          //   ),
          //
          // ),),

          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 300.h,
            child: Container(
              width: 1.sw,
              height: 300.h,
              decoration: const BoxDecoration(
                color: Colors.white,

              ),

            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            top: 300.h,
            child: Container(
              width: 1.sw,
              height: 340.h,
              decoration: const BoxDecoration(
                color: Colors.white,
              ),

            ),
          ),
          Positioned(child: Column(
            children: [
              Container(
                width: 1.sw,
                height: 200.h,
                decoration: BoxDecoration(
                  image: DecorationImage(image: AssetImage("assets/images/bg.png"),
                  fit: BoxFit.cover),
                ),
                child: Align(
                  alignment: Alignment.topRight,
                  child:  Padding(
                    padding:  EdgeInsets.only(
                      top: 20.h,
                      right: 20.w,
                    ),
                    child: CircleAvatar(
                      radius: 20.r,
                      backgroundColor:Colors.white,
                      child: CircleAvatar(
                        radius: 18.r,
                        backgroundColor:blueColor,
                        child: Icon(Icons.edit,color: Colors.white,),
                      ),
                    ),
                  ),
                ),
              ),


            ],
          )),

          Positioned(

            top: 150.h,
              right: 0.w,
              left: 0.w,
              // left: 120.w,
              child:    Padding(
                padding: EdgeInsets.only(
                  left: 10.w,
                  right: 10.w,
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Container(
            width: 100.w,
            height: 100.h,
            decoration: BoxDecoration(
                          color: Colors.white,
                        shape: BoxShape.circle,
                        image: DecorationImage(image: AssetImage("assets/images/boy.png"),
                        fit: BoxFit.cover),
            ),
                          child: Stack(
                            children: [
                              Align(
                                alignment: Alignment.bottomRight,
                                child: CircleAvatar(
                                  radius: 20.r,
                                  backgroundColor:Colors.white,
                                  child: CircleAvatar(
                                    radius: 18.r,
                                    backgroundColor:blueColor,
                                    child: Icon(Icons.edit,color: Colors.white,),
                                  ),
                                ),
                              ),

                            ],
                          ),
          ),
                      ),
                      Text(
                        'First Name',
                        style: TextStyle(
                          color: Color(0xFF78828A),
                          fontSize: 14.sp,
                          fontFamily: 'Plus Jakarta Sans',
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      10.y,

                      TextFormField(
                        decoration: InputDecoration(
                          hintText: "Andy",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20.r),
                          )
                        ),
                      ),
                      10.y,
                      Text(
                        'Last Name',
                        style: TextStyle(
                          color: Color(0xFF78828A),
                          fontSize: 14.sp,
                          fontFamily: 'Plus Jakarta Sans',
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      10.y,
                      TextFormField(
                        decoration: InputDecoration(
                            hintText: "Khan",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20.r),
                            )
                        ),
                      ),
                      10.y,
                      Text(
                        'E-mail',
                        style: TextStyle(
                          color: Color(0xFF78828A),
                          fontSize: 14.sp,
                          fontFamily: 'Plus Jakarta Sans',
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      10.y,
                      TextFormField(
                        decoration: InputDecoration(
                            hintText: "Andylexian22@gmail.com",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20.r),
                            )
                        ),
                      ),
                      10.y,
                      Text(
                        'Date of Birth',
                        style: TextStyle(
                          color: Color(0xFF78828A),
                          fontSize: 14.sp,
                          fontFamily: 'Plus Jakarta Sans',
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      10.y,
                      TextFormField(
                        decoration: InputDecoration(
                            hintText: "24 february 1996",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20.r),
                            ),
                          suffixIcon: Icon(Icons.calendar_month,),
                        ),
                      ),
                      10.y,
                      Text(
                        'Gender',
                        style: TextStyle(
                          color: Color(0xFF78828A),
                          fontSize: 14.sp,
                          fontFamily: 'Plus Jakarta Sans',
                          fontWeight: FontWeight.w500,
                        ),
                      ),



                    ],
                  ),
                ),
              )),


        ],
      ),
    );
  }
}
