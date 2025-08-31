// To parse this JSON data, do
//
//     final userModel = userModelFromJson(jsonString);

import 'dart:convert';

UserModel userModelFromJson(String str) => UserModel.fromJson(json.decode(str));

String userModelToJson(UserModel data) => json.encode(data.toJson());

class UserModel {
  final String? status;
  final String? message;
  final UserInfo? userInfo;
  final String? error;

  UserModel({
    this.status,
    this.message,
    this.userInfo,
    this.error,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        status: json["status"],
        message: json["message"],
        userInfo: UserInfo.fromJson(json["userInfo"]),
        error: json["error"],
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "userInfo": userInfo!.toJson(),
        "error": error,
      };
}

class UserInfo {
  final String? id;
  final String? email;
  final String? firstName;
  final String? lastName;
  final String? phone;
  final String? profileImage;
  final Wallets? wallets;
  final int? ref;
  final String? kycStatus;
  final int? kycLevel;
  final bool? hasTransactionPin;
  final String? dateOfBirth;
  final DateTime? lastSeen;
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
  final bool? creditcard;
  final bool? insurance;
  final bool? idcard;
  final bool? phoneAuth;
  final int? contactCount;
  final String? referralCode;
  final String? referredBy;
  final bool? refTokenSend;
  final String? stripeCustomerId;
  final bool? stripeAccountVerified;
  final List<dynamic>? stripePaymentSourceId;
  final List<dynamic>? paymentTransfersOutwards;
  final int? v;
  final String? pspayId;
  final String? pspayQrcode;
  final String? qrcode;
  final String? fcmToken;
  final String? countrycode;
  final String? industry;
  final String? location;
  final String? mood;
  final String? position;
  final String? status;
  final String? city;
  final String? country;
  final DateTime? dob;
  final int? postalCode;
  final String? state;
  final String? streetAddress;
  final String? unit;
  final String? secret;
  final int? stripeAskAmount;
  final dynamic drivingLicenceFrontImage;
  final dynamic drivingLicenceRearImage;
  final dynamic passportFrontImage;
  final dynamic creditcardFrontImage;
  final dynamic creditcardRearImage;
  final dynamic insurancecardFrontImage;
  final dynamic insurancecardRearImage;
  final dynamic miscellaneousFrontImage;
  final dynamic miscellaneousRearImage;
  final dynamic firstDoseImage;
  final dynamic secondDoseImage;
  final dynamic idCardFrontImage;
  final dynamic idCardRearImage;
  final BusinessProfile? businessProfile;

  UserInfo({
    this.id,
    this.email,
    this.firstName,
    this.lastName,
    this.phone,
    this.profileImage,
    this.wallets,
    this.ref,
    this.kycStatus,
    this.kycLevel,
    this.hasTransactionPin,
    this.dateOfBirth,
    this.lastSeen,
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
    this.creditcard,
    this.insurance,
    this.idcard,
    this.phoneAuth,
    this.contactCount,
    this.referralCode,
    this.referredBy,
    this.refTokenSend,
    this.stripeCustomerId,
    this.stripeAccountVerified,
    this.stripePaymentSourceId,
    this.paymentTransfersOutwards,
    this.v,
    this.pspayId,
    this.pspayQrcode,
    this.qrcode,
    this.fcmToken,
    this.countrycode,
    this.industry,
    this.location,
    this.mood,
    this.position,
    this.status,
    this.city,
    this.country,
    this.dob,
    this.postalCode,
    this.state,
    this.streetAddress,
    this.unit,
    this.secret,
    this.stripeAskAmount,
    this.drivingLicenceFrontImage,
    this.drivingLicenceRearImage,
    this.passportFrontImage,
    this.creditcardFrontImage,
    this.creditcardRearImage,
    this.insurancecardFrontImage,
    this.insurancecardRearImage,
    this.miscellaneousFrontImage,
    this.miscellaneousRearImage,
    this.firstDoseImage,
    this.secondDoseImage,
    this.idCardFrontImage,
    this.idCardRearImage,
    this.businessProfile,
  });

