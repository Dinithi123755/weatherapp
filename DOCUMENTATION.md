# WeatherHub - Mobile Weather Application

## 📱 Project Overview

WeatherHub is a comprehensive mobile weather application developed using **Flutter** with **MVVM (Model-View-ViewModel) Architecture**. The application integrates with the **OpenWeatherMap API** to provide real-time weather data, forecasts, and intelligent alert management.

### Key Features

1. **Location-Based Weather Search** - Get weather for any city using name-based or GPS location search
2. **5-Day Weather Forecast** - Detailed hourly and daily forecasts with temperature charts
3. **Favorite Cities Management** - Save and manage favorite cities for quick access
4. **Smart Weather Alerts** - Create custom alerts for temperature, rainfall, wind speed, and UV index
5. **Regional Filtering** - Filter forecasts by region and date ranges
6. **Advanced Caching** - Local data persistence for offline access
7. **Material Design UI** - Modern, user-friendly interface with smooth animations

---

## 🏗️ Architecture & Design

### MVVM Pattern Implementation

```
lib/
├── features/
│   ├── weather/
│   │   ├── models/          (Data models)
│   │   ├── viewmodels/      (Business logic)
│   │   ├── views/           (UI screens)
│   │   └── services/        (Weather API integration)
│   ├── forecast/
│   │   ├── models/
│   │   ├── viewmodels/
│   │   └── views/
│   ├── favorites/
│   │   ├── models/
│   │   ├── viewmodels/
│   │   └── views/
│   └── alerts/
│       ├── models/
│       ├── viewmodels/
│       └── views/
├── core/
│   ├── models/              (Shared models)
│   ├── services/            (Core services)
│   └── providers/           (Provider setup)
└── utils/
    ├── constants/           (App constants)
    └── theme/              (App theming)
```

### State Management: Provider

The application uses **Provider** for state management with the following ViewModels:

- **WeatherViewModel** - Manages current weather data and API calls
- **ForecastViewModel** - Handles 5-day forecast data and filtering
- **FavoritesViewModel** - Manages favorite cities (CRUD operations)
- **AlertsViewModel** - Manages weather alerts and trigger logic

---

## 🔧 Technologies & Libraries

### Core Dependencies

| Library | Version | Purpose |
|---------|---------|---------|
| **provider** | ^6.4.1 | State management |
| **dio** | ^5.4.3 | HTTP client for API requests |
| **hive** | ^2.2.3 | Local database for caching |
| **hive_flutter** | ^1.1.0 | Flutter integration for Hive |
| **lottie** | ^2.7.0 | Animations |
| **syncfusion_flutter_charts** | ^25.1.35 | Charts and data visualization |
| **geolocator** | ^9.0.2 | GPS location services |
| **flutter_local_notifications** | ^15.1.1 | Push notifications |
| **intl** | ^0.19.0 | Date/time formatting |
| **font_awesome_flutter** | ^10.7.0 | Icon library |
| **uuid** | ^4.0.0 | UUID generation |

---

## 📡 API Integration

### OpenWeatherMap API

**Base URL:** `https://api.openweathermap.org/data/2.5`
**API Key:** `1add6dc949ef7e69840da6bc87f10d44`

#### Endpoints Used

1. **Current Weather**
   - Endpoint: `/weather`
   - Parameters: city name or coordinates (lat/lon)
   - Returns: Current weather data with temperature, humidity, wind speed, etc.

2. **5-Day Forecast**
   - Endpoint: `/forecast`
   - Parameters: city name or coordinates
   - Returns: 5-day hourly forecast data

3. **Geocoding**
   - Base URL: `https://api.openweathermap.org/geo/1.0`
   - Endpoint: `/direct` - Convert city name to coordinates
   - Endpoint: `/reverse` - Convert coordinates to city name

### API Response Models

```dart
WeatherData {
  cityName, country, latitude, longitude,
  temperature, feelsLike, humidity, pressure,
  windSpeed, description, main, icon,
  dateTime, visibility, cloudiness, uvIndex
}

ForecastData {
  cityName, country,
  forecastItems: [ForecastItem]
}

ForecastItem {
  dateTime, temperature, tempMin, tempMax,
  humidity, windSpeed, description, main, icon,
  rainProbability
}
```

---

## 📊 Features Detailed

### 1. Location-Based Weather Search
- **Search by City Name:** Type any city and get real-time weather
- **GPS Integration:** Auto-detect current location
- **Reverse Geocoding:** Convert GPS coordinates to city name
- **Multiple Results:** See suggestions when searching

### 2. 5-Day Forecast
- **Hourly Details:** Temperature, wind, humidity for each 3-hour interval
- **Daily Summary:** Min/Max temperatures, description, rainfall probability
- **Charts:** Temperature trend visualization using Syncfusion Charts
- **Date Filtering:** Filter forecast by specific date ranges

### 3. Favorite Cities
- **Quick Access:** Add/remove cities to favorites
- **Persistent Storage:** Favorites saved locally using Hive
- **Sort Options:** Sort by name or date added
- **Direct Navigation:** Tap favorite to load its weather instantly

