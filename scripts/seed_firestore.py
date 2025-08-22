#!/usr/bin/env python3
"""
AThinC Firestore Seeding Script
This script populates the Firestore database with initial career paths and opportunities.
"""

import json
import firebase_admin
from firebase_admin import credentials, firestore
import os
from datetime import datetime

def seed_firestore():
    """Seed the Firestore database with initial data."""
    
    # Initialize Firebase Admin SDK
    # You can either use a service account key or default credentials
    try:
        # Try to use service account key if available
        if os.path.exists('service-account-key.json'):
            cred = credentials.Certificate('service-account-key.json')
            firebase_admin.initialize_app(cred)
        else:
            # Use default credentials (for local development)
            firebase_admin.initialize_app()
    except Exception as e:
        print(f"❌ Failed to initialize Firebase: {e}")
        print("Please ensure you have proper Firebase credentials set up.")
        return
    
    db = firestore.client()
    
    # Load seed data
    try:
        with open('seed_data.json', 'r') as f:
            seed_data = json.load(f)
    except FileNotFoundError:
        print("❌ seed_data.json not found. Please ensure it exists in the project root.")
        return
    
    print("🌱 Seeding Firestore database...")
    
    # Seed career paths
    career_paths_ref = db.collection('careerPaths')
    for career in seed_data.get('careerPaths', []):
        career_id = career.pop('id', None)
        if career_id:
            career_paths_ref.document(career_id).set(career)
            print(f"✅ Added career path: {career['title']}")
    
    # Seed opportunities
    opportunities_ref = db.collection('opportunities')
    for opportunity in seed_data.get('opportunities', []):
        opportunity_id = opportunity.pop('id', None)
        if opportunity_id:
            # Convert deadline string to timestamp
            if 'deadline' in opportunity:
                deadline_str = opportunity['deadline']
                deadline_date = datetime.strptime(deadline_str, '%Y-%m-%d')
                opportunity['deadline'] = deadline_date
            
            opportunities_ref.document(opportunity_id).set(opportunity)
            print(f"✅ Added opportunity: {opportunity['title']}")
    
    print("✅ Database seeding completed successfully!")
    print(f"📊 Added {len(seed_data.get('careerPaths', []))} career paths")
    print(f"📊 Added {len(seed_data.get('opportunities', []))} opportunities")

if __name__ == "__main__":
    seed_firestore()
