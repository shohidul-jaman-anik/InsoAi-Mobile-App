class AiModelResponse {
  final String status;
  final String message;
  final List<AgentData> data;

  AiModelResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory AiModelResponse.fromJson(Map<String, dynamic> json) {
    return AiModelResponse(
      status: json['status'],
      message: json['message'],
      data: List<AgentData>.from(
          json['data'].map((item) => AgentData.fromJson(item))),
    );
  }
}

class AgentData {
  final String title, history, delete;
  final SocketData socket;

  AgentData({
    required this.title,
    required this.socket,
    required this.history,
    required this.delete,
  });

  factory AgentData.fromJson(Map<String, dynamic> json) {
    return AgentData(
      title: json['title'],
      socket: SocketData.fromJson(json['socket']),
      history: json['history'],
      delete: json['delete'] ?? '',
    );
  }
}

class SocketData {
  final String base, emmit, chunk, response;

  SocketData({
    required this.base,
    required this.emmit,
    required this.chunk,
    required this.response,
  });

  factory SocketData.fromJson(Map<String, dynamic> json) {
    return SocketData(
      base: json['base'],
      emmit: json['emmit'],
      chunk: json['chunk'],
      response: json['response'],
    );
  }
}
