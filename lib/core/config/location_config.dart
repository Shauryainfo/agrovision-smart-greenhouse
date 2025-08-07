// Location configuration for weather service
class LocationConfig {
  // Default location for weather data
  // Format: "City,CountryCode" (e.g., "New Delhi,IN", "New York,US", "London,GB")
  static const String defaultLocation = 'New Delhi,IN';
  
  // Alternative locations you can use:
  // static const String defaultLocation = 'Delhi,IN';
  // static const String defaultLocation = 'Bangalore,IN';
  // static const String defaultLocation = 'Chennai,IN';
  // static const String defaultLocation = 'Kolkata,IN';
  // static const String defaultLocation = 'Hyderabad,IN';
  // static const String defaultLocation = 'Pune,IN';
  // static const String defaultLocation = 'Ahmedabad,IN';
  // static const String defaultLocation = 'Jaipur,IN';
  // static const String defaultLocation = 'Surat,IN';
  // static const String defaultLocation = 'Lucknow,IN';
  
  // Common international locations:
  // static const String defaultLocation = 'New York,US';
  // static const String defaultLocation = 'London,GB';
  // static const String defaultLocation = 'Tokyo,JP';
  // static const String defaultLocation = 'Paris,FR';
  // static const String defaultLocation = 'Sydney,AU';
  // static const String defaultLocation = 'Toronto,CA';
  // static const String defaultLocation = 'Berlin,DE';
  // static const String defaultLocation = 'Singapore,SG';
  // static const String defaultLocation = 'Dubai,AE';
  // static const String defaultLocation = 'Hong Kong,HK';
  
  // To change the location, simply uncomment one of the above lines
  // and comment out the current defaultLocation line
  
  // You can also use coordinates instead of city name:
  // static const double defaultLat = 19.0760; // Mumbai latitude
  // static const double defaultLon = 72.8777; // Mumbai longitude
} 