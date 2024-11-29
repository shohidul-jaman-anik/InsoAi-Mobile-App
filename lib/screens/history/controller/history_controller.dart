import 'package:flutter/foundation.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:get/get.dart';
import 'package:inso_ai/screens/Chat/controller/agents_controller.dart';
import 'package:inso_ai/screens/Chat/controller/chat_controller.dart';
import 'package:inso_ai/utils/constants.dart';

class HistoryController extends GetxController {

  final agent = Get.find<AgentsController>();
  var isLoading = false.obs;
  // var llamaChatHistory = <LlamaAiSession>[].obs;
  // var gemmaChatHistory = <Gemma2AiSessions>[].obs;
  Map<int, SlidableController> map = {};

@override
  onInit() {
    super.onInit();
    fetchHistory();
  }

  Future<void> fetchHistory() async {
    closeAllSlidable();
    isLoading.value = true;
    try {
      await agent.fetchHistory();
    } catch (e) {
      print(e);
    }
    isLoading.value = false;
    return null;
  }

  // Future<List<Gemma2AiSessions>?> fetchGemmaHistory() async {
  //   closeAllSlidable();
  //   isLoading.value = true;
  //   var userID = _repo.sharedPreferences.getString('userId') ?? "";
  //   try {
  //     GemmaHistoryModel gemmaResponse = await _repo.fetchGemmaHistory(userID: userID);
  //     isLoading.value = false;
  //     if (gemmaResponse.success == true ) {
  //       gemmaChatHistory.value = gemmaResponse.data.gemma2AiSessions.reversed.toList();
  //       return gemmaResponse.data.gemma2AiSessions.reversed.toList();
  //     } else {
  //       isLoading.value = false;
  //       // Get.snackbar("Error", respone.message , colorText: Colors.black);
  //     }
  //   } catch (e) {
  //     isLoading.value = false;
  //     // Get.snackbar("Error", e.toString(), colorText: Colors.black);
  //   }
  //   return null;
  // }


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

  // Future<void> deleteLlamaChat(String sessionId) async {
  //   try {
  //     await _repo.deleteLlamaHistory(chatID: sessionId);
  //    await fetchHistory();
  //   } catch (e) {
  //     // Handle errors if necessary
  //
  //     if (kDebugMode) {
  //       print("Error deleting chat: $e");
  //     }
  //   }
  // }
  // Future<void> deleteGemmaChat(String sessionId) async {
  //   try {
  //     await _repo.deleteGemmaHistory(chatID: sessionId);
  //    await fetchGemmaHistory();
  //   } catch (e) {
  //     // Handle errors if necessary
  //
  //     if (kDebugMode) {
  //       print("Error deleting chat: $e");
  //     }
  //   }
  // }
}