### 4. Weather Alerts
- **Alert Types:**
  - Temperature alerts (high/low temperature)
  - Rainfall alerts (precipitation threshold)
  - Wind speed alerts (strong winds)
  - UV Index alerts (high UV exposure)
- **Smart Triggering:** Automatic notifications when conditions met
- **Toggle Active/Inactive:** Pause alerts without deleting
- **Local Notifications:** Push notifications for triggered alerts

### 5. Regional Filtering
- **Date Range Filter:** View forecast for specific dates
- **City-Based Alerts:** Set alerts for different cities
- **Grouped Forecast:** Organized by date for easy reading

---

## 💾 Local Storage & Caching

### Hive Database

**Collections:**
1. **favorites** - Saved favorite cities
2. **alerts** - Weather alerts configuration
3. **weather_cache** - Cached weather data
4. **forecast_cache** - Cached forecast data

**Cache Strategy:**
- Weather data: 30 minutes validity
- Forecast data: 1 hour validity
- Automatic cache expiration and cleanup

---

## 🎨 UI/UX Design

### Material Design Guidelines
- **Primary Color:** #1E88E5 (Blue)
- **Secondary Color:** #FF6F00 (Orange)
- **Error Color:** #D32F2F (Red)

### Screens (5+)
1. **Home Screen** - Current weather & search
2. **Forecast Screen** - 5-day forecast with charts
3. **Favorites Screen** - Saved cities list
4. **Alerts Screen** - Weather alerts management
5. **Search Screen** - Advanced city search

### UI Features
- **Material Cards:** Modern card-based design
- **Smooth Animations:** Lottie loading animations
- **Icons:** FontAwesome & Material icons
- **Responsive Layout:** Works on all screen sizes
- **Dark-friendly:** Accessible color contrasts

---

## 🔐 Permissions Required

### Android (`android/app/src/main/AndroidManifest.xml`)
```xml
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
<uses-permission android:name="android.permission.POST_NOTIFICATIONS" />
```

### iOS (`ios/Runner/Info.plist`)
```xml
<key>NSLocationWhenInUseUsageDescription</key>
<string>This app needs your location to get weather data</string>
<key>NSLocationAlwaysAndWhenInUseUsageDescription</key>
<string>This app needs your location to get weather data</string>
</xml>
```

---

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.0+)
- Dart 3.0+
- OpenWeatherMap API key

### Installation Steps

1. **Clone/Setup Project**
   ```bash
   cd myweatherapp
   flutter pub get
   ```

2. **Configure API Key** (Already set in `lib/utils/constants/app_constants.dart`)
   ```dart
   static const String apiKey = '1add6dc949ef7e69840da6bc87f10d44';
   ```

3. **Run the App**
   ```bash
   flutter run
   ```

4. **Build for Release**
   ```bash
   # Android
   flutter build apk --release

   # iOS
   flutter build ios --release
   ```

---

## 📝 Usage Guide

### Searching Weather
1. Enter city name in search bar
2. Press search or enter
3. View current weather data with detailed information

### Adding Favorites
1. Search for a city
2. Tap the heart icon
3. Access from Favorites tab anytime

### Creating Alerts
1. Go to Alerts tab
2. Tap "Create Alert"
3. Select alert type and threshold
4. App will notify when condition is met

### Viewing Forecast
1. Switch to Forecast tab
2. Scroll through 5-day forecast cards
3. View temperature chart
4. See hourly details for each day

---

## 🧪 Testing

### Unit Tests
Test files located in `/test` directory

```bash
flutter test
```

### Widget Tests
Test UI components and interactions

---

## 📦 Build & Deployment

### Debug Build
```bash
flutter run
```

### Release Build
```bash
flutter build apk --release      # Android
flutter build ios --release      # iOS
flutter build web --release      # Web
```

---

## 🐛 Troubleshooting

### Common Issues

1. **API Errors**
   - Check internet connection
   - Verify API key is valid
   - Check OpenWeatherMap service status

2. **Location Permission**
   - Grant location permission in app settings
   - Ensure location services are enabled on device

3. **Notification Issues**
   - Enable app notifications in system settings
   - Check battery optimization settings

---

## 📄 License

This project is for educational purposes as part of Coursework Part B.

---

## 👨‍💻 Development Notes

### Code Quality
- **MVVM Architecture:** Separation of concerns
- **Provider Pattern:** Reactive state management
- **Error Handling:** Comprehensive try-catch blocks
- **Null Safety:** Full null safety implementation

### Performance Optimizations
- **Lazy Loading:** Load data only when needed
- **Caching Strategy:** Minimize API calls with smart caching
- **Image Optimization:** Efficient weather icon loading
- **Memory Management:** Proper resource disposal

### Future Enhancements
- Dark mode support
- Multiple language support
- Air quality index integration
- Historical weather data
- Custom weather notifications with sounds
- Offline mode improvements

---

## 📞 Support

For issues or questions, refer to:
- Flutter Documentation: https://flutter.dev
- OpenWeatherMap API: https://openweathermap.org/api
- Provider Package: https://pub.dev/packages/provider

---

**Version:** 1.0.0  
**Last Updated:** December 2024
