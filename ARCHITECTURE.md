# WeatherHub - Architecture Documentation

## System Architecture Diagram

```
┌─────────────────────────────────────────────────────────────────────┐
│                         USER INTERFACE LAYER                         │
│                                                                       │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐│
│  │Home Screen  │  │   Forecast  │  │ Favorites   │  │   Alerts    ││
│  │  (Weather)  │  │   Screen    │  │   Screen    │  │   Screen    ││
│  └──────┬──────┘  └──────┬──────┘  └──────┬──────┘  └──────┬──────┘│
│         │                │                 │                │        │
└─────────┼────────────────┼─────────────────┼────────────────┼────────┘
          │                │                 │                │
          ▼                ▼                 ▼                ▼
┌─────────────────────────────────────────────────────────────────────┐
│                    STATE MANAGEMENT LAYER (Provider)                │
│                                                                       │
│  ┌──────────────────┐  ┌──────────────────┐  ┌──────────────────┐  │
│  │  WeatherViewModel │  │ ForecastViewModel│  │FavoritesViewModel│  │
│  │                   │  │                   │  │                  │  │
│  │ • Current Weather │  │ • Forecast Data   │  │ • Favorites List │  │
│  │ • Loading State   │  │ • Filtered Data   │  │ • Add/Remove     │  │
│  │ • Error Handler   │  │ • Chart Data      │  │ • Persistence    │  │
│  └──────────────────┘  └──────────────────┘  └──────────────────┘  │
│                                                                       │
│  ┌──────────────────┐                                                │
│  │ AlertsViewModel   │                                               │
│  │                   │                                               │
│  │ • Alerts List     │                                               │
│  │ • Create/Delete   │                                               │
│  │ • Check Triggers  │                                               │
│  └──────────────────┘                                               │
│                                                                       │
└─────────────────────────────────────────────────────────────────────┘
          │                │                 │                │
          ▼                ▼                 ▼                ▼
┌─────────────────────────────────────────────────────────────────────┐
│                    DOMAIN LAYER (Services)                           │
│                                                                       │
│  ┌──────────────────────────────────────────────────────────────┐   │
│  │              WeatherApiService                              │   │
│  │  • getWeatherByCity()         • getForecastByCity()         │   │
│  │  • getWeatherByCoordinates()  • getForecastByCoordinates()  │   │
│  │  • geocodeCityName()          • reverseGeocode()            │   │
│  └──────────────────────────────────────────────────────────────┘   │
│                                                                       │
│  ┌──────────────────────────────────────────────────────────────┐   │
│  │              LocalStorageService (Hive)                     │   │
│  │  • Favorites Management (CRUD)                              │   │
│  │  • Alerts Management (CRUD)                                 │   │
│  │  • Weather Cache Management                                 │   │
│  │  • Forecast Cache Management                                │   │
│  └──────────────────────────────────────────────────────────────┘   │
│                                                                       │
│  ┌──────────────────────────────────────────────────────────────┐   │
│  │              LocationService                                │   │
│  │  • getCurrentLocation()       • getLocationUpdates()        │   │
│  │  • requestLocationPermission()  • calculateDistance()       │   │
│  └──────────────────────────────────────────────────────────────┘   │
│                                                                       │
│  ┌──────────────────────────────────────────────────────────────┐   │
│  │              NotificationService                            │   │
│  │  • showNotification()         • scheduleNotification()      │   │
│  │  • cancelNotification()       • cancelAllNotifications()    │   │
│  └──────────────────────────────────────────────────────────────┘   │
│                                                                       │
└─────────────────────────────────────────────────────────────────────┘
          │                │                 │                │
          ▼                ▼                 ▼                ▼
┌─────────────────────────────────────────────────────────────────────┐
│                       DATA LAYER (Models)                            │
│                                                                       │
│  ┌─────────────────┐  ┌──────────────────┐  ┌─────────────────┐    │
│  │ WeatherData     │  │ ForecastData     │  │FavoriteCityModel│    │
│  │                 │  │ + ForecastItem   │  │                 │    │
│  │ Properties:     │  │ Properties:      │  │ Properties:     │    │
│  │ • Temperature   │  │ • DateTime       │  │ • CityName      │    │
│  │ • Humidity      │  │ • Temperature    │  │ • Country       │    │
│  │ • WindSpeed     │  │ • Humidity       │  │ • Coordinates   │    │
│  │ • Pressure      │  │ • WindSpeed      │  │ • AddedDate     │    │
│  │ • Cloudiness    │  │ • Icon/Desc      │  │                 │    │
│  │ • UV Index      │  │                  │  │                 │    │
│  └─────────────────┘  └──────────────────┘  └─────────────────┘    │
│                                                                       │
│  ┌──────────────────────────────────────────────────────────────┐   │
│  │ WeatherAlert                                                │   │
│  │ • AlertType (Temperature, Rainfall, WindSpeed, UV)          │   │
│  │ • Threshold Value                                           │   │
│  │ • Active Status                                             │   │
│  │ • City Name Association                                     │   │
│  └──────────────────────────────────────────────────────────────┘   │
│                                                                       │
└─────────────────────────────────────────────────────────────────────┘
                          │
                          ▼
         ┌────────────────────────────────────┐
         │      EXTERNAL APIs & Services     │
         │                                    │
         │ • OpenWeatherMap API               │
         │ • Google Location Services         │
         │ • Local Notifications              │
         │ • Device Location (Geolocator)     │
         └────────────────────────────────────┘
```

