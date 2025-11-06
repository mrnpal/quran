// To parse this JSON data, do
//
//     final prayerTimes = prayerTimesFromJson(jsonString);

import 'dart:convert';

PrayerTimes prayerTimesFromJson(String str) => PrayerTimes.fromJson(json.decode(str));

String prayerTimesToJson(PrayerTimes data) => json.encode(data.toJson());

class PrayerTimes {
    int code;
    String status;
    Data data;

    PrayerTimes({
        required this.code,
        required this.status,
        required this.data,
    });

    factory PrayerTimes.fromJson(Map<String, dynamic> json) => PrayerTimes(
        code: json["code"],
        status: json["status"],
        data: Data.fromJson(json["data"]),
    );

    Map<String, dynamic> toJson() => {
        "code": code,
        "status": status,
        "data": data.toJson(),
    };
}

class Data {
    Timings timings;
    Date date;
    Meta meta;

    Data({
        required this.timings,
        required this.date,
        required this.meta,
    });

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        timings: Timings.fromJson(json["timings"]),
        date: Date.fromJson(json["date"]),
        meta: Meta.fromJson(json["meta"]),
    );

    Map<String, dynamic> toJson() => {
        "timings": timings.toJson(),
        "date": date.toJson(),
        "meta": meta.toJson(),
    };
}

class Date {
    String readable;
    String timestamp;

    Date({
        required this.readable,
        required this.timestamp,
    });

    factory Date.fromJson(Map<String, dynamic> json) => Date(
        readable: json["readable"],
        timestamp: json["timestamp"],
    );

    Map<String, dynamic> toJson() => {
        "readable": readable,
        "timestamp": timestamp,
    };
}

class Meta {
    double latitude;
    double longitude;
    String timezone;

    Meta({
        required this.latitude,
        required this.longitude,
        required this.timezone,
    });

    factory Meta.fromJson(Map<String, dynamic> json) => Meta(
        latitude: json["latitude"]?.toDouble(),
        longitude: json["longitude"]?.toDouble(),
        timezone: json["timezone"],
    );

    Map<String, dynamic> toJson() => {
        "latitude": latitude,
        "longitude": longitude,
        "timezone": timezone,
    };
}

class Timings {
    String fajr;
    String sunrise;
    String dhuhr;
    String asr;
    String maghrib;
    String isha;

    Timings({
        required this.fajr,
        required this.sunrise,
        required this.dhuhr,
        required this.asr,
        required this.maghrib,
        required this.isha,
    });

    factory Timings.fromJson(Map<String, dynamic> json) => Timings(
        fajr: json["Fajr"],
        sunrise: json["Sunrise"],
        dhuhr: json["Dhuhr"],
        asr: json["Asr"],
        maghrib: json["Maghrib"],
        isha: json["Isha"],
    );

    Map<String, dynamic> toJson() => {
        "Fajr": fajr,
        "Sunrise": sunrise,
        "Dhuhr": dhuhr,
        "Asr": asr,
        "Maghrib": maghrib,
        "Isha": isha,
    };
}
