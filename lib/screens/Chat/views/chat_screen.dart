import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:inso_ai/screens/model/model_controller.dart';
import 'package:inso_ai/theme/theme_controller.dart';
import 'package:inso_ai/utils/text_styles.dart';

import '../../../utils/text_formatter.dart';
import '../controller/chat_controller.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ChatController chatController = Get.put(ChatController());

    return GetBuilder(
      init: ThemeController(),
      builder: (controller) {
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
            title: GetBuilder<ModelController>(
              builder: (ctx) {
                return Text(
                            ctx.selectedModel.value,
                            style: titleMediumText(context).copyWith(

                              color: Colors.white
                            )
                          );
              }
            ),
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
                      return chatController.messages.isEmpty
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
                              reverse: true,
                              controller: chatController.scrollController,
                              itemCount: chatController.messages.length,
                              itemBuilder: (context, index) {
                                final message = chatController.messages[index];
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
                                  chatController.sendMessage(
                                      chatController.messageController.text);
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
                              visible: !chatController.isTyping.value,
                              child: GestureDetector(
                                onTap: chatController.isTyping.value
                                    ? null
                                    : () {
                                        if (chatController.isAiTyping.value) {
                                          chatController.stopResponse = true;
                                        } else {
                                          if (chatController.messageController
                                              .text.isNotEmpty) {
                                            chatController.sendMessage(
                                                chatController
                                                    .messageController.text);
                                            chatController
                                                .clearMessageController();
                                            FocusManager.instance.primaryFocus
                                                ?.unfocus();
                                          }
                                        }
                                      },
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