---

## Data Flow Diagram

### Weather Search Flow

```
User Input (City Name)
        │
        ▼
   Search Handler
        │
        ▼
WeatherViewModel.fetchWeatherByCity()
        │
        ▼
WeatherApiService.getWeatherByCity()
        │
        ▼
    API Request
        │
        ▼
   Response
        │
        ├─── Parse to WeatherData
        │
        ▼
   Cache Data (LocalStorageService)
        │
        ▼
   Update ViewModel State
        │
        ▼
  Notify Listeners
        │
        ▼
    UI Update
```

### Favorite Cities CRUD Flow

```
┌─────────────────────────────────────────────────┐
│            Add Favorite Flow                    │
├─────────────────────────────────────────────────┤
User clicks Heart → Create FavoriteCityModel
                   ↓
        FavoritesViewModel.addFavorite()
                   ↓
        LocalStorageService.addFavorite()
                   ↓
        Save to Hive Database
                   ↓
        Update ViewModel List
                   ↓
        Notify UI & Show Snackbar
└─────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────┐
│            Remove Favorite Flow                 │
├─────────────────────────────────────────────────┤
User clicks Remove → FavoritesViewModel.removeFavorite()
                    ↓
        LocalStorageService.removeFavorite()
                    ↓
        Delete from Hive
                    ↓
        Update ViewModel List
                    ↓
        Notify UI & Show Snackbar
└─────────────────────────────────────────────────┘
```

### Alert Trigger Flow

```
Weather Data Updated
        │
        ▼
AlertsViewModel.checkWeatherAlerts()
        │
        ├─ Loop through Active Alerts
        │
        ├─ Check Alert Type
        │  │
        │  ├─ Temperature: Compare with Current Temp
        │  ├─ WindSpeed: Compare with Current Wind
        │  ├─ Rainfall: Compare with Precipitation
        │  └─ UVIndex: Compare with UV Index
        │
        ├─ Is Triggered?
        │  │
        │  ├─ YES: Update Alert (triggeredDate)
        │  │    ↓
        │  │    NotificationService.showNotification()
        │  │    ↓
        │  │    Push Notification to User
        │  │
        │  └─ NO: Continue
        │
        ▼
End Check
```

### Caching Strategy Flow

```
Weather Request
        │
        ▼
Check Cache First
        │
    ┌───┴────┐
    │         │
    YES       NO
    │         │
    ▼         ▼
Return   Make API
Cached   Request
Data     │
    │    ▼
    │  Get Response
    │    │
    │    ▼
    │  Save to Cache
    │  (with timestamp)
    │    │
    │    ▼
    │  Return Data
    │    │
    └────┴──→ Update UI
```

---

## Component Dependency Diagram

```
┌─────────────────────────────────────────────────────────────┐
│                      main.dart                              │
│  (App Initialization, Provider Setup, MaterialApp)         │
└─────────────────────────────────────────────────────────────┘
        │
        ├──────────────────────────────────────────────────────┐
        │                                                       │
        ▼                                                       ▼
┌──────────────────┐                        ┌──────────────────┐
│   HomeScreen     │◄─────────────────────►│ WeatherViewModel │
│                  │     (Provider)         │                  │
└──────────────────┘                        └────────┬─────────┘
        │                                           │
        │                                           ▼
        │                                   ┌──────────────────┐
        │                                   │WeatherApiService │
        │                                   │  (HTTP Client)   │
        │                                   └────────┬─────────┘
        │                                           │
        │                                           ▼
        │                                   ┌──────────────────┐
        │                                   │ OpenWeatherMap  │
        │                                   │     API          │
        │                                   └──────────────────┘
        │
        ├──────────────────────────────────────────────────────┐
        │                                                       │
        ▼                                                       ▼
┌──────────────────┐                        ┌──────────────────┐
│ ForecastScreen   │◄─────────────────────►│ForecastViewModel │
│                  │     (Provider)         │                  │
└──────────────────┘                        └────────┬─────────┘
        │                                           │
        │                                           ▼
        │                                   ┌──────────────────┐
        │                                   │LocalStorageServ. │
        │                                   │    (Hive Cache)  │
        │                                   └──────────────────┘
        │
        ├──────────────────────────────────────────────────────┐
        │                                                       │
        ▼                                                       ▼
┌──────────────────┐                        ┌──────────────────┐
│ FavoritesScreen  │◄─────────────────────►│FavoritesViewModel│
│                  │     (Provider)         │                  │
└──────────────────┘                        └──────────────────┘
        │
        ├──────────────────────────────────────────────────────┐
        │                                                       │
        ▼                                                       ▼
┌──────────────────┐                        ┌──────────────────┐
│  AlertsScreen    │◄─────────────────────►│ AlertsViewModel  │
│                  │     (Provider)         │                  │
└──────────────────┘                        └────────┬─────────┘
                                                    │
                                                    ▼
                                            ┌──────────────────┐
                                            │NotificationServ. │
                                            │  (Local Notifs)  │
                                            └──────────────────┘
```

