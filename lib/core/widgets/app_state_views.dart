import 'package:material_ui/material_ui.dart';
import 'package:sanad/core/constants/colors.dart';
import 'package:sanad/l10n/app_localizations.dart';

class AppLoadingView extends StatelessWidget {
  const AppLoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Cream,
      body: Center(child: CircularProgressIndicator(color: Rust)),
    );
  }
}

class AppErrorView extends StatelessWidget {
  const AppErrorView({super.key, required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: Cream,
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(25),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                localizations.loadErrorTitle,
                style: TextStyle(
                  fontSize: 18,
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.w700,
                  color: DarkTeal,
                ),
              ),
              SizedBox(height: 10),
              Text(
                message,
                textAlign: TextAlign.center,
                maxLines: 4,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 11,
                  fontFamily: 'Cairo',
                  color: DimGray,
                ),
              ),
              SizedBox(height: 15),
              ElevatedButton(
                onPressed: onRetry,
                style: ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(Rust),
                ),
                child: Text(
                  localizations.retry,
                  style: TextStyle(
                    fontSize: 14,
                    fontFamily: 'Cairo',
                    fontWeight: FontWeight.w700,
                    color: StoneWhite,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

void showAppSnackBar(
  BuildContext context,
  String message, {
  ScaffoldMessengerState? messenger,
}) {
  (messenger ?? ScaffoldMessenger.of(context))
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        backgroundColor: DarkTeal,
        content: Text(
          message,
          style: TextStyle(fontFamily: 'Cairo', color: Cream),
        ),
      ),
    );
}
