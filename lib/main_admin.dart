import 'package:borrowbetter/firebase_options.dart';
import 'package:borrowbetter/src/features/admin/presentation/routeur_admin.dart';
import 'package:borrowbetter/src/shared/l10n/app_localizations.dart';
import 'package:borrowbetter/src/shared/l10n/langue_controleur.dart';
import 'package:borrowbetter/src/shared/theme/theme.dart';
import 'package:borrowbetter/src/shared/theme/theme_controleur.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Point d'entrée de l'espace administrateur WEB. Volontairement sans
/// publicités, App Check, ni messages push : ils ne servent pas ici et
/// plusieurs ne fonctionnent pas sur le web.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  // Sur le web, la session est restaurée de façon asynchrone : on attend le
  // premier état pour que le routeur ne renvoie pas à la connexion à tort.
  await FirebaseAuth.instance.authStateChanges().first;
  final preferences = await SharedPreferences.getInstance();
  runApp(
    ProviderScope(
      overrides: [preferencesProvider.overrideWithValue(preferences)],
      child: const BorrowBetterAdmin(),
    ),
  );
}

class BorrowBetterAdmin extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      onGenerateTitle: (context) => AppLocalizations.of(context).adminTitre,
      theme: construireTheme(Brightness.light),
      darkTheme: construireTheme(Brightness.dark),
      themeMode: ref.watch(themeModeProvider),
      locale: ref.watch(langueProvider),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: ref.watch(routeurAdminProvider),
    );
  }
}
