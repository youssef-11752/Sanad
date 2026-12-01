import 'package:supabase_flutter/supabase_flutter.dart';

class SanadAssistantService {
  SanadAssistantService({SupabaseClient? client})
      : _client = client ?? Supabase.instance.client;

  final SupabaseClient _client;

  /// Calls the Supabase Edge Function `sanad-assistant`.
  /// [role] must be either `customer` or `provider`.
  Future<String> sendMessage({
    required String message,
    required String role,
    required String languageCode,
  }) async {
    final response = await _client.functions.invoke(
      'sanad-assistant',
      body: {
        'message': message,
        'role': role,
        'language': languageCode,
      },
    );

    if (response.status != 200) {
      final error = response.data is Map
          ? (response.data as Map)['error']?.toString()
          : null;
      throw Exception(error ?? 'Failed to reach Sanad Assistant');
    }

    final data = response.data;
    if (data is Map && data['reply'] is String) {
      return data['reply'] as String;
    }

    throw Exception('Unexpected response from Sanad Assistant');
  }
}
