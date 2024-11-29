import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:inso_ai/screens/Chat/model/model_response.dart';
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
  final _messages = <RxList<Message>>[];
  String _sessionId = '';
  int _activeAgent = 0;

  AgentsController(this.pref, this.api);

  final List<CallbackInterface> _callbacks = [];
  final SharedPreferences pref;
  final HttpClient api;

  void setup() {
    for (final _ in state ?? []) {
      _messages.add(<Message>[].obs);
      _liveSockets.add(null);
    }
    initAgent();
  }

  int get activeAgent => _activeAgent;

  String get sessionId => _sessionId;

  String get title => state?[_activeAgent].title ?? '';

  String get history => state?[_activeAgent].history ?? '';

  RxList<Message> get messages => _messages[_activeAgent];

  List<String> get names => state?.map((e) => e.title).toList() ?? [];

  void addCallback(CallbackInterface callback) => _callbacks.add(callback);

  void setActive(int id) {
    final n = state?.length ?? 0;
    if (id >= n || id < 0) throw Exception('Invalid agent id');
    if (status == RxStatus.loading()) return print('Loading: $title');
    _activeAgent = id;

    initAgent();
  }

  initAgent() {
    final id = _activeAgent;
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
      // historyController.fetchHistory();
      _callbacks.forEach((listener) => listener.onCompleteResponse(sessionId));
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
    print([_activeAgent, _liveSockets]);
    final socket = _liveSockets[_activeAgent]!;
    final channel = state![_activeAgent].socket.emmit;
    socket.emit(channel, {
      'userId': pref.getString('userId'),
      'sessionId': sessionId,
      'prompt': prompt,
    });
    updateMessages(Message(text: prompt, isUser: true));
  }

  void updateMessages(Message msg) {
    if (messages.isNotEmpty && messages.last.isChunk && msg.isChunk) {
      msg = messages.removeLast().addChunk(msg);
    }
    messages.add(msg);
    messages.refresh();
  }

  Future<void> fetch() async {
    final response = await api.get('/socket-endpoint/all-model');
    final data = AiModelResponse.fromJson(response);
    change(data.data, status: RxStatus.success());
    setup();
  }
}

abstract class CallbackInterface {
  void onChunkReceive(Message msg);

  void onCompleteResponse(String sessionId);
}
