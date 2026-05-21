# ShelfSwap

ShelfSwap is a mobile application designed for students to exchange books and small personal items within their campus community. The app allows users to list items they no longer need, browse items shared by others, and send swap requests in a simple and organized way.

## Project Summary

ShelfSwap aims to make it easier for students to reuse useful items instead of buying new ones. Many students have books, course materials, stationery, small electronics, or dorm items that they no longer use but that could still benefit someone else. ShelfSwap provides a campus based platform where students can share these items and request exchanges safely and conveniently.

Instead of functioning as a full marketplace with payments and shipping, ShelfSwap focuses on local item swapping within a student community. This makes the project realistic, manageable, and suitable for a semester-long course project.

## Team Members

- Bilge Mulhan / Integration & Repository Lead
- Merve Gün / Project Coordinator
- Asmin Aslan / Testing & Quality Assurance Lead
- Alper Kaan Gözübüyük / Learning & Research Lead
- Zeynep Özeren / Presentation & Communication Lead
- Zeynep Pelin Turhan / Documentation & Submission Lead


## Target Audience

- University students
- Campus communities
- Students looking for books, course materials, electronics, or dorm items
- Users who prefer sustainable reuse instead of buying new items


## Main Features

### Authentication

- User sign up with email and password
- User sign in with email and password
- User logout
- Firebase Authentication integration
- Authentication state control with AuthGate
- Logged-out users are directed to the Sign In screen
- Logged-in users are directed to the Main app screen

### Remember Me

- Implemented using SharedPreferences
- Stores only the user's email locally
- Does not store the password for security reasons
- If enabled, the email field is automatically filled on the Sign In screen

### Dark Mode

- Implemented using ThemeProvider and SharedPreferences
- Users can toggle Dark Mode from the Profile screen
- The selected theme preference is saved locally
- The theme is restored when the app restarts

### Listings

- Users can add item listings
- Users can view their own listings
- Users can edit and delete their own listings
- My Listings page includes a working search bar
- Listings are fetched dynamically from Cloud Firestore

### Favorites

- Favorites are stored dynamically in Firestore
- Users can add items to favorites
- Users can remove items from favorites
- Favorites page displays the current user's saved items
- Favorites are no longer hard-coded

### Swap Requests

- Users can send swap requests for other users' items
- Requests are stored in the Firestore `swap_requests` collection
- Requests page includes Incoming and Outgoing tabs
- Incoming requests can be accepted or declined
- Request status updates are saved in Firestore

### Profile

- Displays the logged-in user's information
- Shows dynamic active item information
- Shows dynamic request information
- Includes navigation to My Listings, Requests, Favorites, and Edit Profile
- Includes Dark Mode toggle
- Includes Logout

### Real-Time Data Fetching

- Firestore `.snapshots()` streams are used
- StreamBuilder is used for fetching data in key screens
- Loading, error, empty, and data states are handled
- UI updates automatically when Firestore data changes

---

## Technologies and Packages Used

### Framework and Language

- Flutter
- Dart

### Firebase

- Firebase Core
- Firebase Authentication
- Cloud Firestore

### State Management

- Provider
- ChangeNotifier

### Local Persistence

- SharedPreferences

### UI and Utility Packages

- Google Fonts
- Image Picker
- Cupertino Icons

---

## Flutter Version Requirement

This project was developed and tested with:

- Flutter 3.41.0
- Dart 3.11.4

Recommended requirement:

- Flutter SDK 3.3.0 or higher
- Dart SDK 3.3.0 or higher

---

## Project Structure

```text
lib/
├── models/
│   ├── listing_item.dart
│   └── request_item.dart
│
├── providers/
│   ├── auth_provider.dart
│   ├── listings_provider.dart
│   ├── requests_provider.dart
│   └── theme_provider.dart
│
├── screens/
│   ├── sign_in_screen.dart
│   ├── create_account_screen.dart
│   ├── home_screen.dart
│   ├── main_screen.dart
│   ├── profile_screen.dart
│   ├── my_listings_screen.dart
│   ├── favorites_screen.dart
│   ├── requests_screen.dart
│   ├── item_details_screen.dart
│   ├── add_item_screen.dart
│   └── request_chat_screen.dart
│
├── services/
│   ├── auth_service.dart
│   ├── listings_service.dart
│   └── requests_service.dart
│
├── utils/
│   ├── app_colors.dart
│   ├── app_paddings.dart
│   ├── app_routes.dart
│   └── app_text_styles.dart
│
├── widgets/
│   ├── custom_text_field.dart
│   ├── primary_button.dart
│   ├── listing_card.dart
│   └── request_card.dart
│
├── firebase_options.dart
└── main.dart
```

