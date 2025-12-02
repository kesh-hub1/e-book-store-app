# e_book_store_application

An e-commerce Flutter application for digital book distribution.  
Users can browse books from multiple authors, add items to cart, manage wishlists, and proceed with secure checkout.  
Admin functionality provides the ability to add, delete, update and modify book records directly from the app interface.

## Features

### User Features
- Firebase authentication (login, signup, forgot password)
- Browse books by category and genre
- Add to cart
- Add to wishlist
- View product details
- Checkout & payment flow
- Manage personal profile

### Admin Features
- Add new books
- Delete existing books
- Edit / update book information
- Manage catalog inventory

## Tech Stack

| Layer | Technology |
|-------|------------|
| Frontend | Flutter / Dart |
| Backend | Firebase |
| Auth | Firebase Authentication |
| Database | Firestore |
| Storage | Firebase Storage |

---

## Android Studio Setup / Installation Guide

### 1. System Requirements
- Windows, macOS or Linux
- Minimum 8GB RAM recommended
- Latest Flutter SDK installed
- Git installed

### 2. Install Android Studio
Download from official page:  
https://developer.android.com/studio

During installation ensure you install:
- Android SDK
- Android SDK Platform Tools
- Android Virtual Device (AVD)

### 3. Install Flutter SDK
Download from:  
https://docs.flutter.dev/get-started/install

Extract Flutter into a directory such as:

C:\src\flutter

css
Copy code

Add Flutter to PATH environment variable:

**Windows example:**
setx PATH "%PATH%;C:\src\flutter\bin"

shell
Copy code

### 4. Verify installation

flutter doctor

sql
Copy code

Ensure all check marks are green.

### 5. Clone this project

git clone <YOUR_REPO_URL>
cd e_book_store_application

shell
Copy code

### 6. Get packages

flutter pub get

sql
Copy code

### 7. Connect to Firebase

Create Firebase project → Add Android App → download `google-services.json` and place it inside:

android/app/

markdown
Copy code

Enable:
- Authentication
- Firestore Database
- Storage

### 8. Run the application

flutter run

yaml
Copy code

---

## Folder Structure (Recommended)

lib/
models/
screens/
widgets/
services/
admin/
user/