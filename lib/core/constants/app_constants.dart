class AppConstants {
  static const String supabaseUrl =
      String.fromEnvironment('SUPABASE_URL', defaultValue: 'https://jufpwyxzugpbedkqyhgp.supabase.co');
  static const String supabaseAnonKey =
      String.fromEnvironment('SUPABASE_ANON_KEY', defaultValue: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Imp1ZnB3eXh6dWdwYmVka3F5aGdwIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzgzMzA4MjcsImV4cCI6MjA5MzkwNjgyN30.pkIUxWQjZE7OkPjY-OyQ56eFeaEcTLmktZ0h-vi6IKw');
}
