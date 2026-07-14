import 'package:flutter_dotenv/flutter_dotenv.dart';

class SupabaseConfig {
  const SupabaseConfig._();

  static String get url {
    final value = dotenv.env['SUPABASE_URL'];

    if (value == null || value.isEmpty) {
      throw Exception(
        'SUPABASE_URL is missing.\n'
        'Please check your .env file.',
      );
    }


    return value;
  }

  static String get publishableKey {
    final value = dotenv.env['SUPABASE_ANON_KEY'];

    if (value == null || value.isEmpty) {
      throw Exception(
        'SUPABASE_ANON_KEY is missing.\n'
        'Please check your .env file.',
      );
    }

    return value;
  }
}