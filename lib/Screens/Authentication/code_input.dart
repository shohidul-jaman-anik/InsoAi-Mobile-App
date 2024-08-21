import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:insurance_app/Common/app_buttons.dart';
import 'package:insurance_app/Common/app_text.dart';
import 'package:insurance_app/Data/DataSources/Extensions/extensions.dart';
import 'package:insurance_app/Data/DataSources/text_styles.dart';
import 'package:insurance_app/Screens/Authentication/congratulation_screen.dart';

class CodeInput extends StatefulWidget {
  const CodeInput({Key? key}) : super(key: key);

  @override
  State<CodeInput> createState() => _CodeInputState();
}

class _CodeInputState extends State<CodeInput> {
  List<TextEditingController> controllers = List.generate(
    6,
        (index) => TextEditingController(),
  );

  FocusNode currentFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();

    // Set up focus traversal
    for (int i = 0; i < controllers.length - 1; i++) {
      controllers[i].addListener(() {
        if (controllers[i].text.isNotEmpty) {
          currentFocusNode.requestFocus();
        }
      });
    }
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
                child: AppText("Code sent",style:
                Styles.gothamBold(context,fontSize: 24.sp,
                    color: Colors.black),),
              ),
              Center(
                child: SizedBox(
                  width: 250.w,
                  child: AppText("We have sent a 6 digits code to your given email.",
                    style:
                    Styles.gothamMedium(context,fontSize: 12.sp,
                        color: Colors.black),
                    maxLine: 3,textAlign: TextAlign.center,),
                ),
              ),
              20.y,

              /// inputWidget
              Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      6,
                      (index) {
                        return Container(
                          width: 40,
                          margin: EdgeInsets.symmetric(horizontal: 8),
                          child: TextField(
                            controller: controllers[index],
                            focusNode: currentFocusNode,
                            keyboardType: TextInputType.number,
                            textAlign: TextAlign.center,
                            showCursor: false,
                            decoration: InputDecoration(
                              border: UnderlineInputBorder(
                                borderSide: BorderSide(width: 2.w,color: Colors.black),

                              ),
                              // enabled: false
                              focusedBorder: UnderlineInputBorder(
                                borderSide: BorderSide(width: 2.w, color: Colors.black),
                              ),
                            ),
                            onChanged: (value) {
                              if (value.length > 1) {
                                controllers[index].text = value.substring(0, 1);
                                if (index < controllers.length - 1) {
                                  controllers[index + 1].text = value.substring(1, 2);
                                }
                              }
                              if (value.isNotEmpty && index < controllers.length - 1) {
                                currentFocusNode.requestFocus();
                              }
                            },
                          ),
                        );
                      },
                    ),
                  ),

              20.y,

              Center(
                child: AppText("Havn’t recieved the verification code?",style:
                Styles.gothamMedium(context,fontSize: 12.sp,
                    color: Colors.black),),
              ),
              10.y,
              Center(
                child: SizedBox(
                  width: 250.w,
                  child: AppText("Send Code",
                    style:
                    Styles.gothamBold(context,fontSize: 12.sp,
                        color: Colors.black,decoration: TextDecoration.underline),
                   textAlign: TextAlign.center,),
                ),
              ),

            ],),),


          CustomButton(onTap: (){
            Navigator.of(context).push(MaterialPageRoute(builder:
                (context)=>const CongratulationsScreen()
            ));
          },
            text: 'Verify now',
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
