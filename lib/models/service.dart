class Service {
  final String id;
  final String code; // S-01, S-02, S-03
  final String name;
  final String description;
  final double basePrice;

  Service({
    required this.id,
    required this.code,
    required this.name,
    required this.description,
    required this.basePrice,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'code': code,
      'name': name,
      'description': description,
      'basePrice': basePrice,
    };
  }

  factory Service.fromJson(Map<String, dynamic> json) {
    return Service(
      id: json['id'],
      code: json['code'],
      name: json['name'],
      description: json['description'],
      basePrice: json['basePrice'],
    );
  }

  // Calculate total cost based on distance
  double calculateTotalCost(double distanceInKm) {
    // Formula: Base Price + (Rp 5.000 Fixed) + (Rp 2.000 × Distance in km)
    const double fixedTransportCost = 5000.0;
    const double perKmCost = 2000.0;
    double transportCost = fixedTransportCost + (perKmCost * distanceInKm);
    return basePrice + transportCost;
  }
}