---

## Firebase Usage

### Firebase Authentication

Firebase Authentication is used for:

- Creating new users
- Signing in users
- Signing out users
- Checking whether a user is logged in or logged out

The app uses an AuthGate in `main.dart`. AuthProvider listens to FirebaseAuth auth state changes. If the user is logged in, MainScreen is shown. If there is no user, SignInScreen is shown.

### Cloud Firestore

Cloud Firestore stores the main dynamic data of the app.

Main collections:

```text
listings
favorites
swap_requests
```

### Listings Collection

The `listings` collection stores item listings created by users.

Example fields:

```text
id
title
description
category
condition
location
imageUrl
userId
createdAt
updatedAt
```

### Favorites Collection

The `favorites` collection stores the favorite items of each user.

Example fields:

```text
userId
listingId
createdAt
```

### Swap Requests Collection

The `swap_requests` collection stores request data between users.

Example fields:

```text
senderId
senderEmail
receiverId
itemId
itemTitle
location
message
status
createdAt
```

---

## Firestore Security Rules

The project includes Firestore security rules in `firestore.rules`.

General security logic:

- Only authenticated users can read listings
- Users can create listings only for themselves
- Users can update or delete only their own listings
- Users can read and manage only their own favorites
- Swap requests can be read by the sender or receiver
- Incoming request status can be updated by the receiver

Before final submission, deploy Firestore rules with:

```bash
firebase deploy --only firestore:rules
```

---

## State Management Approach

The project uses Provider with ChangeNotifier.

Main providers:

```text
AuthProvider
ListingsProvider
RequestsProvider
ThemeProvider
```

### AuthProvider

Responsible for:

- Listening to FirebaseAuth auth state changes
- Managing the current user
- Sign up
- Sign in
- Sign out
- Loading and error states

### ListingsProvider

Responsible for:

- Listing data state
- User listings
- Favorite listing IDs
- Add/remove favorite logic

### RequestsProvider

Responsible for:

- Incoming requests
- Outgoing requests
- Creating swap requests
- Updating request status

### ThemeProvider

Responsible for:

- Dark Mode state
- Saving theme preference with SharedPreferences
- Restoring theme preference when the app starts

---

## Data Fetching

The app uses Firestore streams for real-time fetching.

In important screens, StreamBuilder is used to fetch and display data.

Examples:

- My Listings page uses StreamBuilder to fetch the current user's listings
- Requests page uses StreamBuilder to fetch incoming and outgoing requests

StreamBuilder handles:

- Loading state
- Error state
- Empty state
- Data state

Because Firestore `.snapshots()` returns a stream, the UI updates automatically when data changes in Firestore.

Example:

```dart
StreamBuilder<List<ListingItem>>(
  stream: _listingsService.getUserListings(user.uid),
  builder: (context, snapshot) {
    // loading, error, empty, and data states
  },
)
```

---

## Local Persistence

The project uses SharedPreferences for local persistence.

### Remember Me

Stores:

```text
remember_me
remembered_email
```

Only the email is stored. Passwords are not stored.

### Dark Mode

Stores:

```text
is_dark_mode
```

The selected theme preference is restored when the application restarts.

---

## Installation and Setup

### 1. Clone the Repository

```bash
git clone https://github.com/BilgeMulhan/ShelfSwap-CS310-Project.git
```

### 2. Open the Project Folder

```bash
cd ShelfSwap-CS310-Project
```

### 3. Install Dependencies

```bash
flutter pub get
```

### 4. Firebase Configuration

The project requires Firebase configuration files.

Required files:

```text
lib/firebase_options.dart
firebase.json
firestore.rules
```

If Firebase needs to be configured again, run:

```bash
flutterfire configure
```

Make sure the following Firebase services are enabled in Firebase Console:

- Firebase Authentication
- Cloud Firestore

