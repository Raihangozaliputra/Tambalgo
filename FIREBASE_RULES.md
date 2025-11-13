# Firebase Security Rules for Tambal Online

## Overview
This document outlines the Firebase Security Rules required for the Tambal Online application to ensure proper data access control based on user roles.

## Database Structure
The application uses three main collections:
1. `users` - Stores user information with role-based access
2. `vendors` - Stores vendor information and status
3. `service_requests` - Stores service requests and their status

## Security Rules

### Firestore Rules

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users collection
    match /users/{userId} {
      // Allow users to read their own data
      allow read: if request.auth != null && request.auth.uid == userId;
      
      // Allow users to create their own profile
      allow create: if request.auth != null && request.auth.uid == userId;
      
      // Allow users to update their own profile
      allow update: if request.auth != null && request.auth.uid == userId;
      
      // Admins can read all user data
      allow read: if isAdmin();
    }
    
    // Vendors collection
    match /vendors/{vendorId} {
      // Allow public read access to verified and online vendors
      allow read: if resource.data.isVerified == true;
      
      // Allow vendors to create their own profile
      allow create: if request.auth != null && isVendorOwner(vendorId);
      
      // Allow vendors to update their own profile
      allow update: if request.auth != null && isVendorOwner(vendorId);
      
      // Admins can read and update all vendor data
      allow read, update: if isAdmin();
    }
    
    // Service requests collection
    match /service_requests/{requestId} {
      // Allow customers to create requests
      allow create: if request.auth != null && isCustomer();
      
      // Allow customers to read their own requests
      allow read: if request.auth != null && 
        (resource.data.customerId == request.auth.uid || isAdmin());
      
      // Allow vendors to read requests when they are the assigned vendor or when pending
      allow read: if request.auth != null && isVendor() && 
        (resource.data.vendorId == request.auth.uid || 
         (resource.data.status == 'Menunggu Penerimaan' && 
          request.resource.data.status == 'Diproses'));
      
      // Allow vendors to update requests they are assigned to
      allow update: if request.auth != null && isVendor() && 
        resource.data.vendorId == request.auth.uid;
      
      // Admins can read and update all requests
      allow read, update: if isAdmin();
    }
    
    // Helper functions
    function isSignedIn() {
      return request.auth != null;
    }
    
    function isCustomer() {
      return isSignedIn() && 
        exists(/databases/$(database)/documents/users/$(request.auth.uid)) &&
        get(/databases/$(database)/documents/users/$(request.auth.uid)).data.role == 'customer';
    }
    
    function isVendor() {
      return isSignedIn() && 
        exists(/databases/$(database)/documents/users/$(request.auth.uid)) &&
        get(/databases/$(database)/documents/users/$(request.auth.uid)).data.role == 'vendor';
    }
    
    function isAdmin() {
      return isSignedIn() && 
        exists(/databases/$(database)/documents/users/$(request.auth.uid)) &&
        get(/databases/$(database)/documents/users/$(request.auth.uid)).data.role == 'admin';
    }
    
    function isVendorOwner(vendorId) {
      return isVendor() && 
        exists(/databases/$(database)/documents/vendors/$(vendorId)) &&
        get(/databases/$(database)/documents/vendors/$(vendorId)).data.userId == request.auth.uid;
    }
  }
}
```

### Storage Rules

```javascript
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    // Profile pictures
    match /profile_pictures/{userId} {
      allow read;
      allow write: if request.auth != null && request.auth.uid == userId;
    }
    
    // Vendor documents
    match /vendor_documents/{vendorId} {
      allow read: if request.auth != null && 
        (isVendorOwner(vendorId) || isAdmin());
      allow write: if request.auth != null && isVendorOwner(vendorId);
    }
    
    // Helper function
    function isVendorOwner(vendorId) {
      return request.auth != null && 
        exists(/databases/$(database)/documents/vendors/$(vendorId)) &&
        get(/databases/$(database)/documents/vendors/$(vendorId)).data.userId == request.auth.uid;
    }
    
    function isAdmin() {
      return request.auth != null && 
        exists(/databases/$(database)/documents/users/$(request.auth.uid)) &&
        get(/databases/$(database)/documents/users/$(request.auth.uid)).data.role == 'admin';
    }
  }
}
```

## Role-Based Access Control (RBAC)

The application implements RBAC with three distinct roles:
1. **Customer**: Can create service requests, view their request history
2. **Vendor**: Can view nearby requests, accept/reject requests, update service status
3. **Admin**: Full access to all data and system management features

Each role has specific permissions defined in the security rules above to ensure data privacy and system integrity.