class EvCar {
  final int id;
  final String model;
  final String brand;
  final String imageUrl;
  final int batteryRange;
  final double chargingTime;
  final double price;
  final double rating;
  final String createdAt;

  EvCar({
    required this.id,
    required this.model,
    required this.brand,
    required this.imageUrl,
    required this.batteryRange,
    required this.chargingTime,
    required this.price,
    required this.rating,
    required this.createdAt,
  });

  factory EvCar.fromJson(Map<String, dynamic> json) {
    return EvCar(
      id: json['id'],
      model: json['model'],
      brand: json['brand'],
      imageUrl: json['image_url'],
      batteryRange: json['battery_range'],
      chargingTime: (json['charging_time'] as num).toDouble(),
      price: (json['price'] as num).toDouble(),
      rating: (json['rating'] as num).toDouble(),
      createdAt: json['created_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'model': model,
      'brand': brand,
      'image_url': imageUrl,
      'battery_range': batteryRange,
      'charging_time': chargingTime,
      'price': price,
      'rating': rating,
      'created_at': createdAt,
    };
  }
}
