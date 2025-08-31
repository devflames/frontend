import 'dart:convert';

BankDetailsModel bankDetailsModelFromJson(String str) => 
    BankDetailsModel.fromJson(json.decode(str));

String bankDetailsModelToJson(BankDetailsModel data) => 
    json.encode(data.toJson());

class BankDetailsModel {
  final String? status;
  final List<BankData>? data;

  const BankDetailsModel({
    this.status,
    this.data,
  });

  factory BankDetailsModel.fromJson(Map<String, dynamic> json) => BankDetailsModel(
        status: json["status"],
        data: (json["data"] as List?)
            ?.map((x) => BankData.fromJson(x))
            .toList(),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "data": data?.map((x) => x.toJson()).toList(),
      };
}

class BankData {
  final String? id;
  final String? email;
  final int? v;
  final String? accountHolderName;
  final String? accountNumber;
  final String? accountType;
  final String? bankName;
  final String? branch;
  final String? city;
  final String? country;
  final String? homeAddress;
  final String? swiftCode;
  final String? zipCode;

  const BankData({
    this.id,
    this.email,
    this.v,
    this.accountHolderName,
    this.accountNumber,
    this.accountType,
    this.bankName,
    this.branch,
    this.city,
    this.country,
    this.homeAddress,
    this.swiftCode,
    this.zipCode,
  });

  factory BankData.fromJson(Map<String, dynamic> json) => BankData(
        id: json["_id"],
        email: json["email"],
        v: json["__v"],
        accountHolderName: json["accountHolderName"],
        accountNumber: json["accountNumber"],
        accountType: json["accountType"],
        bankName: json["bankName"],
        branch: json["branch"],
        city: json["city"],
        country: json["country"],
        homeAddress: json["homeAddress"],
        swiftCode: json["swiftCode"],
        zipCode: json["zipCode"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "email": email,
        "__v": v,
        "accountHolderName": accountHolderName,
        "accountNumber": accountNumber,
        "accountType": accountType,
        "bankName": bankName,
        "branch": branch,
        "city": city,
        "country": country,
        "homeAddress": homeAddress,
        "swiftCode": swiftCode,
        "zipCode": zipCode,
      };
}
