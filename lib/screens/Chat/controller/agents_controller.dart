import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:inso_ai/screens/Chat/model/model_response.dart';
import 'package:inso_ai/screens/history/model/history_model.dart';
import 'package:inso_ai/utils/http_client.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

import '../model/chat_message.dart';
import '../model/response_chunk_model.dart';
import 'chat_controller.dart';

class AgentsController extends GetxController with StateMixin<List<AgentData>> {
  // final _models = [
  //   AgentData(
  //     title: 'Llama 3.1 8B',
  //     socket: SocketData(
  //       base: 'https://insocloud.com/llama',
  //       emmit: 'ask_question',
  //       chunk: 'response_chunk_received',
  //       response: 'response_received',
  //     ),
  //     history: '/ason-ai/get-response-from-db/',
  //   ),
  //   AgentData(
  //     title: 'Gemma 2 9B',
  //     socket: SocketData(
  //       base: 'https://insocloud.com/gemma',
  //       emmit: 'gemma_ask_question',
  //       chunk: 'gemma_response_chunk_received',
  //       response: 'gemma_response_received',
  //     ),
  //     history: '/gemma2-ai/get-all-response-by-userid/',
  //   ),
  //   AgentData(
  //     title: 'Mistral',
  //     socket: SocketData(
  //       base: 'https://insocloud.com/mistral',
  //       emmit: 'mistral_ask_question',
  //       chunk: 'mistral_response_chunk_received',
  //       response: 'mistral_response_received',
  //     ),
  //     history: '/mistral-ai/get-all-response-by-userid/',
  //   ),
  // ];

  TextEditingController messageController = TextEditingController();
  late final _liveSockets = <IO.Socket?>[];
  final _histories = <RxList<AiSession>>[];
  final _messages = <RxList<Message>>[];
  final activeAgent = 0.obs;
  String? _sessionId;

  AgentsController(this.pref, this.api);

  final List<CallbackInterface> _callbacks = [];
  final SharedPreferences pref;
  final HttpClient api;

  @override
  void onInit() {
    super.onInit();
    ever(activeAgent, (int id) {
      print('Active agent changed to: $id');
      if (history.isEmpty) fetchHistory();
    });
  }

  Future<void> loadSafely() async {
    final agents = pref.getString('agents');
    if (agents != null) {
      updateState(AiModelResponse.fromJson(jsonDecode(agents)).data);
      fetchModels();
    } else {
      await fetchModels();
    }
    setup();
  }

  void updateState(List<AgentData> data) {
    final filtered = data.where((e) => e.enabled).toList();
    final defaultIndex = filtered.indexWhere((e) => e.isDefault);
    if (defaultIndex != -1) filtered.insert(0, filtered.removeAt(defaultIndex));
    change(filtered, status: RxStatus.success());
  }

  void setup() {
    if (state?.isEmpty ?? true) return;
    for (final _ in state ?? []) {
      _histories.add(<AiSession>[].obs);
      _messages.add(<Message>[].obs);
      _liveSockets.add(null);
    }
    initAgent();
  }

  String? get sessionId => _sessionId;

  String get title => state?[activeAgent.value].title ?? '';

  List<AiSession> get history => _histories[activeAgent.value];

  RxList<Message> get messages => _messages[activeAgent.value];

  List<String> get names => state?.map((e) => e.title).toList() ?? [];

  void updateSessionId(String? sessionId) => _sessionId = sessionId;

  void addCallback(CallbackInterface callback) => _callbacks.add(callback);

  void setActive(int id) {
    final n = state?.length ?? 0;
    if (id >= n || id < 0) throw Exception('Invalid agent id');
    if (status == RxStatus.loading()) return print('Loading: $title');
    activeAgent.value = id;

    initAgent();
  }

  initAgent() {
    final id = activeAgent.value;
    if (id < 0 || id >= (state?.length ?? 0)) return;
    if (_liveSockets[id] != null) return _liveSockets[id]!;

    change(state, status: RxStatus.loading());
    final socketData = state![id].socket;
    _liveSockets[id] = _initSocket(
      socketData.base,
      socketData.chunk,
      socketData.response,
    );
  }

  IO.Socket _initSocket(
    String base,
    String chunkChannel,
    String responseChannel,
  ) {
    final socket = IO.io(base, <String, dynamic>{
      'transports': ['websocket'],
      'autoConnect': false,
    });

    socket.on(chunkChannel, (data) {
      print('$chunkChannel: $data');
      final response = ChunkWrapper.fromJson(data);
      final msg = Message(text: response.chunk.response, isUser: false)
        ..isChunk = !response.chunk.done;
      updateMessages(msg);
      _callbacks.forEach((listener) => listener.onChunkReceive(msg));
    });

    socket.on(responseChannel, (data) {
      print('$responseChannel: $data');
      final response = ResponseData.fromJson(data);
      _sessionId = response.sessionId ?? '';
      _callbacks.forEach((listener) => listener.onCompleteResponse(sessionId!));
      fetchHistory();
    });

    socket.onConnect((_) {
      print('Connected: $base');
      change(state, status: RxStatus.success());
    });
    socket.onDisconnect((_) => print('Disconnected: $base'));

    return socket.connect();
  }

  @override
  void dispose() {
    for (final socket in _liveSockets) {
      socket?.disconnect();
      socket?.destroy();
    }
    super.dispose();
  }

  void ask(String prompt) {
    if (status == RxStatus.loading()) return;
    print([activeAgent.value, _liveSockets]);
    final socket = _liveSockets[activeAgent.value];
    if (socket == null) {
      print('$title Socket is null');
      return;
    }
    final channel = state![activeAgent.value].socket.emmit;
    socket.emit(channel, {
      'userId': pref.getString('userId'),
      'sessionId': sessionId,
      'prompt': prompt,
    });
    updateMessages(Message(text: prompt, isUser: true));
  }

  void stop() {
    if (status == RxStatus.loading()) return;
    final socket = _liveSockets[activeAgent.value]!;
    socket.emit('end', {
      'sessionId': sessionId,
      'userId': pref.getString('userId'),
    });
  }

  void updateMessages(Message msg) {
    if (messages.isNotEmpty && messages.last.isChunk && msg.isChunk) {
      msg = messages.removeLast().addChunk(msg);
    }
    messages.add(msg);
    messages.refresh();
  }

  Future<void> fetchModels() async {
    final response = await api.get('/socket-endpoint/all-model');
    updateState(AiModelResponse.fromJson(response).data);
    pref.setString('agents', jsonEncode(response));
  }

  Future<void> fetchHistory() async {
    var userID = pref.getString('userId') ?? "";
    final history = state?[activeAgent.value].history ?? '';
    final response = await api.get(history + userID);
    final historyResponse = HistoryModel.fromJson(response);
    if (historyResponse.success) {
      _histories[activeAgent.value].value =
          historyResponse.data.sessions.reversed.toList();
    }
  }

  Future<void> deleteHistory(String chatID) async {
    final delete = state?[activeAgent.value].delete ?? '';
    final response = await api.delete(delete + chatID, body: {});
    if (response['code'] == 200) history.removeWhere((e) => e.id == chatID);
  }
}

abstract class CallbackInterface {
  void onChunkReceive(Message msg);

  void onCompleteResponse(String sessionId);
}