  factory UserInfo.fromJson(Map<String, dynamic> json) => UserInfo(
        id: json["_id"],
        email: json["email"],
        firstName: json["firstName"],
        lastName: json["lastName"],
        phone: json["phone"],
        profileImage: json["profileImage"],
        // wallets: Wallets.fromJson(json["wallets"]),
        ref: json["ref"],
        kycStatus: json["kycStatus"],
        kycLevel: json["kycLevel"],
        hasTransactionPin: json["hasTransactionPin"],
        dateOfBirth: json["dateOfBirth"],
        lastSeen: DateTime.parse(json["lastSeen"]),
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
        creditcard: json["creditcard"],
        insurance: json["insurance"],
        idcard: json["idcard"] ?? false,
        phoneAuth: json["phoneAuth"] ?? false,
        contactCount: json["contactCount"] ?? 0,
        referralCode: json["referralCode"] ?? "",
        referredBy: json["referredBy"] ?? "",
        refTokenSend: json["refTokenSend"] ?? false,
        stripeCustomerId: json["stripeCustomerId"] ?? "",
        stripeAccountVerified: json["stripeAccountVerified"] ?? false,
        stripePaymentSourceId: json["stripePaymentSourceId"] == null
            ? []
            : List<dynamic>.from(json["stripePaymentSourceId"].map((x) => x)),
        paymentTransfersOutwards: json["paymentTransfersOutwards"] == null
            ? []
            : List<dynamic>.from(
                json["paymentTransfersOutwards"].map((x) => x)),
        v: json["__v"],
        pspayId: json["pspay_id"],
        pspayQrcode: json["pspay_qrcode"],
        qrcode: json["qrcode"],
        fcmToken: json["FCMToken"],
        countrycode: json["countrycode"],
        industry: json["industry"],
        location: json["location"],
        mood: json["mood"],
        position: json["position"],
        status: json["status"],
        city: json["city"],
        country: json["country"],
        dob: DateTime.tryParse(json["dob"] ?? "1990") ?? DateTime(1990),
        postalCode: json["postalCode"],
        state: json["state"],
        streetAddress: json["streetAddress"],
        unit: json["unit"],
        secret: json["secret"],
        stripeAskAmount: json["stripeAskAmount"],
        drivingLicenceFrontImage: json["driving_licence_front_image"],
        drivingLicenceRearImage: json["driving_licence_rear_image"],
        passportFrontImage: json["passport_front_image"],
        creditcardFrontImage: json["creditcard_front_image"],
        creditcardRearImage: json["creditcard_rear_image"],
        insurancecardFrontImage: json["insurancecard_front_image"],
        insurancecardRearImage: json["insurancecard_rear_image"],
        miscellaneousFrontImage: json["miscellaneous_front_image"],
        miscellaneousRearImage: json["miscellaneous_rear_image"],
        firstDoseImage: json["first_dose_image"],
        secondDoseImage: json["second_dose_image"],
        idCardFrontImage: json["id_card_front_image"],
        idCardRearImage: json["id_card_rear_image"],
        businessProfile: json["business_profile"] == null
            ? BusinessProfile()
            : BusinessProfile.fromJson(json["business_profile"]),
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "email": email,
        "firstName": firstName,
        "lastName": lastName,
        "phone": phone,
        "profileImage": profileImage,
        // "wallets": wallets!.toJson(),
        "ref": ref,
        "kycStatus": kycStatus,
        "kycLevel": kycLevel,
        "hasTransactionPin": hasTransactionPin,
        "dateOfBirth": dateOfBirth,
        "lastSeen": lastSeen!.toIso8601String(),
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
        "creditcard": creditcard,
        "insurance": insurance,
        "idcard": idcard,
        "phoneAuth": phoneAuth,
        "contactCount": contactCount,
        "referralCode": referralCode,
        "referredBy": referredBy,
        "refTokenSend": refTokenSend,
        "stripeCustomerId": stripeCustomerId,
        "stripeAccountVerified": stripeAccountVerified,
        "stripePaymentSourceId":
            List<dynamic>.from(stripePaymentSourceId!.map((x) => x)),
        "paymentTransfersOutwards":
            List<dynamic>.from(paymentTransfersOutwards!.map((x) => x)),
        "__v": v,
        "pspay_id": pspayId,
        "pspay_qrcode": pspayQrcode,
        "qrcode": qrcode,
        "FCMToken": fcmToken,
        "countrycode": countrycode,
        "industry": industry,
        "location": location,
        "mood": mood,
        "position": position,
        "status": status,
        "city": city,
        "country": country,
        "dob":
            "${dob!.year.toString().padLeft(4, '0')}-${dob!.month.toString().padLeft(2, '0')}-${dob!.day.toString().padLeft(2, '0')}",
        "postalCode": postalCode,
        "state": state,
        "streetAddress": streetAddress,
        "unit": unit,
        "secret": secret,
        "stripeAskAmount": stripeAskAmount,
        "driving_licence_front_image": drivingLicenceFrontImage,
        "driving_licence_rear_image": drivingLicenceRearImage,
        "passport_front_image": passportFrontImage,
        "creditcard_front_image": creditcardFrontImage,
        "creditcard_rear_image": creditcardRearImage,
        "insurancecard_front_image": insurancecardFrontImage,
        "insurancecard_rear_image": insurancecardRearImage,
        "miscellaneous_front_image": miscellaneousFrontImage,
        "miscellaneous_rear_image": miscellaneousRearImage,
        "first_dose_image": firstDoseImage,
        "second_dose_image": secondDoseImage,
        "id_card_front_image": idCardFrontImage,
        "id_card_rear_image": idCardRearImage,
        "business_profile": businessProfile!.toJson(),
      };
}

class BusinessProfile {
  final String? id;
  final String? userEmail;
  final String? email;
  final String? countrycode;
  final String? phone;
  final String? website;
  final String? unit;
  final String? streetAddress;
  final String? city;
  final String? country;
  final String? postalCode;
  final String? logo;
  final String? state;
  final String? businessName;
  final int? v;