---

## Database Schema (Hive)

### Favorites Box
```
Key: "city_name-country"
Value: {
  "cityName": "Dubai",
  "country": "AE",
  "latitude": 25.2048,
  "longitude": 55.2708,
  "addedDate": "2024-12-08T10:30:00.000Z"
}
```

### Alerts Box
```
Key: "uuid"
Value: {
  "id": "uuid-string",
  "cityName": "Dubai",
  "type": "temperature",
  "threshold": 40.0,
  "description": "High temp warning",
  "isActive": true,
  "createdDate": "2024-12-08T10:30:00.000Z",
  "triggeredDate": null
}
```

### Weather Cache Box
```
Key: "city_name"
Value: {
  "data": { WeatherData JSON },
  "timestamp": 1733642400000
}
```

### Forecast Cache Box
```
Key: "city_name"
Value: {
  "data": { ForecastData JSON },
  "timestamp": 1733642400000
}
```

---

## Request/Response Examples

### Weather Request
```
GET https://api.openweathermap.org/data/2.5/weather
?q=Dubai
&appid=1add6dc949ef7e69840da6bc87f10d44
&units=metric
```

### Weather Response
```json
{
  "coord": {"lon": 55.2708, "lat": 25.2048},
  "weather": [{
    "id": 800,
    "main": "Clear",
    "description": "clear sky",
    "icon": "01d"
  }],
  "main": {
    "temp": 28.5,
    "feels_like": 27.8,
    "temp_min": 26.0,
    "temp_max": 30.0,
    "pressure": 1013,
    "humidity": 65
  },
  "wind": {"speed": 5.5},
  "clouds": {"all": 10},
  "dt": 1733642400,
  "sys": {"country": "AE"},
  "name": "Dubai",
  "visibility": 10000,
  "uvi": 7.5
}
```

---

## Error Handling Strategy

```
API Error (DioException)
        │
        ├─ BadResponse (4xx, 5xx)
        │   └─ Show error message with status code
        │
        ├─ ConnectionTimeout
        │   └─ "Connection timeout - Please try again"
        │
        ├─ ReceiveTimeout
        │   └─ "Server not responding"
        │
        ├─ ConnectionError
        │   └─ "No internet connection"
        │
        └─ Unknown
            └─ "An error occurred"

Local Storage Error (Hive)
        │
        └─ Show fallback UI or cached data

Location Error (Geolocator)
        │
        ├─ Permission Denied
        │   └─ Show permission request dialog
        │
        ├─ Service Disabled
        │   └─ Show location service dialog
        │
        └─ Unknown
            └─ Show error message
```

---

## Performance Optimization Strategy

### Caching
- **Weather Data:** 30-minute cache validity
- **Forecast Data:** 1-hour cache validity
- **Automatic Cleanup:** Remove expired cache entries

### Network Optimization
- **Single API Calls:** Batch requests where possible
- **Connection Timeout:** 10 seconds
- **Receive Timeout:** 10 seconds

### UI Optimization
- **Lazy Loading:** Load UI components on demand
- **Image Optimization:** Use network image caching
- **Animations:** Use Lottie for efficient animations

### Memory Management
- **Dispose Patterns:** Proper cleanup in all StatefulWidgets
- **Provider Cleanup:** Auto-disposal of ViewModels
- **Stream Cleanup:** Cancel location streams when not needed

---

## Security Considerations

1. **API Key:** Stored in constants (should use environment variables in production)
2. **Data Validation:** All API responses validated before use
3. **Location Privacy:** Only accessed when user grants permission
4. **Data Encryption:** Hive data stored locally (encrypted in production)
5. **HTTPS:** All API calls via HTTPS protocol

---

## Testing Architecture

### Unit Tests
- Service classes (WeatherApiService, LocalStorageService)
- ViewModel logic (fetchWeather, addFavorite, etc.)
- Model serialization/deserialization

### Widget Tests
- Screen rendering
- User interactions (search, favorites, alerts)
- Error state displays

### Integration Tests
- Full user flows
- API integration
- Navigation between screens

---

## Scalability Notes

### Horizontal Scaling
- Separate API layer allows for multiple data sources
- Provider pattern enables easy testing and mocking
- MVVM structure allows for feature expansion

### Vertical Scaling
- Database: Hive can handle large datasets efficiently
- API: OpenWeatherMap supports multiple tier subscriptions
- Notifications: Can add different notification channels

### Future Enhancements
- Multiple weather API sources (fallback)
- Offline-first architecture
- Air quality API integration
- Historical data storage
- User authentication
- Cloud synchronization

---

**Last Updated:** December 2024  
**Version:** 1.0.0-MVVM
