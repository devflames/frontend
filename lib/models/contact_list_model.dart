import 'dart:convert';

ContactListModel contactListModelFromJson(String str) =>
    ContactListModel.fromJson(json.decode(str));

String contactListModelToJson(ContactListModel data) =>
    json.encode(data.toJson());

class ContactListModel {
  final String? status;
  final List<Datum>? data;
  final int? total;
  final int? page;
  final int? pagingCounter;
  final bool? hasPrevPage;
  final bool? hasNextPage;
  final dynamic prevPage;
  final dynamic nextPage;

  ContactListModel({
    this.status,
    this.data,
    this.total,
    this.page,
    this.pagingCounter,
    this.hasPrevPage,
    this.hasNextPage,
    this.prevPage,
    this.nextPage,
  });

  factory ContactListModel.fromJson(Map<String, dynamic> json) =>
      ContactListModel(
        status: json["status"],
        data: List<Datum>.from(json["contacts"].map((x) => Datum.fromJson(x))),
        total: json["totalPages"],
        page: json["currentPage"],
        pagingCounter: json["pagingCounter"],
        hasPrevPage: json["hasPrevPage"],
        hasNextPage: json["hasNextPage"],
        prevPage: json["prevPage"],
        nextPage: json["nextPage"],
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "data": List<dynamic>.from(data!.map((x) => x.toJson())),
        "total": total,
        "page": page,
        "pagingCounter": pagingCounter,
        "hasPrevPage": hasPrevPage,
        "hasNextPage": hasNextPage,
        "prevPage": prevPage,
        "nextPage": nextPage,
      };
}

class Datum {
  final bool? isFav;
  final String? id;
  final String? userId;
  final String? email;
  final String? contact;
  final bool? isRemoved;
  final String? chatType;
  final String? firstName;
  final String? lastName;
  final DateTime? lastSeen;
  final String? profileImage;
  final DateTime? updatedAt;
  final String? lastMessage;

  Datum({
    this.isFav,
    this.id,
    this.userId,
    this.email,
    this.contact,
    this.isRemoved,
    this.chatType,
    this.firstName,
    this.lastName,
    this.lastSeen,
    this.profileImage,
    this.updatedAt,
    this.lastMessage,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        isFav: json["isFav"],
        id: json["_id"],
        userId: json["userId"],
        email: json["email"],
        contact: json["contact"],
        isRemoved: json["isRemoved"],
        chatType: json["chatType"],
        firstName: json["firstName"],
        lastName: json["lastName"],
        lastSeen: DateTime.parse(json["lastSeen"]),
        profileImage: json["profileImage"],
        updatedAt: DateTime.parse(json["updatedAt"]),
        lastMessage: json["lastMessage"],
      );

  Map<String, dynamic> toJson() => {
        "isFav": isFav,
        "_id": id,
        "userId": userId,
        "email": email,
        "contact": contact,
        "isRemoved": isRemoved,
        "chatType": chatType,
        "firstName": firstName,
        "lastName": lastName,
        "lastSeen": lastSeen!.toIso8601String(),
        "profileImage": profileImage,
        "updatedAt": updatedAt!.toIso8601String(),
        "lastMessage": lastMessage,
      };
}