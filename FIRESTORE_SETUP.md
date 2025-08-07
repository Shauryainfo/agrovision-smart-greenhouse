# Firestore Database Setup Guide

## Current Issue
The app is trying to connect to Firestore but the database doesn't exist yet. You need to create the Firestore database in your Firebase project.

## Steps to Create Firestore Database

### 1. Go to Firebase Console
1. Open [Firebase Console](https://console.firebase.google.com/)
2. Select your project: `greenhousesmartech-9bb33`

### 2. Create Firestore Database
1. In the left sidebar, click on **"Firestore Database"**
2. Click **"Create database"**
3. Choose **"Start in test mode"** (for development)
4. Select a location (choose the closest to your users)
5. Click **"Done"**

### 3. Set Up Security Rules (Optional)
After creating the database, you can set up security rules:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Allow read/write access to all users under any document
    match /{document=**} {
      allow read, write: if true;
    }
  }
}
```

### 4. Test the Connection
Once the database is created, the app should automatically connect and start working.

## Database Structure
The app will create the following collections:

- `greenhouses` - Contains greenhouse data
- `users` - User profiles (if implemented)
- `analytics` - Analytics data (if implemented)

## Troubleshooting

### If you still see connection errors:
1. Make sure you're using the correct Firebase project
2. Check that the database was created successfully
3. Verify the security rules allow read/write access
4. Restart the app after creating the database

### For Production:
1. Set up proper authentication
2. Configure security rules to restrict access
3. Enable backup and monitoring

## Next Steps
After creating the database:
1. The app will automatically initialize with default greenhouses
2. You can add, edit, and manage greenhouses through the app
3. All data will be stored in Firestore and sync across devices 