import 'package:json_annotation/json_annotation.dart';

part 'weather.g.dart';

@JsonSerializable()
class WeatherResponse {
  final MainData main;
  final List<WeatherDesc> weather;
  final Wind wind;
  final String name;

  WeatherResponse({required this.main, required this.weather, required this.wind, required this.name});

  factory WeatherResponse.fromJson(Map<String, dynamic> json) => _$WeatherResponseFromJson(json);
  Map<String, dynamic> toJson() => _$WeatherResponseToJson(this);
}

@JsonSerializable()
class MainData {
  final double temp;
  @JsonKey(name: 'feels_like')
  final double feelsLike;
  final int humidity;

  MainData({required this.temp, required this.feelsLike, required this.humidity});

  factory MainData.fromJson(Map<String, dynamic> json) => _$MainDataFromJson(json);
  Map<String, dynamic> toJson() => _$MainDataToJson(this);
}

@JsonSerializable()
class WeatherDesc {
  final String main;
  final String description;

  WeatherDesc({required this.main, required this.description});

  factory WeatherDesc.fromJson(Map<String, dynamic> json) => _$WeatherDescFromJson(json);
  Map<String, dynamic> toJson() => _$WeatherDescToJson(this);
}

@JsonSerializable()
class Wind {
  final double speed;

  Wind({required this.speed});

  factory Wind.fromJson(Map<String, dynamic> json) => _$WindFromJson(json);
  Map<String, dynamic> toJson() => _$WindToJson(this);
}
