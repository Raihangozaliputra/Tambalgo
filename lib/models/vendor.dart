import 'package:cloud_firestore/cloud_firestore.dart';

class Vendor {
  final String id;
  final String userId; // Reference to the user ID
  final String businessName;
  final String address;
  final GeoPoint location; // GeoPoint for latitude and longitude
  final String phoneNumber;
  final String operatingHours;
  final bool isOnline;
  final bool isVerified;
  final double rating;
  final int totalReviews;
  final DateTime createdAt;

  Vendor({
    required this.id,
    required this.userId,
    required this.businessName,
    required this.address,
    required this.location,
    required this.phoneNumber,
    required this.operatingHours,
    required this.isOnline,
    required this.isVerified,
    required this.rating,
    required this.totalReviews,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'businessName': businessName,
      'address': address,
      'location': location,
      'phoneNumber': phoneNumber,
      'operatingHours': operatingHours,
      'isOnline': isOnline,
      'isVerified': isVerified,
      'rating': rating,
      'totalReviews': totalReviews,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory Vendor.fromJson(Map<String, dynamic> json) {
    return Vendor(
      id: json['id'],
      userId: json['userId'],
      businessName: json['businessName'],
      address: json['address'],
      location: json['location'],
      phoneNumber: json['phoneNumber'],
      operatingHours: json['operatingHours'],
      isOnline: json['isOnline'],
      isVerified: json['isVerified'],
      rating: json['rating'],
      totalReviews: json['totalReviews'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}
