import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'notification_detail_screen.dart';
import 'workorder_detail_screen.dart';

class PlantDetailScreen extends StatefulWidget {
  final String plantId;

  const PlantDetailScreen({super.key, required this.plantId});

  @override
  State<PlantDetailScreen> createState() => _PlantDetailScreenState();
}

class _PlantDetailScreenState extends State<PlantDetailScreen> {
  Map<String, dynamic>? plantDetails;

  @override
  void initState() {
    super.initState();
    _fetchPlantDetails();
  }

  Future<void> _fetchPlantDetails() async {
    try {
      final response = await http.post(
        Uri.parse("http://localhost:8000/plantdetails"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"plant": widget.plantId}),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final results = data["d"]["results"] as List;

        if (results.isNotEmpty) {
          setState(() {
            plantDetails = results.first;
          });
        }
      }
    } catch (e) {
      debugPrint("Error fetching plant details: $e");
    }
  }

  Widget _buildInfoRow(IconData icon, String field, String? value) {
    if (value == null || value.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: Colors.blueGrey),
          const SizedBox(width: 10),
          Text(
            "$field: ",
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          Expanded(
            child: Text(value, overflow: TextOverflow.ellipsis),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (plantDetails == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text("Plant ${widget.plantId} Details"),
      ),
      body: Column(
        children: [
          // 🔹 Header with NOTIFICATION & WORKORDER
          Container(
            color: Colors.blue.shade50,
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            NotificationDetailScreen(plantId: widget.plantId),
                      ),
                    );
                  },
                  child: Row(
                    children: const [
                      Icon(Icons.notifications, color: Colors.deepOrange),
                      SizedBox(width: 8),
                      Text("NOTIFICATION",
                          style: TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            WorkOrderDetailScreen(plantId: widget.plantId),
                      ),
                    );
                  },
                  child: Row(
                    children: const [
                      Icon(Icons.work, color: Colors.teal),
                      SizedBox(width: 8),
                      Text("WORKORDER",
                          style: TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // 🔹 Plant Info + Maintenance Contact
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // Plant Information
                Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("Plant Information",
                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 12),
                        _buildInfoRow(Icons.confirmation_number, "Werks",
                            plantDetails!["Werks"]),
                        _buildInfoRow(Icons.factory, "Name1",
                            plantDetails!["Name1"]),
                        _buildInfoRow(Icons.location_on, "Ort01",
                            plantDetails!["Ort01"]),
                        _buildInfoRow(Icons.home, "Stars",
                            plantDetails!["Stars"]),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Maintenance Contact
                Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("Maintenance Contact",
                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 12),
                        _buildInfoRow(Icons.engineering, "MainEngineer",
                            plantDetails!["MainEngineer"]),
                        _buildInfoRow(Icons.business, "Name1",
                            plantDetails!["Name1"]),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
