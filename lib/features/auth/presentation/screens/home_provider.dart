import 'package:sanad/core/l10n/l10n_helper.dart';
  import 'package:flutter/material.dart';
  import 'package:go_router/go_router.dart';
  import 'package:supabase_flutter/supabase_flutter.dart';
  import 'package:sanad/features/notifications/data/push_service.dart';

  class HomeProvider extends StatelessWidget {
    const HomeProvider({super.key});

    @override
    Widget build(BuildContext context) {
      final user = Supabase.instance.client.auth.currentUser;

      return Scaffold(
        appBar: AppBar(
          title: Text(context.l10n.homeProviderTitle),
          actions: [
            IconButton(
              icon: const Icon(Icons.logout),
              onPressed: () async {
                await PushService.instance.beforeSignOut();
                await Supabase.instance.client.auth.signOut();
                if (context.mounted) context.go('/loginUser');
              },
            ),
          ],
        ),
        body: Center(
          child: Text(user?.email ?? context.l10n.noUser),
        ),
      );
    }
  }