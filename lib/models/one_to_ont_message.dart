import 'dart:convert';

OneToOneMessageModel oneToOneMessageModelFromJson(String str) =>
    OneToOneMessageModel.fromJson(json.decode(str));

String oneToOneMessageModelToJson(OneToOneMessageModel data) =>
    json.encode(data.toJson());

class OneToOneMessageModel {
  final String? status;
  final List<Account>? accounts;
  final dynamic dialAskAmount;

  OneToOneMessageModel({
    this.status,
    this.accounts,
    this.dialAskAmount,
  });

  factory OneToOneMessageModel.fromJson(Map<String, dynamic> json) =>
      OneToOneMessageModel(
        status: json["status"],
        accounts: List<Account>.from(
            json["accounts"].map((x) => Account.fromJson(x))),
        dialAskAmount: json['dialAskAmount'],
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "accounts": List<dynamic>.from(accounts!.map((x) => x.toJson())),
        "dialAskAmount": dialAskAmount
      };
}

class Account {
  final String? id;
  final List<Message>? messages;
  final List<dynamic>? deletedBy;
  final String? isDeleted;
  final String? from;
  final String? to;
  final String? group;
  final String? messageId;
  final String? chatType;
  final DateTime? createdAt;
  final DateTime? lastModifiedDate;
  final int? v;

  Account({
    this.id,
    this.messages,
    this.deletedBy,
    this.isDeleted,
    this.from,
    this.to,
    this.group,
    this.messageId,
    this.chatType,
    this.createdAt,
    this.lastModifiedDate,
    this.v,
  });

  factory Account.fromJson(Map<String, dynamic> json) => Account(
        id: json["_id"],
        messages: List<Message>.from(
            json["messages"].map((x) => Message.fromJson(x))),
        deletedBy: List<dynamic>.from(json["deletedBy"].map((x) => x)),
        isDeleted: json["isDeleted"],
        from: json["from"],
        to: json["to"],
        group: json["group"],
        messageId: json["message_id"],
        chatType: json["chatType"],
        createdAt: DateTime.parse(json["createdAt"]),
        lastModifiedDate: DateTime.parse(json["last_modified_date"]),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "messages": List<dynamic>.from(messages!.map((x) => x.toJson())),
        "deletedBy": List<dynamic>.from(deletedBy!.map((x) => x)),
        "isDeleted": isDeleted,
        "from": from,
        "to": to,
        "group": group,
        "message_id": messageId,
        "chatType": chatType,
        "createdAt": createdAt!.toIso8601String(),
        "last_modified_date": lastModifiedDate!.toIso8601String(),
        "__v": v,
      };
}

class Message {
  final String? id;
  final bool? delivered;
  final bool? seen;
  final DateTime? timestamp;
  final String? from;
  final String? to;
  final String? message;
  final int? v;

  Message({
    this.id,
    this.delivered,
    this.seen,
    this.timestamp,
    this.from,
    this.to,
    this.message,
    this.v,
  });

  factory Message.fromJson(Map<String, dynamic> json) => Message(
        id: json["_id"],
        delivered: json["delivered"],
        seen: json["seen"],
        timestamp: DateTime.parse(json["timestamp"]),
        from: json["from"],
        to: json["to"],
        message: json["message"],
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "delivered": delivered,
        "seen": seen,
        "timestamp": timestamp!.toIso8601String(),
        "from": from,
        "to": to,
        "message": message,
        "__v": v,
      };
}
