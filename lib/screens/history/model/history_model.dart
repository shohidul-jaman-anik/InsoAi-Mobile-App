class HistoryModel {
  int statusCode;
  bool success;
  String message;
  UserData data;

  HistoryModel({
    required this.statusCode,
    required this.success,
    required this.message,
    required this.data,
  });

  factory HistoryModel.fromJson(Map<String, dynamic> json) {
    return HistoryModel(
      statusCode: json['statusCode'],
      success: json['success'],
      message: json['message'],
      data: UserData.fromJson(json['data']),
    );
  }
}

class UserData {
  String id;
  String email;
  String profile;
  List<AiSession> sessions;

  UserData({
    required this.id,
    required this.email,
    required this.profile,
    required this.sessions,
  });

  factory UserData.fromJson(Map<String, dynamic> json) {
    List<AiSession> sessionsList = [];
    for (final e in json.entries) {
      if (e.value is List) {
        sessionsList = (e.value as List)
            .map((e) => AiSession.fromJson(e as Map<String, dynamic>))
            .toList();
        break;
      }
    }

    return UserData(
      id: json['_id'],
      email: json['email'],
      profile: json['profile'],
      sessions: sessionsList,
    );
  }
}

class AiSession {
  String id;
  String user;
  String sessionId;
  List<Response> responses;
  String createdAt;
  int v;

  AiSession({
    required this.id,
    required this.user,
    required this.sessionId,
    required this.responses,
    required this.createdAt,
    required this.v,
  });

  factory AiSession.fromJson(Map<String, dynamic> json) {
    var responsesFromJson = json['responses'] as List;
    List<Response> responsesList =
        responsesFromJson.map((i) => Response.fromJson(i)).toList();

    return AiSession(
      id: json['_id'],
      user: json['user'],
      sessionId: json['sessionId'],
      responses: responsesList,
      createdAt: json['createdAt'],
      v: json['__v'],
    );
  }
}

class Response {
  String response;
  String prompt;
  bool done;
  int totalDuration;
  int loadDuration;
  String createdAt;
  String id;

  Response({
    required this.response,
    required this.prompt,
    required this.done,
    required this.totalDuration,
    required this.loadDuration,
    required this.createdAt,
    required this.id,
  });

  factory Response.fromJson(Map<String, dynamic> json) {
    return Response(
      response: json['response'],
      prompt: json['prompt'],
      done: json['done'],
      totalDuration: json['total_duration'],
      loadDuration: json['load_duration'],
      createdAt: json['created_at'],
      id: json['_id'],
    );
  }
}
