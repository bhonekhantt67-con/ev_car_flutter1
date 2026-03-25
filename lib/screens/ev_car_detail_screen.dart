import 'package:flutter/material.dart';
import '../models/ev_car.dart';
import '../services/api_service.dart';

class EvCarDetailScreen extends StatefulWidget {
  final int carId;

  const EvCarDetailScreen({super.key, required this.carId});

  @override
  State<EvCarDetailScreen> createState() => _EvCarDetailScreenState();
}

class _EvCarDetailScreenState extends State<EvCarDetailScreen> {
  EvCar? car;
  bool isLoading = true;
  double selectedRating = 4.0;

  @override
  void initState() {
    super.initState();
    loadCar();
  }

  Future<void> loadCar() async {
    try {
      final result = await ApiService.fetchCarById(widget.carId);
      setState(() {
        car = result;
        selectedRating = result.rating;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> updateRating(double newRating) async {
    if (car == null) return;

    await ApiService.updateCar(car!, newRating);
    await loadCar();

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Rating updated to ${newRating.toStringAsFixed(1)}'),
      ),
    );
  }

  Widget infoTile(IconData icon, String label, String value) {
    return Card(
      child: ListTile(
        leading: Icon(icon),
        title: Text(label),
        subtitle: Text(value),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (car == null) {
      return const Scaffold(body: Center(child: Text('Car not found')));
    }

    return Scaffold(
      appBar: AppBar(title: Text(car!.model)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                car!.imageUrl,
                height: 220,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  height: 220,
                  width: double.infinity,
                  color: Colors.grey.shade200,
                  child: const Center(
                    child: Icon(Icons.broken_image, size: 60),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              car!.brand,
              style: const TextStyle(color: Colors.grey, fontSize: 18),
            ),
            Text(
              car!.model,
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            infoTile(
              Icons.battery_charging_full,
              'Battery Range',
              '${car!.batteryRange} km',
            ),
            infoTile(
              Icons.flash_on,
              'Charging Time',
              '${car!.chargingTime} hours',
            ),
            infoTile(
              Icons.attach_money,
              'Price',
              '\$${car!.price.toStringAsFixed(0)}',
            ),
            infoTile(Icons.star, 'Rating', car!.rating.toString()),
            const SizedBox(height: 24),
            const Text(
              'Update Rating',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Card(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 16,
                ),
                child: Column(
                  children: [
                    Text(
                      selectedRating.toStringAsFixed(1),
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Slider(
                      value: selectedRating,
                      min: 1,
                      max: 5,
                      divisions: 40,
                      label: selectedRating.toStringAsFixed(1),
                      onChanged: (value) {
                        setState(() {
                          selectedRating = value;
                        });
                      },
                    ),
                    ElevatedButton.icon(
                      onPressed: () => updateRating(selectedRating),
                      icon: const Icon(Icons.save),
                      label: const Text('Save Rating'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
