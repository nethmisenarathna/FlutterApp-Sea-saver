# 🌊 Sea Saver - User Manual

## Table of Contents
1. [Introduction](#introduction)
2. [Getting Started](#getting-started)
3. [App Features](#app-features)
4. [Screen Guide](#screen-guide)
5. [Watch Interface](#watch-interface)
6. [Developer Guide](#developer-guide)
7. [Troubleshooting](#troubleshooting)
8. [FAQ](#faq)

---

## Introduction

**Sea Saver** is a Flutter-based mobile and watch application designed to promote ocean conservation through gamified activities. Users can track cleanup activities, report pollution, learn about marine life, and compete with others in environmental challenges.

### Key Features
- 🏆 **Gamified Conservation**: Earn eco points and badges for environmental activities
- 📊 **Activity Tracking**: Log beach cleanups, pollution reports, and educational activities
- 🌍 **Community Features**: Join cleanup events and compete on leaderboards
- 📚 **Marine Education**: Learn about sea turtles, coral reefs, and ocean pollution
- ⌚ **Watch Support**: Responsive design works on smartwatches and mobile devices
- 🎨 **Ocean Theme**: Beautiful blue gradient design with animated sea creatures

---

## Getting Started

### System Requirements
- **Mobile**: Android 5.0+ or iOS 11+
- **Watch**: Wear OS 2.0+ or watchOS 6.0+
- **Web**: Chrome, Safari, Firefox, Edge (latest versions)
- **Desktop**: Windows 10+, macOS 10.14+, Linux

### Installation

#### Mobile/Web Version
1. The app runs on Flutter web at `http://localhost:port` when developed locally
2. Can be deployed to web hosting or app stores
3. No installation required for web version

#### Watch Version
1. App automatically detects screen size
2. For screens < 250px width, watch interface activates
3. Test by resizing browser window or using device emulation

### First Launch
1. **Splash Screen**: Welcome animation with "Sea Saver 🌊" branding
2. **Onboarding**: Three-screen tutorial covering:
   - Ocean pollution reporting
   - Marine life protection
   - Eco-challenges participation
3. **Get Started**: Tap to enter the main app

---

## App Features

### 🌟 Core Features

#### Eco Points System
- **Earn Points**: Complete activities to gain eco points
- **Point Values**:
  - Beach cleanup: 50-100 points
  - Pollution report: 25-50 points
  - Challenge completion: 10-200 points
  - Educational activity: 10-25 points

#### Badge System
- **Achievement Levels**: Common, Uncommon, Rare, Epic, Legendary
- **Badge Categories**:
  - **First Cleanup**: Complete your first beach cleanup
  - **Pollution Reporter**: Report 10+ pollution incidents
  - **Ocean Guardian**: Reach 1000+ eco points
  - **Marine Educator**: Share marine knowledge
  - **Sea Master**: Complete 100+ activities

#### Activity Tracking
- **Cleanups**: Log beach, park, and waterway cleanups
- **Reports**: Submit pollution incident reports
- **Education**: Track learning activities and facts shared
- **Community**: Participate in group events

---

## Screen Guide

### 🏠 Dashboard Screen
**Purpose**: Main hub showing your progress and recent activities

#### Elements:
- **Header**: "Dashboard 🌊" with current eco points display
- **Quick Stats Cards**: 
  - Cleanups count with cleaning icon
  - Reports count with report icon  
  - Badges count with badge icon
- **Recent Activity Feed**:
  - Beach cleanup activities
  - Pollution reports submitted
  - Marine facts learned
  - Achievements earned
- **Quick Actions Panel**:
  - "Log Cleanup" button
  - "Report Issue" button

#### How to Use:
1. View your current eco points in the top-right corner
2. Check quick stats to see your progress at a glance
3. Scroll through recent activities to review your contributions
4. Use quick action buttons for common tasks

### 🐠 Explore Screen
**Purpose**: Learn about marine life and participate in challenges

#### Sections:
1. **Marine Facts**:
   - **Sea Turtles**: 100+ million years old, threatened by plastic
   - **Coral Reefs**: Support 25% of marine species, climate sensitive
   - **Jellyfish**: 95% water, some species are immortal
   - **Ocean Pollution**: 8 million tons of plastic yearly

2. **Active Challenges**:
   - **Beach Cleanup Hero**: Join 5 cleanup events (60% complete)
   - **Pollution Reporter**: Report 10 incidents (30% complete)
   - **Marine Educator**: Share 5 facts (80% complete)

#### How to Use:
1. Tap "Marine Facts" tab to learn about ocean life
2. Read educational content about different species
3. Switch to "Challenges" to see active competitions
4. Track progress bars to see challenge completion status
5. Earn rewards by completing challenges

### 🗺️ Map Screen
**Purpose**: View pollution reports and find cleanup events

#### Features:
- **Interactive Map**: Shows pollution incidents and cleanup locations
- **Report Markers**: Different colors for pollution severity levels
- **Event Listings**: Community cleanup events with participant counts

#### Tabs:
1. **Reports Tab**:
   - Pollution incident reports
   - Severity levels: Critical, High, Medium, Low
   - Status tracking: Active, Investigating, Resolved
   - Reporter information and timestamps

2. **Events Tab**:
   - Upcoming cleanup events
   - Event details: date, time, location
   - Participant counts and organizer information
   - "Join" buttons to register for events

#### How to Use:
1. View the map to see pollution hotspots and cleanup locations
2. Switch between "Reports" and "Events" tabs
3. Tap on map markers to see detailed information
4. Join cleanup events by tapping "Join" button
5. Report new pollution by using quick action buttons

### 🏆 Leaderboard Screen
**Purpose**: Compare your progress with other ocean heroes

#### Tabs:
1. **Global Leaderboard**:
   - Worldwide rankings by eco points
   - User levels: Ocean Rookie, Sea Saver, Marine Helper, etc.
   - Your current rank displayed prominently

2. **Local Leaderboard**:
   - Rankings in your geographic area
   - Local cleanup participation
   - Community involvement metrics

3. **Badges Tab**:
   - Achievement showcase
   - Badge rarity levels with color coding
   - Earned vs. locked badge status
   - Progress tracking for unlockable badges

#### How to Use:
1. Check your global and local rankings
2. See how many points you need to advance
3. View other users' achievements for inspiration
4. Track badge collection progress
5. Set goals based on leaderboard positions

### 👤 Profile Screen
**Purpose**: Manage your account and view personal statistics

#### Sections:
1. **Profile Header**:
   - Avatar display
   - Username and level
   - Total eco points earned
   - Member since date

2. **Statistics Panel**:
   - Cleanups completed
   - Reports submitted  
   - Badges earned
   - Total hours contributed

3. **Recent Badges**:
   - Latest 3 badges earned
   - Badge names and descriptions
   - Earning timestamps

4. **Settings Menu**:
   - Edit Profile
   - Notification Settings
   - Privacy Settings
   - Help & Support
   - About
   - Sign Out

#### How to Use:
1. View your profile statistics and achievements
2. Update profile information through "Edit Profile"
3. Adjust notification preferences
4. Access help and support resources
5. Manage privacy and account settings

---

## Watch Interface

### ⌚ Watch-Specific Features

The Sea Saver app automatically adapts to smartwatch screens (< 250px width) with a simplified, touch-optimized interface.

#### Watch Navigation
- **4 Main Screens**: Dashboard, Stats, Quick Actions, Profile
- **Circular Navigation**: Touch-friendly circular buttons at bottom
- **Visual Feedback**: Active screen highlighted in cyan

#### Watch Screens:

1. **Dashboard**:
   - Centered eco points circle (120px diameter)
   - Quick stats row: Cleanups, Reports, Badges
   - Navigation dots at bottom

2. **Stats**:
   - Weekly progress cards
   - Total hours contributed
   - Points earned this period
   - Current ranking

3. **Quick Actions**:
   - Large action buttons for:
     - Log Cleanup
     - Report Issue  
     - Check In Location
   - One-tap functionality with confirmation dialogs

4. **Profile**:
   - Circular avatar (60px)
   - User level and name
   - Recent badges row
   - Basic profile information

#### Watch Interaction Tips:
- **Tap**: Single tap to activate buttons and navigate
- **Scroll**: Vertical scroll on longer content
- **Navigate**: Use bottom circular buttons to switch screens
- **Confirm**: Action dialogs appear for confirmations

---

## Developer Guide

### 🛠️ Technical Specifications

#### Architecture:
- **Framework**: Flutter 3.8.1+
- **Language**: Dart
- **State Management**: StatefulWidget
- **Navigation**: Named routes with MaterialApp
- **Responsive Design**: LayoutBuilder with breakpoints

#### Key Dependencies:
```yaml
dependencies:
  flutter:
    sdk: flutter
  lottie: ^3.1.0          # Animations
  cupertino_icons: ^1.0.8 # iOS-style icons
```

#### File Structure:
```
lib/
├── main.dart                    # App entry point
├── screens/
│   ├── splash_screen.dart       # Welcome screen
│   ├── onboarding_screen.dart   # Tutorial screens
│   ├── home_screen.dart         # Main mobile interface
│   ├── watch_home_screen.dart   # Watch-optimized interface
│   ├── dashboard_screen.dart    # Dashboard functionality
│   ├── explore_screen.dart      # Learning and challenges
│   ├── map_screen.dart          # Map and events
│   ├── leaderboard_screen.dart  # Rankings and badges
│   └── profile_screen.dart      # User profile
└── assets/
    └── fish.json               # Lottie animation file
```

### 🚀 Building and Deployment

#### Commands:
```bash
# Install dependencies
flutter pub get

# Run on different platforms
flutter run -d chrome          # Web browser
flutter run -d emulator-5554   # Android emulator
flutter run -d windows         # Windows desktop

# Build releases
flutter build apk              # Android APK
flutter build web              # Web deployment
flutter build windows          # Windows executable
```

#### NDK Configuration:
```gradle
android {
    ndkVersion = "26.3.11579264"  # Use your NDK version
}
```

### 📱 Responsive Design Implementation

The app uses `LayoutBuilder` to detect screen size and switch between mobile and watch interfaces:

```dart
class ResponsiveHome extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 250) {
          return const WatchHomeScreen();  // Watch interface
        }
        return const HomeScreen();         // Mobile interface
      },
    );
  }
}
```

---

## Troubleshooting

### Common Issues and Solutions

#### 1. **App Won't Start**
**Problem**: White screen or error on launch
**Solutions**:
- Run `flutter clean` then `flutter pub get`
- Check Flutter doctor: `flutter doctor`
- Ensure proper NDK version in build.gradle.kts

#### 2. **Missing Assets**
**Problem**: Animation files not loading
**Solutions**:
- Verify assets listed in pubspec.yaml
- Check file paths are correct
- Ensure assets folder exists with fish.json

#### 3. **Android Build Fails**
**Problem**: NDK or Gradle errors
**Solutions**:
- Update NDK version in android/app/build.gradle.kts
- Run `flutter clean` before rebuilding
- Check Android SDK installation

#### 4. **Watch Interface Not Showing**
**Problem**: Mobile interface on small screens
**Solutions**:
- Resize browser window to < 250px width
- Use Chrome DevTools device emulation
- Check ResponsiveHome widget implementation

#### 5. **Performance Issues**
**Problem**: Slow animations or scrolling
**Solutions**:
- Run in release mode: `flutter run --release`
- Check for memory leaks in animations
- Optimize image and animation assets

### Debug Commands:
```bash
flutter doctor                  # Check Flutter installation
flutter analyze                # Code analysis
flutter test                   # Run tests
flutter logs                   # View runtime logs
```

---

## FAQ

### General Questions

**Q: What is Sea Saver?**
A: Sea Saver is a gamified ocean conservation app that helps users track environmental activities, learn about marine life, and connect with the conservation community.

**Q: How do I earn eco points?**
A: Earn points by logging beach cleanups (50-100 points), reporting pollution (25-50 points), completing challenges (10-200 points), and educational activities (10-25 points).

**Q: Can I use this app on my smartwatch?**
A: Yes! The app automatically adapts to watch screens under 250px width, providing a simplified touch-optimized interface.

**Q: Is my data saved?**
A: Currently, the app uses local storage. Data persists during the session but may reset when the app is restarted.

### Technical Questions

**Q: What platforms are supported?**
A: Sea Saver runs on Android, iOS, Web browsers, Windows, macOS, and Linux. Watch interface works on any platform with small screen sizes.

**Q: How do I report a bug?**
A: Use the "Help & Support" option in the Profile screen settings menu to access support resources.

**Q: Can I contribute to development?**
A: The app is built with Flutter and uses standard web technologies. Check the developer guide for technical specifications.

**Q: Why isn't the map interactive?**
A: The current version shows a demo map. Future versions will include full GPS integration and real-time pollution tracking.

### Feature Questions

**Q: How are badges earned?**
A: Badges are automatically awarded when you reach specific milestones. Check the Leaderboard > Badges tab to see available achievements.

**Q: Can I create my own cleanup events?**
A: Currently, you can join existing events shown in the Map screen. Event creation features are planned for future updates.

**Q: How accurate is the leaderboard?**
A: The leaderboard shows demo data for demonstration purposes. A production version would connect to a real database.

**Q: What marine life information is included?**
A: The Explore screen covers sea turtles, coral reefs, jellyfish, and ocean pollution with educational facts and conservation tips.

---

## Version Information

- **App Version**: 1.0.0
- **Flutter Version**: 3.8.1+
- **Last Updated**: September 2025
- **Platform Support**: Android, iOS, Web, Desktop, Watch

## Support

For additional support or questions:
- Check the in-app Help & Support section
- Review this user manual
- Run `flutter doctor` for technical issues
- Ensure proper NDK version configuration for Android builds

---

*Thank you for using Sea Saver to help protect our oceans! 🌊🐢🌍*