import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:get/get.dart';
import 'package:inso_ai/screens/Chat/controller/chat_controller.dart';
import 'package:inso_ai/screens/history/controller/history_controller.dart';
import 'package:inso_ai/screens/history/model/chat_history_model.dart';
import 'package:inso_ai/theme/theme_controller.dart';
import 'package:inso_ai/utils/common_utils.dart';
import 'package:inso_ai/utils/text_styles.dart';

import '../home/home_screen.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen>
    implements TickerProvider {
  HistoryController historyController = Get.put(HistoryController());
  ThemeController themeController = Get.find<ThemeController>();

  @override
  void initState() {
    super.initState();
  }

  void _showDeleteDialog(BuildContext context, LlamaAiSession chat) {
    var isDark = themeController.currentTheme == darkTheme;

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(
          'Delete',
          style: boldText.copyWith(
            color: isDark ? Colors.white : Colors.black,
          ),
        ),
        content: Text(
          'Are you sure you want to delete this chat?',
          style: normalText.copyWith(fontSize: 12.5),
        ),
        actions: [
          TextButton(
            style: TextButton.styleFrom(
              foregroundColor: Colors.black,
            ),
            onPressed: () {
              Get.back(); // Just dismiss the dialog
            },
            child: Text(
              'Cancel',
              style: boldText.copyWith(
                color: isDark ? Colors.white : Colors.black,
              ),
            ),
          ),
          TextButton(
            style: TextButton.styleFrom(
              foregroundColor: Colors.black,
            ),
            onPressed: () {
              historyController.deleteChat(chat.id);
              Get.back();
            },
            child: Text(
              'Delete',
              style: boldText.copyWith(
                color: isDark ? Colors.white : Colors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      var isLight = themeController.currentTheme == lightTheme;
      var isDark = themeController.currentTheme == darkTheme;
      var isMidnight = themeController.currentTheme == midnightTheme;
      var isAmerica = themeController.currentTheme == americaTheme;
      var isNeutral = themeController.currentTheme == neutralTheme;
      var isOcean = themeController.currentTheme == oceanTheme;
      var isWolverine = themeController.currentTheme == wolverineTheme;
      var isSpartan = themeController.currentTheme == spartanTheme;

      return Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: CupertinoColors.black,
          title: Text('History',  style: titleMediumText(context).copyWith(

            color: Colors.white
          ),),
          // titleTextStyle: boldText.copyWith(
          //   fontSize: 18.sp,
          //   color: isWolverine
          //       ? wolverineYellow
          //       : isDark || isMidnight || isAmerica || isOcean || isSpartan
          //           ? Colors.white
          //           : isLight
          //               ? Colors.white
          //               : Colors.black,
          // ),
        ),
        body: Padding(
          padding:  EdgeInsets.all(16.0.r),
          child: Column(
            children: [
              InkWell(
                onTap: () {
                  if (historyController.ifAnyDeleteButtonOpen()) {
                    historyController.closeAllSlidable();
                    return;
                  } else {
                    HomeController controller = Get.find();
                    ChatController chatcontroller = Get.find();
                    chatcontroller.removeAllMessages();
                    controller.changeTab(0);
                    currentSessionId = null;
                  }
                },
                child: Container(
                  height: 60.h,
                  margin:  EdgeInsets.symmetric(vertical: 5.h),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: isDark
                        ? const Color(0xFF201F1F)
                        : isMidnight
                            ? midnightBoxColor
                            : isNeutral
                                ? neutralGreen
                                : isOcean
                                    ? oceanLight
                                    : const Color(0xffF7F7F7),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  padding: EdgeInsets.all(12.r),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'New Chat',
                        style: boldText.copyWith(
                          color: isDark || isMidnight
                              ? Colors.white
                              : Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: historyController.isLoading.value
                    ? Center(
                        child: SizedBox(
                            width: 50.w,
                            height: 50.h,
                            child: CircularProgressIndicator(
                              color: isDark ? Colors.white : Colors.black,
                            )),
                      )
                    : historyController.chatHistory.isEmpty
                        ? Center(
                            child: Text(
                            "No Chat History",
                            style: boldText.copyWith(color: Colors.black),
                          ))
                        : ListView.builder(
                            itemCount: historyController.chatHistory.length,
                            itemBuilder: (context, index) {
                              SlidableController slidableController =
                                  historyController.map[index] ??
                                      SlidableController(this);
                              historyController.map[index] =
                                  slidableController;

                              final chat = historyController.chatHistory[index];
                              return Slidable(
                                controller: slidableController,
                                endActionPane: ActionPane(
                                  extentRatio: 0.3,
                                  motion: const BehindMotion(),
                                  children: [
                                    SlidableAction(
                                      onPressed: (v) {
                                        _showDeleteDialog(context, chat);
                                      },
                                      borderRadius: BorderRadius.only(
                                        topRight: Radius.circular(12.r),
                                        bottomRight: Radius.circular(12.r),
                                      ),
                                      backgroundColor: Colors.red,
                                      icon: Icons.delete,
                                    ),
                                  ],
                                ),
                                child: GestureDetector(
                                  onTap: () {
                                    if (historyController
                                        .ifAnyDeleteButtonOpen()) {
                                      historyController.closeAllSlidable();
                                      return;
                                    }
                                    ChatController chatcontroller = Get.find();

                                    List<Message> newMessages = [];
                                    for (int i = chat.responses.length - 1;
                                        i >= 0;
                                        i--) {
                                      newMessages.add(Message(
                                        text: chat.responses[i].response,
                                        isUser: false,
                                      ));

                                      newMessages.add(Message(
                                        text: chat.responses[i].prompt,
                                        isUser: true,
                                      ));

                                      chatcontroller.messages.value =
                                          newMessages;
                                    }
                                    currentSessionId = chat.sessionId ;
                                    HomeController controller = Get.find();
                                    controller.changeTab(0);
                                  },
                                  child: Container(
                                    // height: 60.h,
                                    margin:
                                         EdgeInsets.symmetric(vertical: 5.h),
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                      color: isDark
                                          ? const Color(0xFF201F1F)
                                          : isMidnight
                                              ? midnightBoxColor
                                              : isNeutral
                                                  ? neutralGreen
                                                  : isOcean
                                                      ? oceanLight
                                                      : const Color(0xffF7F7F7),
                                      borderRadius: BorderRadius.circular(12.r),
                                    ),
                                    padding: EdgeInsets.all(12.r),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 8.0),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            maxLines: 1,
                                            chat.responses.first.prompt,
                                            style: normalText.copyWith(
                                              color: isDark || isMidnight
                                                  ? Colors.white
                                                  : Colors.black,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
              ),
            ],
          ),
        ),
      );
    });
  }

  @override
  Ticker createTicker(TickerCallback onTick) {
 
    return Ticker(onTick);
  }
}
