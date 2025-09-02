import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../models/weather.dart';

part 'rest_client.g.dart';

@RestApi(baseUrl: "https://api.openweathermap.org/data/2.5")
abstract class RestClient {
  factory RestClient(Dio dio, {String baseUrl}) = _RestClient;

  // Exemple: /weather?lat=...&lon=...&appid=...&units=metric&lang=fr
  @GET("/weather")
  Future<WeatherResponse> getWeather(
    @Query("lat") double lat,
    @Query("lon") double lon,
    @Query("appid") String apiKey, {
    @Query("units") String units = "metric",
    @Query("lang") String lang = "fr",
  });
}

Dio createDio() {
  final dio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 8),
      receiveTimeout: const Duration(seconds: 8),
    ),
  );
  return dio;
}
