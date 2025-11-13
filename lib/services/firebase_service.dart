import '../models/user.dart' as app_user;
import '../models/vendor.dart';
import '../models/service_request.dart';

// Mock data for demonstration
final List<app_user.User> mockUsers = [];
final List<Vendor> mockVendors = [];
final List<ServiceRequest> mockServiceRequests = [];

class FirebaseService {
  // Authentication methods (mock implementation)
  Future<Map<String, dynamic>> signInWithEmailAndPassword(
    String email,
    String password,
  ) async {
    // Mock implementation
    await Future.delayed(const Duration(milliseconds: 500));
    return {
      'user': null, // In a real implementation, this would be a User object
      'error': null,
    };
  }

  Future<Map<String, dynamic>> createUserWithEmailAndPassword(
    String email,
    String password,
  ) async {
    // Mock implementation
    await Future.delayed(const Duration(milliseconds: 500));
    return {
      'user': null, // In a real implementation, this would be a User object
      'error': null,
    };
  }

  Future<void> signOut() async {
    // Mock implementation
    await Future.delayed(const Duration(milliseconds: 100));
    return;
  }

  // User methods
  Future<void> createUser(app_user.User user) async {
    mockUsers.add(user);
    await Future.delayed(const Duration(milliseconds: 100));
    return;
  }

  Future<app_user.User?> getUser(String userId) async {
    await Future.delayed(const Duration(milliseconds: 100));
    try {
      return mockUsers.firstWhere((user) => user.id == userId);
    } catch (e) {
      return null;
    }
  }

  // Vendor methods
  Future<void> createVendor(Vendor vendor) async {
    mockVendors.add(vendor);
    await Future.delayed(const Duration(milliseconds: 100));
    return;
  }

  Future<Vendor?> getVendor(String vendorId) async {
    await Future.delayed(const Duration(milliseconds: 100));
    try {
      return mockVendors.firstWhere((vendor) => vendor.id == vendorId);
    } catch (e) {
      return null;
    }
  }

  Future<List<Vendor>> getOnlineVendors() async {
    await Future.delayed(const Duration(milliseconds: 100));
    return mockVendors.where((vendor) => vendor.isOnline).toList();
  }

  Future<void> updateVendorStatus(String vendorId, bool isOnline) async {
    await Future.delayed(const Duration(milliseconds: 100));
    final index = mockVendors.indexWhere((vendor) => vendor.id == vendorId);
    if (index != -1) {
      mockVendors[index] = Vendor(
        id: mockVendors[index].id,
        userId: mockVendors[index].userId,
        businessName: mockVendors[index].businessName,
        address: mockVendors[index].address,
        location: mockVendors[index].location,
        phoneNumber: mockVendors[index].phoneNumber,
        operatingHours: mockVendors[index].operatingHours,
        isOnline: isOnline,
        isVerified: mockVendors[index].isVerified,
        rating: mockVendors[index].rating,
        totalReviews: mockVendors[index].totalReviews,
        createdAt: mockVendors[index].createdAt,
      );
    }
    return;
  }

  // Service request methods
  Future<void> createServiceRequest(ServiceRequest request) async {
    mockServiceRequests.add(request);
    await Future.delayed(const Duration(milliseconds: 100));
    return;
  }

  Future<List<ServiceRequest>> getServiceRequestsByCustomer(
    String customerId,
  ) async {
    await Future.delayed(const Duration(milliseconds: 100));
    return mockServiceRequests
        .where((request) => request.customerId == customerId)
        .toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  Future<List<ServiceRequest>> getServiceRequestsByVendor(
    String vendorId,
  ) async {
    await Future.delayed(const Duration(milliseconds: 100));
    return mockServiceRequests
        .where((request) => request.vendorId == vendorId)
        .toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  Future<List<ServiceRequest>> getPendingServiceRequestsNearby(
    double latitude,
    double longitude,
  ) async {
    // This is a simplified implementation
    await Future.delayed(const Duration(milliseconds: 100));
    return mockServiceRequests
        .where((request) => request.status == 'Menunggu Penerimaan')
        .toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  Future<void> updateServiceRequestStatus(
    String requestId,
    String status,
  ) async {
    await Future.delayed(const Duration(milliseconds: 100));
    final index = mockServiceRequests.indexWhere(
      (request) => request.id == requestId,
    );
    if (index != -1) {
      final request = mockServiceRequests[index];
      mockServiceRequests[index] = ServiceRequest(
        id: request.id,
        customerId: request.customerId,
        vendorId: request.vendorId,
        serviceId: request.serviceId,
        serviceName: request.serviceName,
        customerName: request.customerName,
        vendorName: request.vendorName,
        customerLocation: request.customerLocation,
        customerAddress: request.customerAddress,
        distanceInKm: request.distanceInKm,
        basePrice: request.basePrice,
        totalPrice: request.totalPrice,
        status: status,
        createdAt: request.createdAt,
        acceptedAt: request.acceptedAt,
        completedAt: request.completedAt,
      );
    }
    return;
  }

  Future<void> acceptServiceRequest(String requestId, String vendorId) async {
    await Future.delayed(const Duration(milliseconds: 100));
    final index = mockServiceRequests.indexWhere(
      (request) => request.id == requestId,
    );
    if (index != -1) {
      final request = mockServiceRequests[index];
      mockServiceRequests[index] = ServiceRequest(
        id: request.id,
        customerId: request.customerId,
        vendorId: vendorId,
        serviceId: request.serviceId,
        serviceName: request.serviceName,
        customerName: request.customerName,
        vendorName: request.vendorName,
        customerLocation: request.customerLocation,
        customerAddress: request.customerAddress,
        distanceInKm: request.distanceInKm,
        basePrice: request.basePrice,
        totalPrice: request.totalPrice,
        status: 'Diproses',
        createdAt: request.createdAt,
        acceptedAt: DateTime.now(),
        completedAt: request.completedAt,
      );
    }
    return;
  }

  Future<void> completeServiceRequest(String requestId) async {
    await Future.delayed(const Duration(milliseconds: 100));
    final index = mockServiceRequests.indexWhere(
      (request) => request.id == requestId,
    );
    if (index != -1) {
      final request = mockServiceRequests[index];
      mockServiceRequests[index] = ServiceRequest(
        id: request.id,
        customerId: request.customerId,
        vendorId: request.vendorId,
        serviceId: request.serviceId,
        serviceName: request.serviceName,
        customerName: request.customerName,
        vendorName: request.vendorName,
        customerLocation: request.customerLocation,
        customerAddress: request.customerAddress,
        distanceInKm: request.distanceInKm,
        basePrice: request.basePrice,
        totalPrice: request.totalPrice,
        status: 'Selesai',
        createdAt: request.createdAt,
        acceptedAt: request.acceptedAt,
        completedAt: DateTime.now(),
      );
    }
    return;
  }
}
