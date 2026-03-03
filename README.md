## 📱 Download APK (Android App)

Download the latest release of the CommUnity app here:

👉 [Download APK from Releases](https://github.com/MohamedThanish/CommUnity-Embracing-Civic-Sense/releases/latest)
# comunity-Embracing Civic Sense

A  Flutter project.

## Getting Started
CommUnity: Embracing CivicSense 🛡️📍
CommUnity is a decentralized, real-time civic management platform built with the Flutter framework and Firebase backend. It serves as a digital bridge between citizens and local authorities, ensuring that civic issues—such as broken infrastructure, waste management, and utility failures—are addressed efficiently through a localized Pincode Lockdown Matching system.

🚀 Core Features
🏛️ Admin Authority Suite
Pincode Lockdown Matching: Administrators only receive reports specifically tagged to their registered 6-digit area pincode, eliminating cross-district noise.

GPS Direct Navigation: Features a one-tap redirect to Google Maps, allowing field officers to navigate directly to incident coordinates without manual searching.

Dynamic Status Management: Admins can manage the lifecycle of an issue, updating status markers from "Unsolved" to "In Progress" or "Solved".

Resolution Estimates: Admins provide real-time updates and resolution time estimates visible to the reporting user.

👤 Citizen Portal
Geo-Tagged Reporting: Users can capture and upload photos of civic issues, which are automatically tagged with GPS coordinates.

Hero Radar (Map Interface): A real-time map displays local issues using color-coded markers (Red for Unsolved, Green for Solved).

Report History: A dedicated dashboard for users to track past submissions and monitor live feedback from authorities.

Empty State UI: Features a professional "Everything looks Clean!" screen when no pending issues are present in an area.

🛠️ Technical Stack
Frontend: Flutter & Dart - Single codebase for high-performance cross-platform deployment.

Database: Cloud Firestore - Utilizes composite indexing for high-speed regional queries.

Authentication: Firebase Auth - Secure role-based access for Citizens and Admins.

Media Storage: Cloudinary - Reliable hosting for all user-submitted media.

Geospatial Services: Geolocator and Flutter Map with OpenStreetMap for accurate regional tracking.

📝 Setup & Installation
Clone the Repository:
git clone https://github.com/MohamedThanish/CommUnity-Embracing-Civic-Sense.git


Install Dependencies:
flutter pub get

Run the Project:
flutter run

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
