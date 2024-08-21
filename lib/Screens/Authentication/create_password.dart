import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:insurance_app/Common/app_text.dart';
import 'package:insurance_app/Data/DataSources/text_styles.dart';

class CreatePassword extends StatefulWidget {
  const CreatePassword({Key? key}) : super(key: key);

  @override
  State<CreatePassword> createState() => _CreatePasswordState();
}

class _CreatePasswordState extends State<CreatePassword> {
  List<TextEditingController> controllers = List.generate(5, (index) => TextEditingController());
  FocusNode currentFocus = FocusNode();

  @override
  void initState() {
    super.initState();

    // Set up focus listeners for text fields
    for (int i = 0; i < controllers.length; i++) {
      controllers[i].addListener(() {
        if (controllers[i].text.isNotEmpty && i < controllers.length - 1) {
          // FocusScope.of(context).requestFocus(controllers[i + 1]);
        }
      });
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AppText("Create password",
                style: Styles.gothamBold(context,
                color: Colors.black,fontSize: 24.sp)),

            // Row(
            //   mainAxisAlignment: MainAxisAlignment.center,
            //   children: List.generate(5, (index) => Padding(
            //     padding:  EdgeInsets.all(18.r),
            //     child: Container(
            //       width: 10.w,
            //       height: 10.h,
            //       decoration: BoxDecoration(
            //         color: Colors.grey,
            //         shape: BoxShape.circle,
            //       ),
            //     ),
            //   )),
            // ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                5,
                    (index) => Padding(
                  padding: EdgeInsets.all(10),
                  child: Container(
                    width: 20.w,
                    height: 20.h,
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.transparent, // You can customize the border color
                        // width: 2,
                      ),
                    ),
                    alignment: Alignment.center,
                    child: TextFormField(
                      controller: controllers[index],
                      focusNode: index == 0 ? currentFocus : null,
                      keyboardType: TextInputType.number,
                      enabled: false,
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 18),
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.zero,
                      ),
                      onChanged: (value) {
                        // Handle PIN entry here
                        if (value.isNotEmpty && index < controllers.length - 1) {
                          // FocusScope.of(context).requestFocus(controllers[index + 1].nextFocus());
                        }
                      },
                      obscureText: true, // Hide the entered digits with dots
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
