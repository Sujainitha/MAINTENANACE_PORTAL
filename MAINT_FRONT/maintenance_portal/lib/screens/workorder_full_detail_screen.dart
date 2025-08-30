import 'package:flutter/material.dart';

class WorkOrderFullDetailScreen extends StatelessWidget {
  final Map<String, dynamic> workOrder;

  const WorkOrderFullDetailScreen({super.key, required this.workOrder});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Work Order Details")),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ListView(
          children: [
            _buildDetail(Icons.confirmation_number, "OrderNumber", workOrder["OrderNumber"]),
            _buildDetail(Icons.description, "SalesDocType", workOrder["SalesDocType"]),
            _buildDetail(Icons.work, "GeneralName", workOrder["GeneralName"]),
            _buildDetail(Icons.category, "OrderCategory", workOrder["OrderCategory"]),
            _buildDetail(Icons.business, "CompanyCode", workOrder["CompanyCode"]),
            _buildDetail(Icons.location_city, "LocationPlant", workOrder["LocationPlant"]),
            _buildDetail(Icons.factory, "Plant", workOrder["Plant"]),
            _buildDetail(Icons.apps, "Application", workOrder["Application"]),
            _buildDetail(Icons.monetization_on, "CostingSheet", workOrder["CostingSheet"]),
            _buildDetail(Icons.handyman, "MainWorkTasks", workOrder["MainWorkTasks"]),
            _buildDetail(Icons.account_balance, "CostCenter", workOrder["CostCenter"]),
            _buildDetail(Icons.calendar_today, "CreatedOn", workOrder["CreatedOn"]),
            _buildDetail(Icons.code, "ObjectNo", workOrder["ObjectNo"]),
            _buildDetail(Icons.domain, "ControllingArea", workOrder["ControllingArea"]),
          ],
        ),
      ),
    );
  }

  Widget _buildDetail(IconData icon, String field, dynamic value) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: ListTile(
        leading: Icon(icon, color: Colors.blue),
        title: Text(field),
        subtitle: Text(value != null && value.toString().isNotEmpty ? value.toString() : "N/A"),
      ),
    );
  }
}
