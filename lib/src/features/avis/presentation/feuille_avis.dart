import 'package:borrowbetter/src/features/auth/presentation/decoration_champ.dart';
import 'package:borrowbetter/src/features/avis/domain/calcul_avis.dart';
import 'package:borrowbetter/src/features/avis/presentation/avis_providers.dart';
import 'package:borrowbetter/src/features/avis/presentation/etoiles.dart';
import 'package:borrowbetter/src/features/demandes/domain/demande.dart';
import 'package:borrowbetter/src/features/profil/presentation/providers/utilisateur_providers.dart';
import 'package:borrowbetter/src/shared/l10n/app_localizations.dart';
import 'package:borrowbetter/src/shared/presentation/message_pour.dart';
import 'package:borrowbetter/src/shared/theme/dimensions.dart';
import 'package:borrowbetter/src/shared/widgets/bouton_principal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

Future<void> afficherFeuilleAvis(BuildContext context, Demande demande) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => FeuilleAvis(demande: demande),
    );

class FeuilleAvis extends ConsumerStatefulWidget {
  const new({required this.demande, super.key});

  final Demande demande;

  @override
  ConsumerState<FeuilleAvis> createState() => _EtatFeuilleAvis();
}

class _EtatFeuilleAvis extends ConsumerState<FeuilleAvis> {
  final _commentaire = TextEditingController();
  var _note = 0;
  var _noteManquante = false;
  var _envoiDemarre = false;

  @override
  void dispose() {
    _commentaire.dispose();
    super.dispose();
  }

  Future<void> _envoyer() async {
    if (!noteValide(_note)) {
      setState(() => _noteManquante = true);
      return;
    }
    FocusScope.of(context).unfocus();
    _envoiDemarre = true;
    await ref
        .read(envoiAvisProvider.notifier)
        .envoyer(
          demande: widget.demande,
          note: _note,
          commentaire: _commentaire.text,
          auteurNom: ref.read(utilisateurCourantProvider).value?.nom ?? '',
        );
  }

  @override
  Widget build(BuildContext context) {
    final textes = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final etat = ref.watch(envoiAvisProvider);
    final messager = ScaffoldMessenger.of(context);
    final navigateur = Navigator.of(context);

    ref.listen(envoiAvisProvider, (avant, apres) {
      if (!_envoiDemarre) return;
      if (apres case AsyncError(:final error)) {
        _envoiDemarre = false;
        messager.showSnackBar(
          SnackBar(content: Text(messagePour(textes, error))),
        );
      } else if ((avant?.isLoading ?? false) && apres is AsyncData) {
        _envoiDemarre = false;
        navigateur.pop();
        messager.showSnackBar(SnackBar(content: Text(textes.avisMerci)));
      }
    });

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            Espacements.l,
            0,
            Espacements.l,
            Espacements.l,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.demande.objetTitre,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: Espacements.m),
              Text(textes.avisVotreNote, style: theme.textTheme.bodyMedium),
              Etoiles(
                note: _note,
                taille: 32,
                onChanged: etat.isLoading
                    ? null
                    : (valeur) => setState(() {
                        _note = valeur;
                        _noteManquante = false;
                      }),
              ),
              if (_noteManquante)
                Text(
                  textes.avisNoteObligatoire,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.error,
                  ),
                ),
              const SizedBox(height: Espacements.m),
              TextField(
                controller: _commentaire,
                maxLines: 3,
                maxLength: commentaireMax,
                decoration: decorationChamp(
                  libelle: textes.avisCommentaire,
                  icone: Icons.chat_bubble_outline,
                ),
              ),
              const SizedBox(height: Espacements.m),
              BoutonPrincipal(
                libelle: textes.avisEnvoyer,
                onPressed: etat.isLoading ? null : _envoyer,
                enChargement: etat.isLoading,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
