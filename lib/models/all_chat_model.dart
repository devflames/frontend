import 'dart:convert';

AllChatModel allChatModelFromJson(String str) => 
    AllChatModel.fromJson(json.decode(str));

String allChatModelToJson(AllChatModel data) => json.encode(data.toJson());

class AllChatModel {
  final String? status;
  final List<GroupInfo>? groupInfo;
  final List<UserInfo>? userInfo;

  const AllChatModel({
    this.status,
    this.groupInfo,
    this.userInfo,
  });

  factory AllChatModel.fromJson(Map<String, dynamic> json) => AllChatModel(
        status: json["status"],
        groupInfo: (json["groupInfo"] as List?)
            ?.map((x) => GroupInfo.fromJson(x))
            .toList(),
        userInfo: (json["userInfo"] as List?)
            ?.map((x) => UserInfo.fromJson(x))
            .toList(),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "groupInfo": groupInfo?.map((x) => x.toJson()).toList(),
        "userInfo": userInfo?.map((x) => x.toJson()).toList(),
      };
}

class GroupInfo {
  final String? groupImage;
  final List<GroupMember>? groupMembers;
  final bool? isRemoved;
  final String? id;
  final String? groupName;
  final String? channel;
  final String? chatType;
  final String? creatorName;
  final DateTime? createdAt;
  final int? v;

  const GroupInfo({
    this.groupImage,
    this.groupMembers,
    this.isRemoved,
    this.id,
    this.groupName,
    this.channel,
    this.chatType,
    this.creatorName,
    this.createdAt,
    this.v,
  });

  factory GroupInfo.fromJson(Map<String, dynamic> json) => GroupInfo(
        groupImage: json["group_image"],
        groupMembers: (json["group_members"] as List?)
            ?.map((x) => GroupMember.fromJson(x))
            .toList(),
        isRemoved: json["isRemoved"],
        id: json["_id"],
        groupName: json["group_name"],
        channel: json["channel"],
        chatType: json["chatType"],
        creatorName: json["creator_name"],
        createdAt: json["createdAt"] != null ? DateTime.parse(json["createdAt"]) : null,
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "group_image": groupImage,
        "group_members": groupMembers?.map((x) => x.toJson()).toList(),
        "isRemoved": isRemoved,
        "_id": id,
        "group_name": groupName,
        "channel": channel,
        "chatType": chatType,
        "creator_name": creatorName,
        "createdAt": createdAt?.toIso8601String(),
        "__v": v,
      };
}

class GroupMember {
  final DateTime? lastSeen;
  final String? profileImage;
  final String? id;
  final String? email;
  final String? firstName;
  final String? lastName;
  final String? phone;
  final String? dateOfBirth;
  final String? pspayId;
  final String? kycStatus;
  final String? referralCode;

  const GroupMember({
    this.lastSeen,
    this.profileImage,
    this.id,
    this.email,
    this.firstName,
    this.lastName,
    this.phone,
    this.dateOfBirth,
    this.pspayId,
    this.kycStatus,
    this.referralCode,
  });

  factory GroupMember.fromJson(Map<String, dynamic> json) => GroupMember(
        lastSeen: json["lastSeen"] != null ? DateTime.parse(json["lastSeen"]) : null,
        profileImage: json["profileImage"],
        id: json["_id"],
        email: json["email"],
        firstName: json["firstName"],
        lastName: json["lastName"],
        phone: json["phone"],
        dateOfBirth: json["dateOfBirth"],
        pspayId: json["pspay_id"],
        kycStatus: json["kycStatus"],
        referralCode: json["referralCode"],
      );

  Map<String, dynamic> toJson() => {
        "lastSeen": lastSeen?.toIso8601String(),
        "profileImage": profileImage,
        "_id": id,
        "email": email,
        "firstName": firstName,
        "lastName": lastName,
        "phone": phone,
        "dateOfBirth": dateOfBirth,
        "pspay_id": pspayId,
        "kycStatus": kycStatus,
        "referralCode": referralCode,
      };
}

class UserInfo {
  final String? id;
  final bool? removeStatus;
  final String? from;
  final String? to;
  final String? group;
  final String? messageId;
  final String? chatType;
  final int? v;

  const UserInfo({
    this.id,
    this.removeStatus,
    this.from,
    this.to,
    this.group,
    this.messageId,
    this.chatType,
    this.v,
  });

  factory UserInfo.fromJson(Map<String, dynamic> json) => UserInfo(
        id: json["_id"],
        removeStatus: json["removeStatus"],
        from: json["from"],
        to: json["to"],
        group: json["group"],
        messageId: json["message_id"],
        chatType: json["chatType"],
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "removeStatus": removeStatus,
        "from": from,
        "to": to,
        "group": group,
        "message_id": messageId,
        "chatType": chatType,
        "__v": v,
      };
}
