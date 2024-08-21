import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:insurance_app/Common/app_buttons.dart';
import 'package:insurance_app/Common/app_text.dart';
import 'package:insurance_app/Data/DataSources/Extensions/extensions.dart';
import 'package:insurance_app/Data/DataSources/text_styles.dart';
import 'package:insurance_app/Screens/Authentication/code_input.dart';


class AccountVerification extends StatefulWidget {
  const AccountVerification({Key? key}) : super(key: key);

  @override
  State<AccountVerification> createState() => _AccountVerificationState();
}

class _AccountVerificationState extends State<AccountVerification> {
  final _emailController = TextEditingController();
  bool isValid = false;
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
              child: AppText("Account Verification",style:
              Styles.gothamBold(context,fontSize: 24.sp,
                  color: Colors.black),),
            ),
              Center(
                child: SizedBox(
                  width: 250.w,
                  child: AppText("we will send a code to the email in order to verify your account",
                    style:
                  Styles.gothamMedium(context,fontSize: 12.sp,
                      color: Colors.black),
                  maxLine: 3,textAlign: TextAlign.center,),
                ),
              ),
              20.y,

              Padding(
                padding: EdgeInsets.only(left: 20.w),
                child: AppText("Email", style: Styles.gothamMedium(context,
                )),
              ),
              10.y,
              Padding(
                padding: EdgeInsets.only(left: 20.w,right: 20.w),
                child: TextFormField(
                  onChanged: (value){
                    if(value.isNotEmpty){
                      setState(() {
                        isValid = true;
                      }
                      );
                    }else{
                      setState(() {
                        isValid = false;
                      });
                    }
                  },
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
              ),

          ],),),


          CustomButton(onTap: (){
            Navigator.of(context).push(MaterialPageRoute(builder: (context)=>const CodeInput()));
          },
            text: 'Send Code',
            bgColor:isValid == true? Colors.black : Colors.white,
            isBorder: true,
            horizontalMargin: 20.w,
            borderColor: Colors.black,
            textColor:isValid == true? Colors.white : Colors.black,
            borderRadius: 0.r,
            textFontWeight: FontWeight.normal,textSize: 14.sp,),
          40.y,
        ],
      ),
    );
  }
}