  BusinessProfile({
    this.id,
    this.userEmail,
    this.email,
    this.countrycode,
    this.phone,
    this.website,
    this.unit,
    this.streetAddress,
    this.city,
    this.country,
    this.postalCode,
    this.logo,
    this.state,
    this.businessName,
    this.v,
  });

  factory BusinessProfile.fromJson(Map<String, dynamic> json) =>
      BusinessProfile(
        id: json["_id"],
        userEmail: json["user_email"],
        email: json["email"],
        countrycode: json["countrycode"],
        phone: json["phone"],
        website: json["website"],
        unit: json["unit"],
        streetAddress: json["streetAddress"],
        city: json["city"],
        country: json["country"],
        postalCode: json["postalCode"],
        logo: json["logo"],
        state: json["state"],
        businessName: json["businessName"],
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "user_email": userEmail,
        "email": email,
        "countrycode": countrycode,
        "phone": phone,
        "website": website,
        "unit": unit,
        "streetAddress": streetAddress,
        "city": city,
        "country": country,
        "postalCode": postalCode,
        "logo": logo,
        "state": state,
        "businessName": businessName,
        "__v": v,
      };
}

class Wallets {
  final String? btc;
  final String? eth;
  final String? usdt;
  final String? mybiz;

  Wallets({
    this.btc,
    this.eth,
    this.usdt,
    this.mybiz,
  });

  factory Wallets.fromJson(Map<String, dynamic> json) => Wallets(
        btc: json["btc"],
        eth: json["eth"],
        usdt: json["usdt"],
        mybiz: json["mybiz"],
      );

  Map<String, dynamic> toJson() => {
        "btc": btc,
        "eth": eth,
        "usdt": usdt,
        "mybiz": mybiz,
      };
}
