import 'package:borrowbetter/src/features/auth/data/depot_auth.dart';
import 'package:borrowbetter/src/features/auth/presentation/champ_mot_de_passe.dart';
import 'package:borrowbetter/src/features/auth/presentation/decoration_champ.dart';
import 'package:borrowbetter/src/features/auth/presentation/message_erreur_auth.dart';
import 'package:borrowbetter/src/features/auth/presentation/validateurs.dart';
import 'package:borrowbetter/src/shared/l10n/app_localizations.dart';
import 'package:borrowbetter/src/shared/theme/couleurs_marque.dart';
import 'package:borrowbetter/src/shared/theme/dimensions.dart';
import 'package:borrowbetter/src/shared/widgets/bouton_principal.dart';
import 'package:borrowbetter/src/shared/widgets/logo_marque.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class EcranConnexionAdmin extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<EcranConnexionAdmin> createState() =>
      _EtatEcranConnexionAdmin();
}

class _EtatEcranConnexionAdmin extends ConsumerState<EcranConnexionAdmin> {
  final _formulaire = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _motDePasse = TextEditingController();
  var _enChargement = false;
  String? _erreur;

  @override
  void dispose() {
    _email.dispose();
    _motDePasse.dispose();
    super.dispose();
  }

  Future<void> _envoyer() async {
    if (!_formulaire.currentState!.validate()) return;
    if (_enChargement) return;
    final textes = AppLocalizations.of(context);
    setState(() {
      _enChargement = true;
      _erreur = null;
    });
    try {
      await ref
          .read(depotAuthProvider)
          .connexion(email: _email.text.trim(), motDePasse: _motDePasse.text);
      // Le routeur réagit au changement de session : rien à faire ici.
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;
      setState(() => _erreur = messageErreurAuth(textes, e));
    } finally {
      if (mounted) setState(() => _enChargement = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final textes = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final erreur = _erreur;
    return Scaffold(
      backgroundColor: const Color(0xFFF8F3F1),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(Espacements.l),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Card(
              color: Colors.white,
              elevation: 8,
              shadowColor: CouleursMarque.prune.withValues(alpha: 0.12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
                side: BorderSide(
                  color: CouleursMarque.prune.withValues(alpha: 0.08),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(Espacements.xl),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const LogoMarque(),
                    const SizedBox(height: Espacements.xl),
                    Text(
                      textes.adminConnexionTitre,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: Espacements.xl),
                    Form(
                      key: _formulaire,
                      child: Column(
                        children: [
                          TextFormField(
                            controller: _email,
                            keyboardType: TextInputType.emailAddress,
                            decoration: decorationChamp(
                              libelle: textes.authEmail,
                              icone: Icons.mail_outline,
                            ),
                            validator: (valeur) => validerEmail(textes, valeur),
                          ),
                          const SizedBox(height: Espacements.m),
                          ChampMotDePasse(
                            controleur: _motDePasse,
                            libelle: textes.authMotDePasse,
                            onChanged: (_) {},
                            validateur: (valeur) =>
                                validerObligatoire(textes, valeur),
                          ),
                        ],
                      ),
                    ),
                    if (erreur != null) ...[
                      const SizedBox(height: Espacements.m),
                      Text(
                        erreur,
                        style: TextStyle(color: theme.colorScheme.error),
                      ),
                    ],
                    const SizedBox(height: Espacements.l),
                    BoutonPrincipal(
                      libelle: textes.authSeConnecter,
                      onPressed: _enChargement ? null : _envoyer,
                      enChargement: _enChargement,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
