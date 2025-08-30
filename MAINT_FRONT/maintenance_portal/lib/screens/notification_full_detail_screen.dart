import 'package:flutter/material.dart';

class NotificationFullDetailScreen extends StatelessWidget {
  final Map<String, dynamic> notification;

  const NotificationFullDetailScreen({super.key, required this.notification});

  Widget buildDetailRow(IconData icon, String label, String value) {
    if (value.isEmpty) return const SizedBox.shrink(); // hide empty fields
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0, horizontal: 12.0),
      child: Row(
        children: [
          Icon(icon, color: Colors.blueAccent),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              "$label: $value",
              style: const TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }

  String formatSapDate(String? sapDate) {
    if (sapDate == null || sapDate.isEmpty) return "";
    try {
      final millis = int.parse(sapDate.replaceAll(RegExp(r"[^\d]"), ""));
      final date = DateTime.fromMillisecondsSinceEpoch(millis);
      return "${date.day}-${date.month}-${date.year}";
    } catch (e) {
      return sapDate;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Notification ${notification["NotificationNum"]}")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildDetailRow(Icons.confirmation_number, "NotificationNum", notification["NotificationNum"] ?? ""),
            buildDetailRow(Icons.business, "Iwerk", notification["Iwerk"] ?? ""),
            buildDetailRow(Icons.location_on, "LocationAccAssignment", notification["LocationAccAssignment"] ?? ""),
            buildDetailRow(Icons.precision_manufacturing, "EquipmentNum", notification["EquipmentNum"] ?? ""),
            buildDetailRow(Icons.engineering, "PlannerGroup", notification["PlannerGroup"] ?? ""),
            buildDetailRow(Icons.date_range, "MalfunctionDate", formatSapDate(notification["MalfunctionDate"])),
            buildDetailRow(Icons.access_time, "MalfunctionTime", notification["MalfunctionTime"] ?? ""),
            buildDetailRow(Icons.category, "NotificationType", notification["NotificationType"] ?? ""),
            buildDetailRow(Icons.priority_high, "PriorityType", notification["PriorityType"] ?? ""),
            buildDetailRow(Icons.text_snippet, "ShortText", notification["ShortText"] ?? ""),
            buildDetailRow(Icons.star, "Priority", notification["Priority"] ?? ""),
            buildDetailRow(Icons.precision_manufacturing, "WorkCenter", notification["WorkCenter"] ?? ""),
            buildDetailRow(Icons.factory, "MaintenancePlant", notification["MaintenancePlant"] ?? ""),
            buildDetailRow(Icons.check_circle, "NotificationDateCompletion",
                formatSapDate(notification["NotificationDateCompletion"])),
          ],
        ),
      ),
    );
  }
}
