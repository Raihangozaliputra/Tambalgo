# Firebase Cloud Functions for Tambal Online

## Overview
This document outlines the Firebase Cloud Functions required for the Tambal Online application to handle backend logic, notifications, and data processing.

## Functions by Category

### 1. Authentication Functions

#### onCreateUser
- **Trigger**: When a new user is created in Firebase Authentication
- **Purpose**: Create a corresponding user document in Firestore
- **Logic**:
  - Create a new document in the `users` collection
  - Set default role based on registration flow
  - Initialize user profile with basic information

#### onDeleteUser
- **Trigger**: When a user is deleted from Firebase Authentication
- **Purpose**: Clean up user data from Firestore
- **Logic**:
  - Delete user document from `users` collection
  - Delete associated vendor document if user was a vendor
  - Archive service requests instead of deleting them

### 2. Vendor Management Functions

#### onCreateVendor
- **Trigger**: When a new vendor document is created in Firestore
- **Purpose**: Handle vendor onboarding workflow
- **Logic**:
  - Send notification to admin for verification
  - Set initial verification status to false
  - Initialize rating and review fields

#### onUpdateVendorStatus
- **Trigger**: When a vendor's online status is updated
- **Purpose**: Notify nearby customers of availability changes
- **Logic**:
  - If vendor goes online, update nearby customer maps
  - If vendor goes offline, remove from customer maps

#### onVerifyVendor
- **Trigger**: When admin updates vendor verification status
- **Purpose**: Handle vendor approval/rejection
- **Logic**:
  - If approved, send welcome notification to vendor
  - If rejected, send explanation to vendor and delete vendor document
  - Update vendor's verification status

### 3. Service Request Functions

#### onCreateServiceRequest
- **Trigger**: When a new service request is created
- **Purpose**: Handle request distribution and notifications
- **Logic**:
  - Calculate distance and total cost
  - Find nearby online vendors using geoflutterfire
  - Send FCM notifications to nearby vendors
  - Set request timeout for auto-rejection if no vendor accepts

#### onAcceptServiceRequest
- **Trigger**: When a vendor accepts a service request
- **Purpose**: Handle request assignment and notifications
- **Logic**:
  - Update request status to 'Processing'
  - Notify customer of vendor assignment
  - Notify other vendors that request is no longer available
  - Send navigation information to vendor

#### onCompleteServiceRequest
- **Trigger**: When a service request is marked as completed
- **Purpose**: Handle transaction completion and reviews
- **Logic**:
  - Update request status to 'Completed'
  - Calculate and store transaction details
  - Prompt customer for review and rating
  - Update vendor's rating and review count

#### onRequestTimeout
- **Trigger**: Scheduled function to check for timed-out requests
- **Purpose**: Handle requests with no vendor response
- **Logic**:
  - Check for requests older than timeout threshold
  - Automatically reject timed-out requests
  - Notify customer of timeout
  - Re-list request for other vendors

### 4. Notification Functions

#### sendCustomerNotification
- **Trigger**: Various events in the service request lifecycle
- **Purpose**: Send push notifications to customers
- **Notifications**:
  - Request accepted by vendor
  - Vendor en route
  - Service completed
  - Request timeout

#### sendVendorNotification
- **Trigger**: Various events in the service request lifecycle
- **Purpose**: Send push notifications to vendors
- **Notifications**:
  - New request in area
  - Customer review received
  - Account verification status

#### sendAdminNotification
- **Trigger**: Various system events
- **Purpose**: Send notifications to admins
- **Notifications**:
  - New vendor registration
  - System alerts and errors
  - Daily/weekly analytics summary

### 5. Data Aggregation Functions

#### updateVendorRating
- **Trigger**: When a new review is added for a vendor
- **Purpose**: Recalculate vendor's average rating
- **Logic**:
  - Sum all ratings for the vendor
  - Calculate new average
  - Update vendor document with new rating

#### generateDailyAnalytics
- **Trigger**: Scheduled daily at midnight
- **Purpose**: Generate daily analytics data
- **Logic**:
  - Count total users, vendors, and requests
  - Calculate daily transaction volume
  - Store aggregated data for dashboard

