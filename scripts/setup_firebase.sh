#!/bin/bash

# AThinC Firebase Setup Script
# This script helps set up Firebase for the AThinC Flutter app

set -e

echo "🚀 Setting up Firebase for AThinC..."

# Check if Firebase CLI is installed
if ! command -v firebase &> /dev/null; then
    echo "❌ Firebase CLI not found. Installing..."
    npm install -g firebase-tools
fi

# Check if FlutterFire CLI is installed
if ! command -v dartfire &> /dev/null; then
    echo "❌ FlutterFire CLI not found. Installing..."
    dart pub global activate flutterfire_cli
fi

echo "✅ Firebase tools are ready"

# Login to Firebase
echo "🔐 Logging into Firebase..."
firebase login

# Initialize Firebase project
echo "📁 Initializing Firebase project..."
firebase init firestore
firebase init hosting
firebase init storage

# Configure FlutterFire
echo "📱 Configuring FlutterFire..."
dartfire configure

# Deploy Firestore rules and indexes
echo "📋 Deploying Firestore rules and indexes..."
firebase deploy --only firestore:rules,firestore:indexes

# Seed the database
echo "🌱 Seeding database with initial data..."
echo "Please run the following command to seed your database:"
echo "firebase firestore:import seed_data.json"

echo "✅ Firebase setup complete!"
echo ""
echo "📝 Next steps:"
echo "1. Update your app's firebase_options.dart with the generated configuration"
echo "2. Run 'firebase firestore:import seed_data.json' to populate the database"
echo "3. Test the app with 'flutter run'"
echo ""
echo "🔧 For local development, run:"
echo "firebase emulators:start"
