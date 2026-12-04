import 'condition_model.dart';

class Weather {
  String? cityId;
  String? observedAt;
  double? temperatureC;
  double? feelsLikeC;
  int? humidity;
  double? windKph;
  double? pressureHpa;
  int? uvIndex;
  Condition? condition;

  Weather({
    this.cityId,
    this.observedAt,
    this.temperatureC,
    this.feelsLikeC,
    this.humidity,
    this.windKph,
    this.pressureHpa,
    this.uvIndex,
    this.condition,
  });

  factory Weather.fromJson(Map<String, dynamic> json) => Weather(
    cityId: json["cityId"],
    observedAt: json["observedAt"],
    temperatureC: (json["temperatureC"] as num?)?.toDouble(),
    feelsLikeC: (json["feelsLikeC"] as num?)?.toDouble(),
    humidity: json["humidity"],
    windKph: (json["windKph"] as num?)?.toDouble(),
    pressureHpa: (json["pressureHpa"] as num?)?.toDouble(),
    uvIndex: json["uvIndex"],
    condition: json["condition"] == null ? null : Condition.fromJson(json["condition"]),
  );

  Map<String, dynamic> toJson() => {
    "cityId": cityId,
    "observedAt": observedAt,
    "temperatureC": temperatureC,
    "feelsLikeC": feelsLikeC,
    "humidity": humidity,
    "windKph": windKph,
    "pressureHpa": pressureHpa,
    "uvIndex": uvIndex,
    "condition": condition?.toJson(),
  };
}
