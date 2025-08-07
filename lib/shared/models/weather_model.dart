// Weather models for OpenWeatherMap API integration

class WeatherData {
  final Location location;
  final CurrentWeather current;
  final List<DailyForecast> daily;
  final List<HourlyForecast> hourly;

  const WeatherData({
    required this.location,
    required this.current,
    required this.daily,
    required this.hourly,
  });

  WeatherData copyWith({
    Location? location,
    CurrentWeather? current,
    List<DailyForecast>? daily,
    List<HourlyForecast>? hourly,
  }) {
    return WeatherData(
      location: location ?? this.location,
      current: current ?? this.current,
      daily: daily ?? this.daily,
      hourly: hourly ?? this.hourly,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'location': location.toJson(),
      'current': current.toJson(),
      'daily': daily.map((d) => d.toJson()).toList(),
      'hourly': hourly.map((h) => h.toJson()).toList(),
    };
  }

  factory WeatherData.fromJson(Map<String, dynamic> json) {
    return WeatherData(
      location: Location.fromJson(json['location']),
      current: CurrentWeather.fromJson(json['current']),
      daily: (json['daily'] as List).map((d) => DailyForecast.fromJson(d)).toList(),
      hourly: (json['hourly'] as List).map((h) => HourlyForecast.fromJson(h)).toList(),
    );
  }
}

class Location {
  final String name;
  final String country;
  final double lat;
  final double lon;
  final String timezone;

  const Location({
    required this.name,
    required this.country,
    required this.lat,
    required this.lon,
    required this.timezone,
  });

  Location copyWith({
    String? name,
    String? country,
    double? lat,
    double? lon,
    String? timezone,
  }) {
    return Location(
      name: name ?? this.name,
      country: country ?? this.country,
      lat: lat ?? this.lat,
      lon: lon ?? this.lon,
      timezone: timezone ?? this.timezone,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'country': country,
      'lat': lat,
      'lon': lon,
      'timezone': timezone,
    };
  }

  factory Location.fromJson(Map<String, dynamic> json) {
    return Location(
      name: json['name'] as String,
      country: json['country'] as String,
      lat: (json['lat'] as num).toDouble(),
      lon: (json['lon'] as num).toDouble(),
      timezone: json['timezone'] as String,
    );
  }
}

class CurrentWeather {
  final double temperature;
  final double feelsLike;
  final int humidity;
  final double windSpeed;
  final String description;
  final String icon;
  final int pressure;
  final int visibility;
  final DateTime timestamp;

  const CurrentWeather({
    required this.temperature,
    required this.feelsLike,
    required this.humidity,
    required this.windSpeed,
    required this.description,
    required this.icon,
    required this.pressure,
    required this.visibility,
    required this.timestamp,
  });

  CurrentWeather copyWith({
    double? temperature,
    double? feelsLike,
    int? humidity,
    double? windSpeed,
    String? description,
    String? icon,
    int? pressure,
    int? visibility,
    DateTime? timestamp,
  }) {
    return CurrentWeather(
      temperature: temperature ?? this.temperature,
      feelsLike: feelsLike ?? this.feelsLike,
      humidity: humidity ?? this.humidity,
      windSpeed: windSpeed ?? this.windSpeed,
      description: description ?? this.description,
      icon: icon ?? this.icon,
      pressure: pressure ?? this.pressure,
      visibility: visibility ?? this.visibility,
      timestamp: timestamp ?? this.timestamp,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'temperature': temperature,
      'feelsLike': feelsLike,
      'humidity': humidity,
      'windSpeed': windSpeed,
      'description': description,
      'icon': icon,
      'pressure': pressure,
      'visibility': visibility,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  factory CurrentWeather.fromJson(Map<String, dynamic> json) {
    return CurrentWeather(
      temperature: (json['temperature'] as num).toDouble(),
      feelsLike: (json['feelsLike'] as num).toDouble(),
      humidity: json['humidity'] as int,
      windSpeed: (json['windSpeed'] as num).toDouble(),
      description: json['description'] as String,
      icon: json['icon'] as String,
      pressure: json['pressure'] as int,
      visibility: json['visibility'] as int,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }
}

class DailyForecast {
  final DateTime date;
  final double maxTemp;
  final double minTemp;
  final String description;
  final String icon;
  final int humidity;
  final double windSpeed;

  const DailyForecast({
    required this.date,
    required this.maxTemp,
    required this.minTemp,
    required this.description,
    required this.icon,
    required this.humidity,
    required this.windSpeed,
  });

  DailyForecast copyWith({
    DateTime? date,
    double? maxTemp,
    double? minTemp,
    String? description,
    String? icon,
    int? humidity,
    double? windSpeed,
  }) {
    return DailyForecast(
      date: date ?? this.date,
      maxTemp: maxTemp ?? this.maxTemp,
      minTemp: minTemp ?? this.minTemp,
      description: description ?? this.description,
      icon: icon ?? this.icon,
      humidity: humidity ?? this.humidity,
      windSpeed: windSpeed ?? this.windSpeed,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'date': date.toIso8601String(),
      'maxTemp': maxTemp,
      'minTemp': minTemp,
      'description': description,
      'icon': icon,
      'humidity': humidity,
      'windSpeed': windSpeed,
    };
  }

  factory DailyForecast.fromJson(Map<String, dynamic> json) {
    return DailyForecast(
      date: DateTime.parse(json['date'] as String),
      maxTemp: (json['maxTemp'] as num).toDouble(),
      minTemp: (json['minTemp'] as num).toDouble(),
      description: json['description'] as String,
      icon: json['icon'] as String,
      humidity: json['humidity'] as int,
      windSpeed: (json['windSpeed'] as num).toDouble(),
    );
  }
}

class HourlyForecast {
  final DateTime time;
  final double temperature;
  final String description;
  final String icon;
  final int humidity;

  const HourlyForecast({
    required this.time,
    required this.temperature,
    required this.description,
    required this.icon,
    required this.humidity,
  });

  HourlyForecast copyWith({
    DateTime? time,
    double? temperature,
    String? description,
    String? icon,
    int? humidity,
  }) {
    return HourlyForecast(
      time: time ?? this.time,
      temperature: temperature ?? this.temperature,
      description: description ?? this.description,
      icon: icon ?? this.icon,
      humidity: humidity ?? this.humidity,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'time': time.toIso8601String(),
      'temperature': temperature,
      'description': description,
      'icon': icon,
      'humidity': humidity,
    };
  }

  factory HourlyForecast.fromJson(Map<String, dynamic> json) {
    return HourlyForecast(
      time: DateTime.parse(json['time'] as String),
      temperature: (json['temperature'] as num).toDouble(),
      description: json['description'] as String,
      icon: json['icon'] as String,
      humidity: json['humidity'] as int,
    );
  }
}

class WeatherState {
  final WeatherData? weatherData;
  final bool isLoading;
  final String? error;
  final DateTime lastUpdated;

  const WeatherState({
    this.weatherData,
    this.isLoading = false,
    this.error,
    required this.lastUpdated,
  });

  WeatherState copyWith({
    WeatherData? weatherData,
    bool? isLoading,
    String? error,
    DateTime? lastUpdated,
  }) {
    return WeatherState(
      weatherData: weatherData ?? this.weatherData,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }
} 