#### generateMonthlyReport
- **Trigger**: Scheduled monthly on the 1st
- **Purpose**: Generate monthly business reports
- **Logic**:
  - Aggregate monthly transaction data
  - Calculate revenue statistics
  - Generate vendor performance reports
  - Export data for admin review

### 6. Utility Functions

#### calculateDistance
- **Trigger**: Called when calculating service costs
- **Purpose**: Calculate distance between two GeoPoints
- **Logic**:
  - Use Haversine formula for distance calculation
  - Return distance in kilometers

#### formatCurrency
- **Trigger**: Called when displaying prices
- **Purpose**: Format currency values for display
- **Logic**:
  - Format numbers as Indonesian Rupiah (Rp)
  - Add thousands separators

#### validateServiceRequest
- **Trigger**: Called before creating service requests
- **Purpose**: Validate service request data
- **Logic**:
  - Check customer and vendor IDs
  - Validate service type and pricing
  - Ensure location data is present

## Implementation Plan

### Phase 1: Core Authentication Functions
- [ ] onCreateUser
- [ ] onDeleteUser

### Phase 2: Vendor Management Functions
- [ ] onCreateVendor
- [ ] onUpdateVendorStatus
- [ ] onVerifyVendor

### Phase 3: Service Request Functions
- [ ] onCreateServiceRequest
- [ ] onAcceptServiceRequest
- [ ] onCompleteServiceRequest
- [ ] onRequestTimeout

### Phase 4: Notification Functions
- [ ] sendCustomerNotification
- [ ] sendVendorNotification
- [ ] sendAdminNotification

### Phase 5: Data Aggregation Functions
- [ ] updateVendorRating
- [ ] generateDailyAnalytics
- [ ] generateMonthlyReport

### Phase 6: Utility Functions
- [ ] calculateDistance
- [ ] formatCurrency
- [ ] validateServiceRequest

## Function Triggers Summary

| Function | Trigger Type | Event |
|----------|--------------|-------|
| onCreateUser | Firestore Trigger | User creation in Auth |
| onDeleteUser | Firestore Trigger | User deletion in Auth |
| onCreateVendor | Firestore Trigger | Vendor document creation |
| onUpdateVendorStatus | Firestore Trigger | Vendor status update |
| onVerifyVendor | Firestore Trigger | Vendor verification update |
| onCreateServiceRequest | Firestore Trigger | Service request creation |
| onAcceptServiceRequest | Firestore Trigger | Service request acceptance |
| onCompleteServiceRequest | Firestore Trigger | Service request completion |
| onRequestTimeout | Scheduled Trigger | Daily check |
| sendCustomerNotification | Callable/HTTP Trigger | Various events |
| sendVendorNotification | Callable/HTTP Trigger | Various events |
| sendAdminNotification | Callable/HTTP Trigger | Various events |
| updateVendorRating | Firestore Trigger | Review creation |
| generateDailyAnalytics | Scheduled Trigger | Daily at midnight |
| generateMonthlyReport | Scheduled Trigger | Monthly on 1st |
| calculateDistance | Callable Function | On-demand |
| formatCurrency | Callable Function | On-demand |
| validateServiceRequest | Callable Function | On-demand |

## Environment Configuration

### Required Environment Variables
- `NOTIFICATION_API_KEY`: FCM server key for push notifications
- `ADMIN_EMAIL`: Admin email for critical notifications
- `REQUEST_TIMEOUT_MINUTES`: Timeout duration for service requests
- `CURRENCY_SYMBOL`: Currency symbol for formatting (Rp)

### Function Memory Allocation
- Authentication Functions: 256MB
- Vendor Management Functions: 512MB
- Service Request Functions: 512MB
- Notification Functions: 256MB
- Data Aggregation Functions: 1GB
- Utility Functions: 256MB

### Function Timeout Settings
- Real-time Functions: 60 seconds
- Scheduled Functions: 540 seconds
- Utility Functions: 60 seconds