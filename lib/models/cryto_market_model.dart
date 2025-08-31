import 'dart:convert';

CryptoMarketModel cryptoMarketModelFromJson(String str) =>
    CryptoMarketModel.fromJson(json.decode(str));

String cryptoMarketModelToJson(CryptoMarketModel data) =>
    json.encode(data.toJson());

class CryptoMarketModel {
  final String? status;
  final LatestMarketData? latestMarketData;
  final List<Crypto>? cryptos;
  final List<Chart7D>? charts7D;
  final List<MarketData>? marketData;
  final String? error;

  const CryptoMarketModel({
    this.status,
    this.latestMarketData,
    this.cryptos,
    this.charts7D,
    this.marketData,
    this.error,
  });

  factory CryptoMarketModel.fromJson(Map<String, dynamic> json) => CryptoMarketModel(
        status: json["status"],
        latestMarketData: json["latestmarketData"] != null
            ? LatestMarketData.fromJson(json["latestmarketData"])
            : null,
        cryptos: (json["cryptos"] as List?)?.map((x) => Crypto.fromJson(x)).toList() ?? [],
        charts7D: (json["charts7d"] as List?)?.map((x) => Chart7D.fromJson(x)).toList() ?? [],
        marketData: (json["marketData"] as List?)?.map((x) => MarketData.fromJson(x)).toList() ?? [],
        error: json["error"],
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "latestmarketData": latestMarketData?.toJson(),
        "cryptos": cryptos?.map((x) => x.toJson()).toList(),
        "charts7d": charts7D?.map((x) => x.toJson()).toList(),
        "marketData": marketData?.map((x) => x.toJson()).toList(),
        "error": error,
      };
}

class Chart7D {
  final String? id;
  final String? date;
  final String? btc;
  final String? eth;
  final String? usdt;
  final int? v;

  const Chart7D({
    this.id,
    this.date,
    this.btc,
    this.eth,
    this.usdt,
    this.v,
  });

  factory Chart7D.fromJson(Map<String, dynamic> json) => Chart7D(
        id: json["_id"],
        date: json["date"],
        btc: json["BTC"],
        eth: json["ETH"],
        usdt: json["USDT"],
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "date": date,
        "BTC": btc,
        "ETH": eth,
        "USDT": usdt,
        "__v": v,
      };
}

class Crypto {
  final String? name;
  final String? url;

  const Crypto({
    this.name,
    this.url,
  });

  factory Crypto.fromJson(Map<String, dynamic> json) => Crypto(
        name: json["name"],
        url: json["url"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "url": url,
      };
}

class LatestMarketData {
  final Coin? btc;
  final Coin? eth;
  final Coin? usdt;
  final Coin? mybiz;
  final String? id;
  final int? v;

  const LatestMarketData({
    this.btc,
    this.eth,
    this.usdt,
    this.mybiz,
    this.id,
    this.v,
  });

  factory LatestMarketData.fromJson(Map<String, dynamic> json) => LatestMarketData(
        btc: json["BTC"] != null ? Coin.fromJson(json["BTC"]) : null,
        eth: json["ETH"] != null ? Coin.fromJson(json["ETH"]) : null,
        usdt: json["USDT"] != null ? Coin.fromJson(json["USDT"]) : null,
        mybiz: json["MYBIZ"] != null ? Coin.fromJson(json["MYBIZ"]) : null,
        id: json["_id"],
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "BTC": btc?.toJson(),
        "ETH": eth?.toJson(),
        "USDT": usdt?.toJson(),
        "MYBIZ": mybiz?.toJson(),
        "_id": id,
        "__v": v,
      };
}

class Coin {
  final String? change24;
  final String? price;
  final String? fromUsd;

  const Coin({
    this.change24,
    this.price,
    this.fromUsd,
  });

  factory Coin.fromJson(Map<String, dynamic> json) => Coin(
        change24: json["change_24"],
        price: json["price"],
        fromUsd: json["FromUSD"],
      );

  Map<String, dynamic> toJson() => {
        "change_24": change24,
        "price": price,
        "FromUSD": fromUsd,
      };
}

class MarketData {
  final int? id;
  final String? name;
  final String? symbol;
  final Quote? quote;

  const MarketData({
    this.id,
    this.name,
    this.symbol,
    this.quote,
  });

  factory MarketData.fromJson(Map<String, dynamic> json) => MarketData(
        id: json["id"],
        name: json["name"],
        symbol: json["symbol"],
        quote: json["quote"] != null ? Quote.fromJson(json["quote"]) : null,
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "symbol": symbol,
        "quote": quote?.toJson(),
      };
}

class Quote {
  final Usd? usd;

  const Quote({
    this.usd,
  });

  factory Quote.fromJson(Map<String, dynamic> json) => Quote(
        usd: json["USD"] != null ? Usd.fromJson(json["USD"]) : null,
      );

  Map<String, dynamic> toJson() => {
        "USD": usd?.toJson(),
      };
}

class Usd {
  final dynamic price;
  final dynamic percentChange24H;

  const Usd({
    this.price,
    this.percentChange24H,
  });

  factory Usd.fromJson(Map<String, dynamic> json) => Usd(
        price: json["price"],
        percentChange24H: json["percent_change_24h"],
      );

  Map<String, dynamic> toJson() => {
        "price": price,
        "percent_change_24h": percentChange24H,
      };
}
