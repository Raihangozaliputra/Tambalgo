# Tambal Online - Flutter Fullstack Multi-User Application

## Project Overview
This document outlines the implementation plan for the "Tambal Online" application, a multi-user platform for emergency and scheduled tire repair services using Flutter and Firebase.

## Application Architecture

### 1. Design Guidelines & Aesthetics
- **Primary Color (CTA)**: Bright Blue (#40A8E3)
- **Secondary Color (Accent/Logo)**: Dark Purple (#5E4CDE)
- **Background Color**: Clean White (#FFFFFF)
- **Style**: Minimalist, modern with rounded corners (8dp to 12dp)
- **Typography**: Clear sans-serif (Inter/Poppins)

### 2. Technology Stack
- **Frontend**:
  - Mobile Apps (Customer & Vendor): Flutter (Dart)
  - Admin Panel (Web): Flutter Web
  - State Management: Riverpod
- **Backend**: Firebase (Firestore, Authentication, Storage, Cloud Functions, FCM)
- **Location Services**: maps_flutter, geolocator, geoflutterfire
- **Authentication**: Role-Based Access Control (RBAC)

### 3. Core Data Models

#### Services & Pricing
1. **S-01: Tambal Ban Dalam**
   - Description: Reparasi lubang ban dalam
   - Base Price: Rp 15.000

2. **S-02: Tambal Ban Tubeless**
   - Description: Reparasi kebocoran ban tubeless dengan metode string atau jamur
   - Base Price: Rp 20.000

3. **S-03: Ganti Ban Baru**
   - Description: Jasa pemasangan ban baru (vendor menyediakan/pengguna beli sendiri)
   - Base Price: Rp 10.000

#### Cost Calculation Formula
- Transportation Cost = Rp 5.000 (Fixed) + (Rp 2.000 × Distance in km)
- Total Cost = Base Price + Transportation Cost

### 4. User Roles & Features

#### Customer (Mobile App)
- **Interactive Map**: Shows user location and markers for all 'Online' Vendors
- **Emergency Call Button (FAB)**:
  - Get user location
  - Show service type selection (S-01, S-02, S-03)
  - Query geoflutterfire for 'Online' Vendors within < 5km radius
  - Display booking confirmation (including estimated total cost)
  - Send request to Firestore with 'Pending' status
  - Notify nearest Vendor via FCM
- **History Feature**: List of complete booking history with status, cost details, and ratings

#### Vendor (Mobile App)
- **Onboarding & Profile**:
  - Onboarding form: Business name, physical address (converted to GeoPoint), operating hours
  - Availability toggle: Large button (Online/Offline) - only Online vendors appear on customer map
- **Service Management**:
  - Real-time new request list (Firestore listener)
  - FCM pop-up notification for new requests
  - Request details: Customer location, distance, requested service type, estimated total cost
  - "Accept" (changes request status to 'Processing') and "Reject" buttons
  - Service process:
    - Navigation map (deep linking to Google Maps) to customer location
    - "Complete Service" button (changes request status to 'Completed' and records transaction)

#### Admin (Web Panel)
- **Admin Authentication**: Special admin login with highest RBAC permissions
- **Dashboard & Analytics**: Key statistics (Total Users, Total Vendors, Monthly Transaction Count)
- **Master Data Management**:
  - Vendor Management:
    - New vendor verification/approval feature
    - Account deactivation button
  - Transaction Management:
    - List of all service request history (status, time, vendor, user, service type, final cost)
    - Filtering and data export to CSV features

### 5. Expected Deliverables
1. Three Codebases:
   - Customer Mobile App (Flutter)
   - Vendor Mobile App (Flutter)
   - Admin Web Panel (Flutter Web)
2. Database Structure:
   - Separate collections for users, vendors, requests/transactions
   - Clear role fields and complete service detail fields
3. Clean, modular, and well-documented code

## Implementation Roadmap

### Phase 1: Project Setup & Core Models
- [ ] Set up Flutter project with Firebase integration
- [ ] Create core data models (User, Vendor, Service, ServiceRequest)
- [ ] Implement constants for services and colors

### Phase 2: Authentication & State Management
- [ ] Implement Firebase Authentication with RBAC
- [ ] Set up Riverpod for state management
- [ ] Create authentication providers

### Phase 3: Customer App Development
- [ ] Implement interactive map with vendor markers
- [ ] Develop emergency call functionality
- [ ] Create service request workflow
- [ ] Build booking history feature

### Phase 4: Vendor App Development
- [ ] Create vendor onboarding and profile management
- [ ] Implement availability toggle
- [ ] Develop real-time request management
- [ ] Add service process features

### Phase 5: Admin Panel Development
- [ ] Implement admin authentication
- [ ] Create dashboard with analytics
- [ ] Develop vendor management features
- [ ] Build transaction management system

### Phase 6: Testing & Deployment
- [ ] Conduct thorough testing of all features
- [ ] Optimize performance and fix bugs
- [ ] Prepare for deployment to app stores and web

## Database Structure

### Users Collection
- id (String)
- name (String)
- email (String)
- role (String: customer/vendor/admin)
- phoneNumber (String)
- createdAt (DateTime)

### Vendors Collection
- id (String)
- userId (String - reference to user)
- businessName (String)
- address (String)
- location (GeoPoint)
- phoneNumber (String)
- operatingHours (String)
- isOnline (Boolean)
- isVerified (Boolean)
- rating (Double)
- totalReviews (Integer)
- createdAt (DateTime)

### Service Requests Collection
- id (String)
- customerId (String)
- vendorId (String)
- serviceId (String)
- serviceName (String)
- customerName (String)
- vendorName (String)
- customerLocation (GeoPoint)
- customerAddress (String)
- distanceInKm (Double)
- basePrice (Double)
- totalPrice (Double)
- status (String: Pending/Processing/Completed)
- createdAt (DateTime)
- acceptedAt (DateTime - optional)
- completedAt (DateTime - optional)