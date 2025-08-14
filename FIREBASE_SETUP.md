# Firebase Setup Guide

This guide will help you set up Firebase Firestore for your Todo app.

## Prerequisites

1. A Google account
2. Flutter SDK installed
3. Firebase CLI installed (optional but recommended)

## Step 1: Create a Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click "Create a project" or "Add project"
3. Enter a project name (e.g., "todo25-app")
4. Choose whether to enable Google Analytics (optional)
5. Click "Create project"

## Step 2: Enable Firestore Database

1. In your Firebase project console, click on "Firestore Database" in the left sidebar
2. Click "Create database"
3. Choose "Start in test mode" for development (you can change security rules later)
4. Select a location for your database (choose the closest to your users)
5. Click "Done"

## Step 3: Get Firebase Configuration

### For Web:
1. In Firebase console, click the gear icon next to "Project Overview"
2. Select "Project settings"
3. Scroll down to "Your apps" section
4. Click the web icon (</>) to add a web app
5. Register your app with a nickname
6. Copy the configuration object

### For Android:
1. In Firebase console, click the gear icon next to "Project Overview"
2. Select "Project settings"
3. Scroll down to "Your apps" section
4. Click the Android icon to add an Android app
5. Enter your package name (e.g., `com.example.todo25`)
6. Download the `google-services.json` file and place it in `android/app/`

### For iOS:
1. In Firebase console, click the gear icon next to "Project Overview"
2. Select "Project settings"
3. Scroll down to "Your apps" section
4. Click the iOS icon to add an iOS app
5. Enter your bundle ID (e.g., `com.example.todo25`)
6. Download the `GoogleService-Info.plist` file and place it in `ios/Runner/`

## Step 4: Update Firebase Configuration

1. Open `lib/firebase_options.dart`
2. Replace the placeholder values with your actual Firebase configuration:

```dart
static const FirebaseOptions web = FirebaseOptions(
  apiKey: 'your-actual-api-key',
  appId: 'your-actual-app-id',
  messagingSenderId: 'your-actual-sender-id',
  projectId: 'your-actual-project-id',
  authDomain: 'your-actual-project-id.firebaseapp.com',
  storageBucket: 'your-actual-project-id.appspot.com',
);
```

## Step 5: Install Dependencies

Run the following command to install Firebase dependencies:

```bash
flutter pub get
```

## Step 6: Test the App

1. Run your app: `flutter run`
2. The app should now connect to Firebase Firestore
3. Any tasks you add, edit, or delete will be stored in the cloud

## Security Rules (Optional)

For production, you should update your Firestore security rules. In the Firebase console:

1. Go to Firestore Database
2. Click on "Rules" tab
3. Update the rules to something like:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /tasks/{taskId} {
      allow read, write: if true; // For development only
    }
  }
}
```

For production, implement proper authentication and authorization rules.

## Troubleshooting

- Make sure all Firebase configuration values are correct
- Check that the dependencies are properly installed
- Verify that your Firebase project has Firestore enabled
- Check the console for any error messages

## Data Structure

The app stores tasks in a `tasks` collection with the following structure:

```json
{
  "title": "Task Title",
  "sub_title": "Task Description", 
  "is_completed": false,
  "created_at": "2024-01-01T00:00:00.000Z"
}
```

Each document in the collection represents a single task.
