import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

import '../model/chat_message.dart';
import '../model/response_chunk_model.dart';
import 'chat_controller.dart';

class AgentsController extends GetxController with StateMixin {
  final _models = [
    {
      'title': 'Llama 3.1 8B',
      'socket': {
        'base': 'https://insocloud.com/llama',
        'emmit': 'ask_question',
        'chunk': 'response_chunk_received',
        'response': 'response_received',
      },
      'history': '/ason-ai/get-response-from-db/'
    },
    {
      'title': 'Gemma 2 9B',
      'socket': {
        'base': 'https://insocloud.com/gemma',
        'emmit': 'gemma_ask_question',
        'chunk': 'gemma_response_chunk_received',
        'response': 'gemma_response_received',
      },
      'history': '/gemma2-ai/get-all-response-by-userid/'

    },
    {
      'title': 'Mistral',
      'socket': {
        'base': 'https://insocloud.com/mistral',
        'emmit': 'mistral_ask_question',
        'chunk': 'mistral_response_chunk_received',
        'response': 'mistral_response_received',
      },
      'history': '/mistral-ai/get-all-response-by-userid/'
    }
  ];

  TextEditingController messageController = TextEditingController();
  late final _liveSockets = <IO.Socket?>[];
  final _messages = <RxList<Message>>[];
  String _sessionId = '';
  int _activeAgent = 0;

  AgentsController(this.comInterface, this.prefs);

  final ComInterface comInterface;
  final SharedPreferences prefs;

  @override
  void onInit() {
    super.onInit();
    for (final _ in _models) {
      _messages.add(<Message>[].obs);
      _liveSockets.add(null);
    }
    initAgent();
  }

  int get activeAgent => _activeAgent;

  String get sessionId => _sessionId;

  String get title => _models[_activeAgent]['title'] as String;

  String get history =>
      "${_models[_activeAgent]['history']}${prefs.getString('userId')}";

  RxList<Message> get messages => _messages[_activeAgent];

  List<String> get names => _models.map((e) => e['title'] as String).toList();

  void setActive(int id) {
    if (id >= _models.length || id < 0) throw Exception('Invalid agent id');
    if (status == RxStatus.loading()) return print('Loading: $title');
    _activeAgent = id;

    initAgent();
  }

  IO.Socket initAgent() {
    final id = _activeAgent;
    if (_liveSockets[id] != null) return _liveSockets[id]!;

    change(null, status: RxStatus.loading());
    final socketData = _models[id]['socket'] as Map;
    final base = socketData['base'] as String;
    final chunkChannel = socketData['chunk'] as String;
    final responseChannel = socketData['response'] as String;
    return _liveSockets[id] = _initSocket(base, chunkChannel, responseChannel);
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
      comInterface.onChunkReceive(msg);
    });

    socket.on(responseChannel, (data) {
      print('$responseChannel: $data');
      final response = ResponseData.fromJson(data);
      _sessionId = response.sessionId ?? '';
      // historyController.fetchHistory();
      comInterface.onCompleteResponse(sessionId);
    });

    socket.onConnect((_) {
      print('Connected: $base');
      change(null, status: RxStatus.success());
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
    final model = _models[_activeAgent];
    final channel = (model['socket'] as Map)['emmit'] as String;
    socket.emit(channel, {
      'userId': prefs.getString('userId'),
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


}

abstract class ComInterface {
  void onChunkReceive(Message msg);
  void onCompleteResponse(String sessionId);
}



