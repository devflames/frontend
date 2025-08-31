import 'dart:convert';

LoginUserModel loginUserModelFromJson(String str) =>
    LoginUserModel.fromJson(json.decode(str));

String loginUserModelToJson(LoginUserModel data) => json.encode(data.toJson());

class LoginUserModel {
  final String? status;
  final String? message;
  final User? user;

  const LoginUserModel({this.status, this.message, this.user});

  factory LoginUserModel.fromJson(Map<String, dynamic> json) => LoginUserModel(
        status: json["status"],
        message: json["message"],
        user: json["user"] != null ? User.fromJson(json["user"]) : null,
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "user": user?.toJson(),
      };
}

class User {
  final String? id;
  final String? email;
  final String? firstName;
  final String? lastName;
  final String? phone;
  final String? profileImage;
  final int? ref;
  final String? pin;
  final String? kycStatus;
  final int? kycLevel;
  final bool? hasTransactionPin;
  final String? pspayId;
  final bool? auth2;
  final String? accountStatus;
  final bool? profileStatus;
  final String? fiatBalance;
  final bool? bankStatus;
  final bool? whitelist;
  final bool? passport;
  final bool? license;
  final bool? miscellaneous;
  final bool? healthPassport;
  final bool? creditCard;
  final bool? insurance;
  final bool? idCard;
  final bool? phoneAuth;
  final int? contactCount;
  final String? referralCode;
  final String? referredBy;
  final bool? refTokenSend;
  final double? dialAskAmount;
  final List<String>? contacts;
  final DateTime? dateOfBirth;
  final DateTime? lastSeen;
  final int? version;
  final String? businessAccountStatus;
  final DialCodes? dialCodes;

  const User({
    this.id,
    this.email,
    this.firstName,
    this.lastName,
    this.phone,
    this.profileImage,
    this.ref,
    this.pin,
    this.kycStatus,
    this.kycLevel,
    this.hasTransactionPin,
    this.pspayId,
    this.auth2,
    this.accountStatus,
    this.profileStatus,
    this.fiatBalance,
    this.bankStatus,
    this.whitelist,
    this.passport,
    this.license,
    this.miscellaneous,
    this.healthPassport,
    this.creditCard,
    this.insurance,
    this.idCard,
    this.phoneAuth,
    this.contactCount,
    this.referralCode,
    this.referredBy,
    this.refTokenSend,
    this.dialAskAmount,
    this.contacts,
    this.dateOfBirth,
    this.lastSeen,
    this.version,
    this.businessAccountStatus,
    this.dialCodes,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
        id: json["_id"],
        email: json["email"],
        firstName: json["firstName"],
        lastName: json["lastName"],
        phone: json["phone"],
        profileImage: json["profileImage"],
        ref: json["ref"],
        pin: json["pin"],
        kycStatus: json["kycStatus"],
        kycLevel: json["kycLevel"],
        hasTransactionPin: json["hasTransactionPin"],
        pspayId: json["pspay_id"],
        auth2: json["auth2"],
        accountStatus: json["accountStatus"],
        profileStatus: json["profileStatus"],
        fiatBalance: json["fiatBalance"],
        bankStatus: json["bankStatus"],
        whitelist: json["whitelist"],
        passport: json["passport"],
        license: json["license"],
        miscellaneous: json["miscellaneous"],
        healthPassport: json["healthPassport"],
        creditCard: json["creditcard"],
        insurance: json["insurance"],
        idCard: json["idcard"],
        phoneAuth: json["phoneAuth"],
        contactCount: json["contactCount"],
        referralCode: json["referralCode"],
        referredBy: json["referredBy"],
        refTokenSend: json["refTokenSend"],
        dialAskAmount: json["dialAskAmount"] != null
            ? double.tryParse(json["dialAskAmount"].toString())
            : null,
        contacts: (json["contacts"] as List?)?.map((x) => x.toString()).toList() ?? [],
        dateOfBirth: json["dateOfBirth"] != null ? DateTime.tryParse(json["dateOfBirth"]) : null,
        lastSeen: json["lastSeen"] != null ? DateTime.tryParse(json["lastSeen"]) : null,
        version: json["__v"],
        businessAccountStatus: json["businessAccountStatus"],
        dialCodes: json["dialCodes"] != null ? DialCodes.fromJson(json["dialCodes"]) : null,
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "email": email,
        "firstName": firstName,
        "lastName": lastName,
        "phone": phone,
        "profileImage": profileImage,
        "ref": ref,
        "pin": pin,
        "kycStatus": kycStatus,
        "kycLevel": kycLevel,
        "hasTransactionPin": hasTransactionPin,
        "pspay_id": pspayId,
        "auth2": auth2,
        "accountStatus": accountStatus,
        "profileStatus": profileStatus,
        "fiatBalance": fiatBalance,
        "bankStatus": bankStatus,
        "whitelist": whitelist,
        "passport": passport,
        "license": license,
        "miscellaneous": miscellaneous,
        "healthPassport": healthPassport,
        "creditcard": creditCard,
        "insurance": insurance,
        "idcard": idCard,
        "phoneAuth": phoneAuth,
        "contactCount": contactCount,
        "referralCode": referralCode,
        "referredBy": referredBy,
        "refTokenSend": refTokenSend,
        "dialAskAmount": dialAskAmount,
        "contacts": contacts,
        "dateOfBirth": dateOfBirth?.toIso8601String(),
        "lastSeen": lastSeen?.toIso8601String(),
        "__v": version,
        "businessAccountStatus": businessAccountStatus,
        "dialCodes": dialCodes?.toJson(),
      };
}

class DialCodes {
  final Map<String, String?> codes;

  const DialCodes({required this.codes});

  factory DialCodes.fromJson(Map<String, dynamic> json) => DialCodes(
        codes: Map.from(json).map((key, value) => MapEntry(key, value?.toString())),
      );

  Map<String, dynamic> toJson() => codes;
}
