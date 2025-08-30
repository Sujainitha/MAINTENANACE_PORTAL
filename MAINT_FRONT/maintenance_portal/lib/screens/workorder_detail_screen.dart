import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'workorder_full_detail_screen.dart';

class WorkOrderDetailScreen extends StatefulWidget {
  final String plantId;

  const WorkOrderDetailScreen({super.key, required this.plantId});

  @override
  State<WorkOrderDetailScreen> createState() => _WorkOrderDetailScreenState();
}

class _WorkOrderDetailScreenState extends State<WorkOrderDetailScreen> {
  List<dynamic> workOrders = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchWorkOrders();
  }

  Future<void> fetchWorkOrders() async {
    try {
      final response = await http.post(
        Uri.parse("http://localhost:8000/workorder"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"plant": widget.plantId}),
      );

      final data = jsonDecode(response.body);
      final List results = data["d"]["results"];

      setState(() {
        workOrders = results;
        isLoading = false;
      });
    } catch (e) {
      print("Error fetching workorders: $e");
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text("Work Orders - Plant ${widget.plantId}")),
      body: workOrders.isEmpty
          ? Center(
              child: Text(
                "No Work Orders Assigned Yet for Plant ${widget.plantId}",
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            )
          : ListView.builder(
              itemCount: workOrders.length,
              itemBuilder: (context, index) {
                final wo = workOrders[index];
                return Card(
                  margin: const EdgeInsets.all(8),
                  child: ListTile(
                    leading: const Icon(Icons.assignment, color: Colors.blue),
                    title: Text("Work Order: ${wo["OrderNumber"]}"),
                    trailing: ElevatedButton(
                      child: const Text("View Details"),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => WorkOrderFullDetailScreen(workOrder: wo),
                          ),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}
