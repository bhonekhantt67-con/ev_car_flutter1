import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/ev_car.dart';

class ApiService {
  static const String baseUrl = 'http://10.0.2.2:3333/api/ev-cars';

  static Future<List<EvCar>> fetchCars() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => EvCar.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load cars');
    }
  }

  static Future<EvCar> fetchCarById(int id) async {
    final response = await http.get(Uri.parse('$baseUrl/$id'));

    if (response.statusCode == 200) {
      return EvCar.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load car detail');
    }
  }

  static Future<void> updateCar(EvCar car, double newRating) async {
    final updatedData = {
      'model': car.model,
      'brand': car.brand,
      'image_url': car.imageUrl,
      'battery_range': car.batteryRange,
      'charging_time': car.chargingTime,
      'price': car.price,
      'rating': newRating,
    };

    final response = await http.put(
      Uri.parse('$baseUrl/${car.id}'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(updatedData),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to update rating');
    }
  }
}
