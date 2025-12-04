class AppConfig {
  // ═══════════════════════════════════════════════════════════════════════════
  // API CONFIGURATION
  // ═══════════════════════════════════════════════════════════════════════════
  
  /// API Base URL - Change based on your environment
  /// 
  /// For Android Emulator: 'http://10.0.2.2:5000'
  /// For iOS Simulator: 'http://localhost:5000'
  /// For Physical Device: 'http://YOUR_COMPUTER_IP:5000' (find with ipconfig/ifconfig)
  /// For Production: 'https://zuba-web2-0-server.onrender.com'
  static const String API_BASE_URL = 'http://10.0.2.2:5000';
  
  /// Production API URL (Render deployment)
  static const String API_PRODUCTION_URL = 'https://zuba-web2-0-server.onrender.com';
  
  /// Toggle between development and production
  static const bool isProduction = false;
  
  /// Get the active API URL
  static String get apiUrl => isProduction ? API_PRODUCTION_URL : API_BASE_URL;
  
  // ═══════════════════════════════════════════════════════════════════════════
  // APP INFO
  // ═══════════════════════════════════════════════════════════════════════════
  
  static const String APP_NAME = 'Zuba House';
  static const String APP_VERSION = '2.0.0';
  static const String APP_TAGLINE = 'Shop Smart, Live Better';
  
  // ═══════════════════════════════════════════════════════════════════════════
  // NETWORK TIMEOUTS
  // ═══════════════════════════════════════════════════════════════════════════
  
  static const Duration CONNECT_TIMEOUT = Duration(seconds: 30);
  static const Duration RECEIVE_TIMEOUT = Duration(seconds: 30);
  static const Duration SEND_TIMEOUT = Duration(seconds: 30);
  
  // ═══════════════════════════════════════════════════════════════════════════
  // PAGINATION
  // ═══════════════════════════════════════════════════════════════════════════
  
  static const int DEFAULT_PAGE_SIZE = 20;
  static const int MAX_PAGE_SIZE = 100;
  
  // ═══════════════════════════════════════════════════════════════════════════
  // CACHE SETTINGS
  // ═══════════════════════════════════════════════════════════════════════════
  
  static const Duration CACHE_DURATION = Duration(minutes: 5);
  static const Duration IMAGE_CACHE_DURATION = Duration(days: 7);
}

