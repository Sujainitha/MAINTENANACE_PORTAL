// lib/models/workorder.dart
class WorkOrder {
  final String orderNumber;
  final String salesDocType;
  final String generalName;
  final String orderCategory;
  final String companyCode;
  final String locationPlant;
  final String plant;
  final String application;
  final String costingSheet;
  final String mainWorkTasks;
  final String costCenter;
  final String createdOn;
  final String objectNo;
  final String controllingArea;

  WorkOrder({
    required this.orderNumber,
    required this.salesDocType,
    required this.generalName,
    required this.orderCategory,
    required this.companyCode,
    required this.locationPlant,
    required this.plant,
    required this.application,
    required this.costingSheet,
    required this.mainWorkTasks,
    required this.costCenter,
    required this.createdOn,
    required this.objectNo,
    required this.controllingArea,
  });

  factory WorkOrder.fromJson(Map<String, dynamic> json) {
    return WorkOrder(
      orderNumber: json["OrderNumber"] ?? "",
      salesDocType: json["SalesDocType"] ?? "",
      generalName: json["GeneralName"] ?? "",
      orderCategory: json["OrderCategory"] ?? "",
      companyCode: json["CompanyCode"] ?? "",
      locationPlant: json["LocationPlant"] ?? "",
      plant: json["Plant"] ?? "",
      application: json["Application"] ?? "",
      costingSheet: json["CostingSheet"] ?? "",
      mainWorkTasks: json["MainWorkTasks"] ?? "",
      costCenter: json["CostCenter"] ?? "",
      createdOn: json["CreatedOn"] ?? "",
      objectNo: json["ObjectNo"] ?? "",
      controllingArea: json["ControllingArea"] ?? "",
    );
  }
}
