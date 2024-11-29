import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:inso_ai/theme/theme_controller.dart';
import 'package:inso_ai/utils/text_styles.dart';

import '../../../utils/text_formatter.dart';
import '../controller/chat_controller.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ChatController chatController = Get.find<ChatController>();

    return GetBuilder(
      init: ThemeController(),
      builder: (controller) {
        int i = 0;
        var isLight = controller.currentTheme == lightTheme;
        var isDark = controller.currentTheme == darkTheme;
        var isMidnight = controller.currentTheme == midnightTheme;
        var isAmerica = controller.currentTheme == americaTheme;
        var isNeutral = controller.currentTheme == neutralTheme;
        var isOcean = controller.currentTheme == oceanTheme;
        var isWolverine = controller.currentTheme == wolverineTheme;
        var isSpartan = controller.currentTheme == spartanTheme;
        return Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            centerTitle: true,
            backgroundColor: CupertinoColors.black,
            title: Obx(() {
              return Theme(
                data: ThemeData.dark(),
                child:DropdownButton<String>(
                  underline: Container(color: Colors.transparent,) ,
                  value: chatController.selectedValue.value,
                  items: chatController.models.map((String option) {
                    return DropdownMenuItem<String>(
                      value: option,
                      child: Text(option,
                          style: titleMediumText(context)
                              .copyWith(color: Colors.white)),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {

                    chatController.selectedValue.value = newValue!;
                    print(chatController.selectedValue.value);
                    chatController.isLlama.value =
                    (newValue == chatController.llama);
                  },
                )
              );
            },)
            // GetBuilder<ModelController>(
            //   builder: (ctx) {
            //     return Text(isLlama? chatController.models[0] : chatController.models[1],
            //                 // ctx.selectedModel.value,
            //                 style: titleMediumText(context).copyWith(
            //
            //                   color: Colors.white
            //                 )
            //               );
            //   }
            // ),
          ),
          body: GestureDetector(
            onTap: () {
              FocusScope.of(context).requestFocus(FocusNode());
            },
            child: Container(
              padding: const EdgeInsets.only(top: 15),
              color: Colors.transparent,
              child: Column(
                children: [
                  Expanded(
                    child: Obx(() {
                      i++;
                      print('frequency $i');
                      return (chatController.isLlama.value
                              ? chatController.llamaMessages.isEmpty
                              : chatController.gemmaMessages.isEmpty)
                          ? Center(
                              child: Image.asset(
                                isDark
                                    ? 'assets/images/vector_black_logo.png'
                                    : "assets/images/white_logo.png",
                                width: 100.w,
                                height: 100.h,
                              ),
                            )
                          : ListView.builder(
                              controller: chatController.scrollController,
                              itemCount: chatController.isLlama.value
                                  ? chatController.llamaMessages.length
                                  : chatController.gemmaMessages.length,
                              itemBuilder: (context, index) {
                                return Obx(
                                  () {
                                    final message = chatController.isLlama.value
                                      ? chatController.llamaMessages[index]
                                      : chatController.gemmaMessages[index];
                                    return Align(
                                      alignment: message.isUser
                                          ? Alignment.centerRight
                                          : Alignment.centerLeft,
                                      child: Container(
                                        margin: EdgeInsets.symmetric(
                                            vertical: 5.h, horizontal: 10.w),
                                        padding: const EdgeInsets.all(15),
                                        decoration: BoxDecoration(
                                          color: message.isUser
                                              ? isDark
                                                  ? const Color(0xFF201F1F)
                                                  : const Color(0Xffececec)
                                              : Colors.transparent,
                                          borderRadius: BorderRadius.circular(30.r),
                                        ),
                                        // decoration: BoxDecoration(
                                        //   color: isSpartan
                                        //       ? message.isUser
                                        //           ? Colors.black
                                        //           : spartanGreen
                                        //       : isWolverine
                                        //           ? message.isUser
                                        //               ? wolverineBlue
                                        //               : wolverineYellow
                                        //           : isOcean
                                        //               ? message.isUser
                                        //                   ? oceanLight
                                        //                   : oceanPurple
                                        //               : isNeutral
                                        //                   ? message.isUser
                                        //                       ? neutralOrange
                                        //                       : neutralGreen
                                        //                   : isAmerica
                                        //                       ? message.isUser
                                        //                           ? americaRed
                                        //                           : americaBlue
                                        //                       : isDark
                                        //                           ? message.isUser ==
                                        //                                   false
                                        //                               ? const Color(
                                        //                                   0xFF201F1F)
                                        //                               : Colors
                                        //                                   .grey[300]
                                        //                           : isMidnight ==
                                        //                                   false
                                        //                               ? message.isUser ==
                                        //                                       false
                                        //                                   ? Colors.grey[
                                        //                                       300]
                                        //                                   : const Color(
                                        //                                       0xFF201F1F)
                                        //                               : message
                                        //                                       .isUser
                                        //                                   ? midnightTextFieldColor
                                        //                                   : midnightBoxColor,
                                        //   borderRadius: BorderRadius.circular(10),
                                        // ),
                                        child: FormattedTextWidget(
                                            formattedText: message.text,
                                            defaultStyle: TextStyle(
                                              fontWeight: FontWeight.w500,
                                              fontSize: 14.sp,
                                              color: isSpartan
                                                  ? Colors.white
                                                  : isOcean
                                                      ? Colors.black
                                                      : isNeutral
                                                          ? Colors.black
                                                          : isAmerica
                                                              ? Colors.white
                                                              : message.isUser
                                                                  ? isDark
                                                                      ? Colors.white
                                                                      : Colors.black
                                                                  : isDark
                                                                      ? Colors.white
                                                                      : Colors
                                                                          .black,
                                            )),
                                      ),
                                    );
                                  }
                                );
                              },
                            );
                    }),
                  ),
                  Obx(() {
                    return chatController.isTyping.value
                        ? Padding(
                            padding: EdgeInsets.all(8.0.r),
                            child: const Row(
                              children: [
                                TypingIndicator(),
                              ],
                            ),
                          )
                        : Container();
                  }),
                  // Obx(() {
                  //   return Column(
                  //     children: [
                  //       Text(
                  //         "${chatController.numberOfMessageLeft.value} free messages left",
                  //         style: normalText.copyWith(
                  //             color: isDark ? Colors.red : Colors.red),
                  //       ),
                  //     ],
                  //   );
                  // }),
                  Visibility(
                    visible: chatController.numberOfMessageLeft.value > 0,
                    child: Divider(
                      color: isDark ? Colors.white38 : null,
                    ),
                  ),
                  Visibility(
                    visible: chatController.numberOfMessageLeft.value > 0,
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 15.w),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              maxLines: 10,
                              minLines: 1,
                              textCapitalization: TextCapitalization.sentences,
                              controller: chatController.messageController,
                              onChanged: (value) {
                                // chatController.isTyping.value = value.isNotEmpty;
                              },
                              textInputAction: TextInputAction.send,
                              onSubmitted: (value) {
                                if (chatController
                                        .messageController.text.isNotEmpty &&
                                    !chatController.isTyping.value) {
                                  chatController.isLlama.value
                                      ? chatController.sendMessageToLlama(
                                          chatController.messageController.text)
                                      : chatController.sendMessageToGemma(
                                          chatController.messageController.text,
                                          );
                                  chatController.clearMessageController();
                                }
                              },
                              decoration: InputDecoration(
                                hintText: 'Ask inso anything',
                                hintStyle: normalText.copyWith(
                                  color: isDark || isMidnight
                                      ? Colors.white
                                      : Colors.black,
                                ),
                                border: InputBorder.none,
                              ),
                            ),
                          ),
                          Obx(() {
                            return Visibility(
                              visible: true,
                              child: GestureDetector(
                                onTap: chatController.isAiTyping.value
                                    ? () {
                                        print('Ai typing');
                                        chatController.isAiTyping.value = false;
                                        chatController.stop();
                                      }
                                    : () {
                                        if (chatController.messageController
                                            .text.isNotEmpty) {
                                          chatController.isLlama.value
                                              ? chatController
                                                  .sendMessageToLlama(
                                                      chatController
                                                          .messageController
                                                          .text)
                                              : chatController
                                                  .sendMessageToGemma(
                                                      chatController
                                                          .messageController
                                                          .text,
                                                      );
                                          chatController
                                              .clearMessageController();
                                          chatController.isAiTyping.value =
                                              true;
                                          FocusManager.instance.primaryFocus
                                              ?.unfocus();
                                        }
                                      },
                                // onTap: chatController.isTyping.value
                                //     ? chatController.stop
                                //     : () {
                                //         if (chatController.isAiTyping.value) {
                                //           chatController.stopResponse = true;
                                //         } else {
                                //           if (chatController.messageController
                                //               .text.isNotEmpty) {
                                //             isLlama?
                                //             chatController.sendMessageToLlama(
                                //                 chatController
                                //                     .messageController.text):
                                //             chatController.sendMessageToGemma(
                                //                 chatController.messageController.text);
                                //             chatController
                                //                 .clearMessageController();
                                //             FocusManager.instance.primaryFocus
                                //                 ?.unfocus();
                                //           }
                                //         }
                                //       },
                                child: Image.asset(
                                  chatController.isAiTyping.value
                                      ? 'assets/images/stop_icon.png'
                                      : 'assets/images/send.png',
                                  color: isDark || isMidnight
                                      ? Colors.white
                                      : Colors.black,
                                  height: 25.h,
                                  width: 25.w,
                                ),
                              ),
                            );
                          }),
                        ],
                      ),
                    ),
                  ),
                  Visibility(
                      visible: chatController.numberOfMessageLeft.value <= 0,
                      child: SizedBox(height: 10.h)),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

}

class TypingIndicator extends StatefulWidget {
  const TypingIndicator({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _TypingIndicatorState createState() => _TypingIndicatorState();
}

class _TypingIndicatorState extends State<TypingIndicator>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<int> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    )..repeat(reverse: true);
    _animation = IntTween(begin: 1, end: 3).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        String dots = '.' * _animation.value;
        return Text('inso is thinking$dots',
            style: const TextStyle(color: Colors.grey));
      },
    );
  }
}
