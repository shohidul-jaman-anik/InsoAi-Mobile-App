import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:get/get.dart';

import '../model/chat_history_model.dart';
import '../repo/chat_history_repo.dart';

class HistoryController extends GetxController {
  final Chathistoryrepo _repo = Get.find<Chathistoryrepo>();
  var isLoading = false.obs;
  var chatHistory = <LlamaAiSession>[].obs;
  Map<int, SlidableController> map = {};

  Future<List<LlamaAiSession>?> fetchHistory() async {
    closeAllSlidable();
    isLoading.value = true;
    var userID = _repo.sharedPreferences.getString('userId') ?? "";
    try {
      ChatHistoryModel respone = await _repo.fetchHistory(userID: userID);
      isLoading.value = false;
      if (respone.success == true) {
        chatHistory.value = respone.data.llamaAiSessions.reversed.toList();
        return respone.data.llamaAiSessions.reversed.toList();
      } else {
        isLoading.value = false;
        Get.snackbar("Error", respone.message , colorText: Colors.black);
      }
    } catch (e) {
      isLoading.value = false;
      Get.snackbar("Error", e.toString(), colorText: Colors.black);
    }
    return null;
  }

  bool ifAnyDeleteButtonOpen() {
    for (var element in map.values) {
      if (element.actionPaneType.value == ActionPaneType.end) {
        return true;
      }
    }
    return false;
  }

  closeAllSlidable() {
    for (var element in map.values) {
      element.close();
    }
  }

  Future<void> deleteChat(String sessionId) async {
    try {
      await _repo.deleteHistory(chatID: sessionId);
      fetchHistory();
    } catch (e) {
      // Handle errors if necessary
      if (kDebugMode) {
        print("Error deleting chat: $e");
      }
    }
  }
}