### 5. Run the Application

For Chrome:

```bash
flutter run -d chrome
```

For an emulator or physical device:

```bash
flutter run
```

---
## Testing Instructions

The final project includes:

- One meaningful unit test
- One meaningful widget test

Run all tests with:

```bash
flutter test
```

Example test coverage:

```text
Unit Test:
The unit test validates RequestItem model behavior, including sender name generation and request time display.

Widget Test:
The widget test validates that RequestCard correctly renders request information, including item title, sender email, location, message, status, and action buttons.
```

---

## Demo Flow

Recommended demo flow:

1. Create an account
2. Sign in
3. Show AuthGate behavior
4. Enable Remember Me
5. Toggle Dark Mode
6. Add a listing
7. Search inside My Listings
8. Add/remove favorite
9. Send a swap request
10. Show Incoming and Outgoing requests
11. Accept or decline request
12. Show dynamic Profile information
13. Logout

---

## Known Limitations

- Images are currently handled as Base64 data URI strings for simpler integration.
- A more scalable production solution would use Firebase Storage and store image download URLs in Firestore.
- The app was developed for a course project and may need further UI polish for production use.
- Request chat functionality is limited.
- Some generated Flutter platform files may change automatically depending on local environment and dependencies.

---


## GitHub Repository

```text
https://github.com/BilgeMulhan/ShelfSwap-CS310-Project
```

---
## Final Demo Video

Demo video link:

```text
https://drive.google.com/file/d/1d6EFnw2GUqK3ODKghwcNH83WRUadGHuF/view?usp=sharing
```

---

## Final Report

The report includes:

- Project title and team information
- Application overview and objectives
- Implemented features
- Screenshots
- Firebase usage
- State management explanation
- Challenges and solutions
- Lessons learned
- Individual contributions
- GitHub repository link
- Demo video link

---

## Individual Contributions

## Bilge Mulhan — Integration & Repository Lead
## Contributions:
•	Firebase integration support 

•	README/report review 

•	GitHub commits and merge conflict resolution 

•	Authentication state control

•	Remember Me/ Dark Mode/ AuthGate and StreamBuilder fetching implementation 

•	Shared styles and responsive layout fixes 

•	UI responsive fixes merge 

•	Dynamic favorites, requests, profile and search implementation 

•	Final unit and widget tests

## Merve Gün — Project Coordinator
## Contributions:
•	Coordinated project planning and task distribution.

•	Supported team communication and organization. 

•	Reviewed and adjusted the app user flow between screens.

•	Supported the planning process of the project’s design and features.

•	Refactored the application's core architecture by extracting reusable UI components (EmptyStateWidget, CustomLoading) and centralizing validation logic.

•	Implemented robust error handling mechanisms across backend services and enhanced null-safety in data models.

•	Executed comprehensive code formatting and structural health checks across the entire codebase.

## Asmin Aslan — Testing & Quality Assurance Lead
## Contributions:
•	Quality assurance review 

•	Add Firebase Authentication with AuthService and AuthProvider 

•	Add Firebase setup and Provider integration

•	Supported the planning process of the project’s design and features.


## Alper Kaan Gözübüyük — Learning & Research Lead
## Contributions: - 


## Zeynep Özeren — Presentation & Communication Lead
## Contributions:
•	Sign in screen UI and validation 

•	Create account screen UI and validation 

•	Placeholder image fixes 

•	Network image support for macOS 

•	Dummy data update with network images 

•	Item detail page adaptive fix 

•	Home screen and add item connection with Firestore 

•	My Listings page fix and home screen loading fix 

•	Profile and requests pages fixed 

•	Final Demo Video preparation

## Zeynep Pelin Turhan — Documentation & Submission Lead
## Contributions:
•	Requests connected to Firebase 

•	Replace requests with Firebase and implement real request handling 

•	Profile editing with Firebase 

•	Save/load bio and name handling 

•	Fix profile screen bottom navigation, make email read-only, fix logout

•	Demo video preparation

---

## Future Improvements

Possible future improvements:

- Firebase Storage integration for image uploads
- More advanced request chat functionality
- Push notifications for new requests
- Advanced item filtering
- User profile images
- Better responsive UI
- More detailed automated test coverage
- Admin/moderation features

---

