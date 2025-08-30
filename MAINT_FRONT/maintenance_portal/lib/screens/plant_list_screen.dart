import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:maintenance_portal/utils/constants.dart';
import 'plant_detail_screen.dart';

class DashboardScreen extends StatefulWidget {
  final String userId;

  const DashboardScreen({super.key, required this.userId});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  bool _showPlants = false;
  List<String> _plants = [];
  bool _loading = false;

  Future<void> _fetchPlants() async {
    setState(() => _loading = true);

    try {
      final url = Uri.parse("http://localhost:8000/plantlist");
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"engineer": widget.userId}),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        // ✅ Extract Werks list from "results"
        final results = data["d"]["results"] as List<dynamic>;
        final plants = results.map((e) => e["Werks"].toString()).toSet().toList();

        setState(() {
          _plants = plants;
          _showPlants = true;
        });
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error: ${response.statusCode}")),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: const Text("Maintenance Dashboard"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => Navigator.pop(context),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppPadding.screen),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Welcome, ${widget.userId}",
                style: AppTextStyles.heading.copyWith(fontSize: 22)),
            const SizedBox(height: 8),
            const Text(
              "These are the plants assigned to you",
              style: AppTextStyles.subtitle,
            ),
            const SizedBox(height: 20),

            // 🔹 View Plants Button
            Center(
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(
                      vertical: 12, horizontal: 20),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                icon: const Icon(Icons.factory, color: Colors.white),
                label: const Text("View Plants",
                    style: TextStyle(color: Colors.white, fontSize: 16)),
                onPressed: _loading ? null : _fetchPlants,
              ),
            ),

            const SizedBox(height: 20),

            // 🔹 Show Plant Tiles after fetching
            if (_loading)
              const Center(child: CircularProgressIndicator()),

            if (_showPlants && _plants.isNotEmpty)
              Expanded(
                child: GridView.builder(
                  itemCount: _plants.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2, // 2 per row
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 1.1,
                  ),
                  itemBuilder: (context, index) {
                    final plant = _plants[index];
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => PlantDetailScreen(plantId: plant),
                          ),
                        );
                      },
                      child: Card(
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        color: AppColors.card,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.factory,
                                size: 40, color: AppColors.primary),
                            const SizedBox(height: 10),
                            Text("Plant $plant",
                                style: AppTextStyles.heading),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
