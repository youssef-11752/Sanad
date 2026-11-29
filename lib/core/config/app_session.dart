import 'package:supabase_flutter/supabase_flutter.dart';

const String _devProviderId = '29660c4b-5d09-4b92-997c-7357fb5fa624';

String get currentProviderId =>
    Supabase.instance.client.auth.currentUser?.id ?? _devProviderId;
