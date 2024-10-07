import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:inso_ai/screens/Chat/repo/chat_repo.dart';
import 'package:inso_ai/screens/auth/controller/auth_controller.dart';
import 'package:inso_ai/utils/key_chain.dart';
import 'package:inso_ai/utils/common_utils.dart';

import '../model/chat_message.dart';

class ChatController extends GetxController {
  final ChatRepo chatRepo = Get.find<ChatRepo>();
  var numberOfMessageLeft = 5.obs;
  var isTyping = false.obs;
  var isAiTyping = false.obs;
  var chatTitle = 'Chat'.obs;
  var messages = <Message>[].obs;
  var stopResponse = false;
  var isMessageTextEmpty = true.obs;
  var messageController = TextEditingController();
  ScrollController scrollController = ScrollController();

  @override
  void onInit() {
    super.onInit();
    Keychain().getNumberOfFreeMessages().then((value) {
      // this.numberOfMessageLeft.value = value;
    });
  }

  List<String> models = ["Llama 3.1 8B", "Gemma 2 9B", "Smaug 34B"];

  // Observable selected model
  var selectedModel = "Llama 3.1 8B".obs;

  // Function to update the selected model
  void updateModel(String model) {
    selectedModel.value = model;
  }

  Future<void> sendMessage(
    String text,
  ) async {
    stopResponse = false;
    if (text.isEmpty) {
      return;
    }
    messages.insert(0, Message(text: text, isUser: true));
    isTyping.value = true;
    isAiTyping.value = true;
    try {
      // Initialize a new bot message to keep updating
      Message botMessage = Message(text: '', isUser: false);

      var message = "";
      ChatResponse chtRespns = await chatRepo.fetchChatResponse(text);
      message = chtRespns.data?.responseData?.response ?? "";
      currentSessionId = chtRespns.data?.sessionId ?? "";
      if (kDebugMode) {
        print(currentSessionId);
      }
      if (kDebugMode) {
        print(message);
      }
      messages.insert(0, botMessage);
      scrollToBottom();
      isTyping.value = false;

      if (message.isNotEmpty &&
          message.startsWith('"') &&
          message.endsWith('"')) {
        message = message.substring(1, message.length - 1);
      }

      final List<String> words = message.split(' ');

      for (int i = 0; i < words.length; i++) {
        if (stopResponse) {
          break;
        }
        await Future.delayed(const Duration(milliseconds: 100));
        botMessage.text += '${words[i]} ';
        messages.refresh();
      }
      isAiTyping.value = false;
      await Keychain().decreaseNumberOfFreeMessages();
      // this.numberOfMessageLeft.value =
      //     await Keychain().getNumberOfFreeMessages();
    } catch (e) {
      isAiTyping.value = false;
      if (kDebugMode) {
        print('Error fetching chat response: ${e.toString()}');
      }
      Get.find<AuthController>().logout();
      messages.insert(
          0, Message(text: 'Error: ${e.toString()}', isUser: false));
      removeAllMessages();
    } finally {
      isTyping.value = false;
    }
  }

  void removeAllMessages() {
    messages.value = [];
  }

  void clearMessageController() {
    messageController.clear();
  }

  void scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
      );
    });
  }
}

class Message {
  String text;
  final bool isUser;

  Message({required this.text, required this.isUser});
}
