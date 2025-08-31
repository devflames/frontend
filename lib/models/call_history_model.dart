import 'dart:convert';

CallHistoryModel callHistoryModelFromJson(String str) => 
    CallHistoryModel.fromJson(json.decode(str));

String callHistoryModelToJson(CallHistoryModel data) => 
    json.encode(data.toJson());

class CallHistoryModel {
  final String? id;
  final String? makerName;
  final String? receiverName;
  final dynamic callAcceptTime;
  final String? callEndTime;
  final List<String>? removedBy;
  final List<String>? groupMembersInCall;
  final bool? callingRejectForFirstTime;
  final String? from;
  final String? to;
  final String? type;
  final String? makerVirtualId;
  final String? makerEmail;
  final String? makerImage;
  final String? chatType;
  final String? receiverVirtualId;
  final String? receiverEmail;
  final String? receiverImage;
  final String? channel;
  final String? datetime;
  final String? callMode;
  final String? duration;
  final String? callStatus;
  final String? callMakeTime;
  final String? groupName;
  final String? groupImage;
  final int? v;

  const CallHistoryModel({
    this.id,
    this.makerName,
    this.receiverName,
    this.callAcceptTime,
    this.callEndTime,
    this.removedBy,
    this.groupMembersInCall,
    this.callingRejectForFirstTime,
    this.from,
    this.to,
    this.type,
    this.makerVirtualId,
    this.makerEmail,
    this.makerImage,
    this.chatType,
    this.receiverVirtualId,
    this.receiverEmail,
    this.receiverImage,
    this.channel,
    this.datetime,
    this.callMode,
    this.duration,
    this.callStatus,
    this.callMakeTime,
    this.groupName,
    this.groupImage,
    this.v,
  });

  factory CallHistoryModel.fromJson(Map<String, dynamic> json) => CallHistoryModel(
        id: json["_id"],
        makerName: json["maker_name"],
        receiverName: json["receiver_name"],
        callAcceptTime: json["call_accept_time"],
        callEndTime: json["call_end_time"],
        removedBy: (json["removedBy"] as List<dynamic>?)?.map((e) => e.toString()).toList(),
        groupMembersInCall: (json["group_members_in_call"] as List<dynamic>?)?.map((e) => e.toString()).toList(),
        callingRejectForFirstTime: json["calling_reject_for_first_time"],
        from: json["from"],
        to: json["to"],
        type: json["type"],
        makerVirtualId: json["maker_virtual_id"],
        makerEmail: json["maker_email"],
        makerImage: json["maker_image"],
        chatType: json["chatType"],
        receiverVirtualId: json["receiver_virtual_id"],
        receiverEmail: json["receiver_email"],
        receiverImage: json["receiver_image"],
        channel: json["channel"],
        datetime: json["datetime"],
        callMode: json["call_mode"],
        duration: json["duration"],
        callStatus: json["call_status"],
        callMakeTime: json["call_make_time"],
        groupName: json["group_name"],
        groupImage: json["group_image"],
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "maker_name": makerName,
        "receiver_name": receiverName,
        "call_accept_time": callAcceptTime,
        "call_end_time": callEndTime,
        "removedBy": removedBy,
        "group_members_in_call": groupMembersInCall,
        "calling_reject_for_first_time": callingRejectForFirstTime,
        "from": from,
        "to": to,
        "type": type,
        "maker_virtual_id": makerVirtualId,
        "maker_email": makerEmail,
        "maker_image": makerImage,
        "chatType": chatType,
        "receiver_virtual_id": receiverVirtualId,
        "receiver_email": receiverEmail,
        "receiver_image": receiverImage,
        "channel": channel,
        "datetime": datetime,
        "call_mode": callMode,
        "duration": duration,
        "call_status": callStatus,
        "call_make_time": callMakeTime,
        "group_name": groupName,
        "group_image": groupImage,
        "__v": v,
      };
}
