import 'dart:convert';

CountryModel countryModelFromJson(String str) =>
    CountryModel.fromJson(json.decode(str));

String countryModelToJson(CountryModel data) =>
    json.encode(data.toJson());

class CountryModel {
  final String? status;
  final List<Country>? result;

  const CountryModel({
    this.status,
    this.result,
  });

  factory CountryModel.fromJson(Map<String, dynamic> json) => CountryModel(
        status: json["status"],
        result: json["result"] != null
            ? List<Country>.from(json["result"].map((x) => Country.fromJson(x)))
            : [],
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "result": result?.map((x) => x.toJson()).toList(),
      };
}

class Country {
  final String? name;
  final String? code;
  final String? dialCode;
  final String? value;

  const Country({
    this.name,
    this.code,
    this.dialCode,
    this.value,
  });

  factory Country.fromJson(Map<String, dynamic> json) => Country(
        name: json["name"],
        code: json["code"],
        dialCode: json["dial_code"],
        value: json["value"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "code": code,
        "dial_code": dialCode,
        "value": value,
      };
}
