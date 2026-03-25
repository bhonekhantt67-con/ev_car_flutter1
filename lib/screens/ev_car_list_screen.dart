import 'package:flutter/material.dart';
import '../models/ev_car.dart';
import '../services/api_service.dart';
import 'ev_car_detail_screen.dart';

class EvCarListScreen extends StatefulWidget {
  const EvCarListScreen({super.key});

  @override
  State<EvCarListScreen> createState() => _EvCarListScreenState();
}

class _EvCarListScreenState extends State<EvCarListScreen> {
  late Future<List<EvCar>> futureCars;

  @override
  void initState() {
    super.initState();
    futureCars = ApiService.fetchCars();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('EV Car Showcase'), centerTitle: true),
      body: FutureBuilder<List<EvCar>>(
        future: futureCars,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          final cars = snapshot.data ?? [];

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: cars.length,
            itemBuilder: (context, index) {
              final car = cars[index];

              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                elevation: 4,
                child: ListTile(
                  contentPadding: const EdgeInsets.all(10),
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      car.imageUrl,
                      width: 80,
                      height: 80,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        width: 80,
                        height: 80,
                        color: Colors.grey.shade200,
                        child: const Icon(Icons.broken_image, size: 40),
                      ),
                    ),
                  ),
                  title: Text(
                    car.model,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text('${car.brand}\n⭐ ${car.rating}'),
                  isThreeLine: true,
                  onTap: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => EvCarDetailScreen(carId: car.id),
                      ),
                    );

                    setState(() {
                      futureCars = ApiService.fetchCars();
                    });
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
