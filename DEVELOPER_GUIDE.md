# 🛠️ Sea Saver - Developer Quick Reference

## Project Setup

### Prerequisites
- Flutter SDK 3.8.1+
- Android Studio with Android SDK
- NDK version 26.3.11579264
- Chrome browser for web testing

### Quick Start
```bash
# Clone and setup
cd c:\Users\USER\my_first_app
flutter pub get

# Run on different platforms
flutter run -d chrome          # Web (recommended)
flutter run -d emulator-5554   # Android emulator
flutter run -d windows         # Desktop

# Build for production
flutter build web
flutter build apk
```

## Architecture Overview

### File Structure
```
lib/
├── main.dart                    # Entry point + ResponsiveHome
├── screens/
│   ├── splash_screen.dart       # Animated welcome (3s timer)
│   ├── onboarding_screen.dart   # 3-page tutorial
│   ├── home_screen.dart         # Mobile: 5-tab navigation
│   ├── watch_home_screen.dart   # Watch: 4-screen circular nav
│   ├── dashboard_screen.dart    # Stats, activities, quick actions
│   ├── explore_screen.dart      # Marine education + challenges
│   ├── map_screen.dart          # Pollution reports + events
│   ├── leaderboard_screen.dart  # Rankings + badges
│   └── profile_screen.dart      # User info + settings
assets/
└── fish.json                   # Lottie animation
```

### Navigation Routes
```dart
routes: {
  '/': (context) => const SplashScreen(),
  '/onboarding': (context) => const OnboardingScreen(), 
  '/home': (context) => const ResponsiveHome(),
  '/watch': (context) => const WatchHomeScreen(),
}
```

## Responsive Design Logic

### Screen Detection
```dart
// In ResponsiveHome widget
if (constraints.maxWidth < 250) {
  return const WatchHomeScreen();  // Watch UI
}
return const HomeScreen();         // Mobile UI
```

### Breakpoints
- **< 250px**: Watch interface (circular navigation, simplified UI)
- **≥ 250px**: Mobile interface (bottom navigation, full features)

## Key Components

### Mobile Interface (HomeScreen)
- **Bottom Navigation**: 5 tabs (Dashboard, Explore, Map, Leaderboard, Profile)
- **Floating Animations**: Animated sea creatures (jellyfish, fish, turtle, seaweed)
- **Navigation**: `BottomNavigationBar` with ocean-themed styling

### Watch Interface (WatchHomeScreen)
- **Circular Navigation**: 4 screens with dot indicators
- **Compact Layouts**: Essential information only
- **Touch Optimization**: Large buttons, minimal text

### Common UI Elements
```dart
// Ocean gradient background
decoration: BoxDecoration(
  gradient: LinearGradient(
    colors: [Color(0xFF03045E), Color(0xFF0077B6), Color(0xFF00B4D8)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  ),
)

// Glassmorphism cards
Container(
  decoration: BoxDecoration(
    color: Colors.white.withOpacity(0.1),
    borderRadius: BorderRadius.circular(16),
    border: Border.all(color: Colors.white24),
  ),
)
```

## Data Models (Mock Data)

### User Profile
```dart
final userProfile = {
  'name': 'Ocean Hero',
  'level': 'Ocean Rookie', 
  'totalPoints': 1250,
  'stats': {
    'cleanups': 12,
    'reports': 8, 
    'badges': 5,
    'hours': 24,
  }
};
```

### Activity Types
- **Beach Cleanup**: 50-100 points
- **Pollution Report**: 25-50 points  
- **Challenge Complete**: 10-200 points
- **Education**: 10-25 points

### Badge System
```dart
enum BadgeRarity { Common, Uncommon, Rare, Epic, Legendary }

final badges = [
  {'name': 'First Cleanup', 'rarity': 'Common'},
  {'name': 'Ocean Guardian', 'rarity': 'Rare'},
  {'name': 'Sea Master', 'rarity': 'Legendary'},
];
```

## Testing

### Device Testing
```bash
# List available devices
flutter devices

# Test responsive breakpoints
flutter run -d chrome
# Then: F12 > Toggle device toolbar > Custom size (240x240)

# Test on Android emulator  
flutter run -d emulator-5554
```

### Common Test Scenarios
1. **Responsive Design**: Resize browser < 250px width
2. **Navigation**: Test all bottom nav tabs (mobile) / circular nav (watch)
3. **Animations**: Verify floating creatures and Lottie animations
4. **Dialogs**: Test quick action buttons trigger dialogs
5. **Data Display**: Check all screens show mock data correctly

## Troubleshooting

### Build Issues
```bash
# Clean and rebuild
flutter clean
flutter pub get
flutter run

# Check Flutter installation
flutter doctor

# Fix Android NDK (if needed)
# Update android/app/build.gradle.kts:
# ndkVersion = "26.3.11579264"
```

### Common Fixes
- **White screen**: Check asset paths in pubspec.yaml
- **Animation not loading**: Verify fish.json in assets folder
- **Android build fails**: Update NDK version
- **Watch UI not showing**: Resize browser window

## Color Palette

```dart
// Primary ocean theme
Color(0xFF03045E)  // Dark navy
Color(0xFF0077B6)  // Ocean blue  
Color(0xFF00B4D8)  // Light blue
Color(0xFF00F5FF)  // Cyan (accents)

// Status colors
Color(0xFF4ECDC4)  // Success/teal
Color(0xFFFF6B6B)  // Error/coral
Color(0xFFFFD60A)  // Warning/gold
Color(0xFF9D4EDD)  // Info/purple
```

## Performance Tips

1. **Animations**: Use `AnimationController` dispose properly
2. **Images**: Optimize asset sizes, use appropriate formats
3. **Lists**: Use `ListView.builder` for long lists
4. **Memory**: Dispose controllers in `dispose()` method
5. **Build**: Use `const` constructors where possible

## Deployment Checklist

- [ ] Update version in pubspec.yaml
- [ ] Test on multiple screen sizes
- [ ] Verify all animations work
- [ ] Test navigation between all screens  
- [ ] Check responsive breakpoints
- [ ] Validate build on target platforms
- [ ] Update documentation

## Future Enhancements

### Planned Features
- Real GPS integration for map
- Backend API for user data persistence  
- Real-time pollution reporting
- Social features and user messaging
- Push notifications for events
- Offline mode support
- Multi-language support

### Technical Improvements
- State management (Provider/Bloc)
- Unit and integration tests
- CI/CD pipeline setup
- Performance monitoring
- Accessibility improvements
- Dark mode support

---

*Quick Reference v1.0 - September 2025*