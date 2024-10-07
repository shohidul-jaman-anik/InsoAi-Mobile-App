import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../utils/constants.dart';
import '../../../utils/http_client.dart';
import '../model/chat_history_model.dart';

class Chathistoryrepo {
  Chathistoryrepo({
    required this.apiClient,
    required this.sharedPreferences,
  });

  final HttpClient apiClient;
  final SharedPreferences sharedPreferences;

  Future<ChatHistoryModel> fetchHistory({
    required String userID,
  }) async {
    if (kDebugMode) {
      print(ApiConstants.baseUrl + ApiConstants.history + userID);
    }
    final response = await apiClient.get(
      ApiConstants.history + userID,
    );
    return ChatHistoryModel.fromJson(response);
  }

  Future<void> deleteHistory({
    required String chatID,
  }) async {
    final response = await apiClient.delete(
      ApiConstants.deleteHistory + chatID,
      body: {},
    );
    if (kDebugMode) {
      print("Deleted chat: $response");
    }
  }
}
