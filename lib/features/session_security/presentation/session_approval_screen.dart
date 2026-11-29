import 'package:material_ui/material_ui.dart';

import 'package:sanad/features/session_security/data/session_security_controller.dart';
import 'package:sanad/features/session_security/presentation/session_security_texts.dart';

class SessionApprovalScreen extends StatelessWidget {
  const SessionApprovalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final texts = SessionSecurityTexts.of(context);
    final controller = SessionSecurityController.instance;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(28),
            child: ListenableBuilder(
              listenable: controller,
              builder: (context, _) {
                final failed = controller.state == SessionApprovalState.error;
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (!failed)
                      CircularProgressIndicator(
                        color: theme.colorScheme.primary,
                      )
                    else
                      Icon(
                        Icons.verified_user_outlined,
                        color: theme.colorScheme.error,
                        size: 44,
                      ),
                    const SizedBox(height: 20),
                    Text(
                      failed
                          ? texts.verificationFailed
                          : controller.state == SessionApprovalState.waiting
                          ? texts.waiting
                          : texts.checking,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: theme.colorScheme.onSurface,
                        fontSize: 16,
                        height: 1.5,
                      ),
                    ),
                    if (failed) ...[
                      const SizedBox(height: 18),
                      Wrap(
                        alignment: WrapAlignment.center,
                        spacing: 12,
                        children: [
                          FilledButton(
                            onPressed: controller.retry,
                            child: Text(texts.retry),
                          ),
                          OutlinedButton(
                            onPressed: controller.signOutUnapprovedSession,
                            child: Text(texts.signOut),
                          ),
                        ],
                      ),
                    ],
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
