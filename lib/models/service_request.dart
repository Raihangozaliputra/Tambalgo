import 'package:cloud_firestore/cloud_firestore.dart';

class ServiceRequest {
  final String id;
  final String customerId;
  final String vendorId;
  final String serviceId;
  final String serviceName;
  final String customerName;
  final String vendorName;
  final GeoPoint customerLocation;
  final String customerAddress;
  final double distanceInKm;
  final double basePrice;
  final double totalPrice;
  final String status; // Menunggu Penerimaan, Diproses, Selesai
  final DateTime createdAt;
  final DateTime? acceptedAt;
  final DateTime? completedAt;

  ServiceRequest({
    required this.id,
    required this.customerId,
    required this.vendorId,
    required this.serviceId,
    required this.serviceName,
    required this.customerName,
    required this.vendorName,
    required this.customerLocation,
    required this.customerAddress,
    required this.distanceInKm,
    required this.basePrice,
    required this.totalPrice,
    required this.status,
    required this.createdAt,
    this.acceptedAt,
    this.completedAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'customerId': customerId,
      'vendorId': vendorId,
      'serviceId': serviceId,
      'serviceName': serviceName,
      'customerName': customerName,
      'vendorName': vendorName,
      'customerLocation': customerLocation,
      'customerAddress': customerAddress,
      'distanceInKm': distanceInKm,
      'basePrice': basePrice,
      'totalPrice': totalPrice,
      'status': status,
      'createdAt': createdAt.toIso8601String(),
      'acceptedAt': acceptedAt?.toIso8601String(),
      'completedAt': completedAt?.toIso8601String(),
    };
  }

  factory ServiceRequest.fromJson(Map<String, dynamic> json) {
    return ServiceRequest(
      id: json['id'],
      customerId: json['customerId'],
      vendorId: json['vendorId'],
      serviceId: json['serviceId'],
      serviceName: json['serviceName'],
      customerName: json['customerName'],
      vendorName: json['vendorName'],
      customerLocation: json['customerLocation'],
      customerAddress: json['customerAddress'],
      distanceInKm: json['distanceInKm'],
      basePrice: json['basePrice'],
      totalPrice: json['totalPrice'],
      status: json['status'],
      createdAt: DateTime.parse(json['createdAt']),
      acceptedAt: json['acceptedAt'] != null
          ? DateTime.parse(json['acceptedAt'])
          : null,
      completedAt: json['completedAt'] != null
          ? DateTime.parse(json['completedAt'])
          : null,
    );
  }
}
