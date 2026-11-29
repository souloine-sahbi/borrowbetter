import 'package:borrowbetter/src/features/auth/data/depot_auth.dart';
import 'package:borrowbetter/src/features/avis/presentation/bloc_avis.dart';
import 'package:borrowbetter/src/features/demandes/domain/demande.dart';
import 'package:borrowbetter/src/features/demandes/domain/statut_demande.dart';
import 'package:borrowbetter/src/features/demandes/presentation/actions_demande.dart';
import 'package:borrowbetter/src/features/demandes/presentation/demandes_providers.dart';
import 'package:borrowbetter/src/features/demandes/presentation/libelles_demande.dart';
import 'package:borrowbetter/src/routing/chemins.dart';
import 'package:borrowbetter/src/shared/l10n/app_localizations.dart';
import 'package:borrowbetter/src/shared/presentation/message_pour.dart';
import 'package:borrowbetter/src/shared/theme/couleurs_marque.dart';
import 'package:borrowbetter/src/shared/theme/dimensions.dart';
import 'package:borrowbetter/src/shared/widgets/badge_statut.dart';
import 'package:borrowbetter/src/shared/widgets/bouton_principal.dart';
import 'package:borrowbetter/src/shared/widgets/centre_chargement.dart';
import 'package:borrowbetter/src/shared/widgets/erreur_vue.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

class EcranDetailDemande extends ConsumerWidget {
  const new({required this.id, super.key});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textes = AppLocalizations.of(context);
    final demande = ref.watch(demandeProvider(id));
    return Scaffold(
      appBar: AppBar(title: Text(textes.detailDemandeTitre)),
      body: demande.when(
        loading: () => const CentreChargement(),
        error: (erreur, trace) => ErreurVue(
          message: messagePour(textes, erreur),
          libelleReessayer: textes.actionReessayer,
          onReessayer: () => ref.invalidate(demandeProvider(id)),
        ),
        data: (demande) => SafeArea(child: _Contenu(demande: demande)),
      ),
    );
  }
}

class _Contenu extends ConsumerWidget {
  const new({required this.demande});

  final Demande demande;

  Future<bool> _confirmer(BuildContext context, String question) async {
    final textes = AppLocalizations.of(context);
    final reponse = await showDialog<bool>(
      context: context,
      builder: (dialogue) => AlertDialog(
        title: Text(question),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogue).pop(false),
            child: Text(textes.demandeRetour),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogue).pop(true),
            child: Text(textes.demandeConfirmer),
          ),
        ],
      ),
    );
    return reponse ?? false;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textes = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final langue = Localizations.localeOf(context).languageCode;
    final format = DateFormat.yMMMd(langue);
    final uid = ref.watch(etatAuthProvider).value?.uid;
    final messager = ScaffoldMessenger.of(context);
    final etat = ref.watch(actionsDemandeProvider);
    final actions = ref.read(actionsDemandeProvider.notifier);

    ref.listen(actionsDemandeProvider, (avant, apres) {
      if (apres case AsyncError(:final error)) {
        messager.showSnackBar(
          SnackBar(content: Text(messagePour(textes, error))),
        );
      }
    });

    final role = uid == demande.proprietaireId
        ? RoleDemande.proprietaire
        : (uid == demande.emprunteurId ? RoleDemande.emprunteur : null);
    bool permis(StatutDemande vers) =>
        role != null &&
        transitionAutorisee(de: demande.statut, vers: vers, role: role);

    final nbJours =
        demande.dateRetourPrevue.difference(demande.dateDebut).inDays + 1;
    final dates = textes.demandePeriodeResume(
      format.format(demande.dateDebut),
      format.format(demande.dateRetourPrevue),
    );
    final duree = textes.demandeNbJours(nbJours);
    final adresse = demande.adresseRemise;
    final occupe = etat.isLoading;

    return ListView(
      padding: const EdgeInsets.all(Espacements.l),
      children: [
        Container(
          padding: const EdgeInsets.all(Espacements.l),
          decoration: BoxDecoration(
            color: theme.brightness == Brightness.light
                ? Color.lerp(CouleursMarque.creme, CouleursMarque.peche, 0.3)
                : scheme.surfaceContainerLow,
            borderRadius: BorderRadius.circular(Rayons.l),
            border: Border.all(
              color: CouleursMarque.mauve.withValues(alpha: 0.28),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      demande.objetTitre,
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: theme.brightness == Brightness.light
                            ? CouleursMarque.prune
                            : scheme.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(width: Espacements.s),
                  BadgeStatut(
                    statut: badgeDe(demande.statut),
                    libelle: libelleStatutDemande(textes, demande.statut),
                  ),
                ],
              ),
              const SizedBox(height: Espacements.s),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: TextButton.icon(
                  style: TextButton.styleFrom(
                    foregroundColor: CouleursMarque.prune,
                    backgroundColor: CouleursMarque.mauve.withValues(
                      alpha: theme.brightness == Brightness.light ? 0.12 : 0.2,
                    ),
                  ),
                  onPressed: () =>
                      context.push(Chemins.detailObjet(demande.objetId)),
                  icon: const Icon(Icons.open_in_new, size: 18),
                  label: Text(textes.demandeObjet),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: Espacements.m),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: Espacements.l,
            vertical: Espacements.s,
          ),
          decoration: BoxDecoration(
            color: theme.brightness == Brightness.light
                ? scheme.surface
                : scheme.surfaceContainerLow,
            borderRadius: BorderRadius.circular(Rayons.l),
            border: Border.all(color: scheme.outlineVariant),
          ),
          child: Column(
            children: [
              _Ligne(
                icone: Icons.person_outline,
                titre: textes.demandeEmprunteur,
                valeur: demande.emprunteurNom,
              ),
              Divider(color: CouleursMarque.mauve.withValues(alpha: 0.18)),
              _Ligne(
                icone: Icons.date_range_outlined,
                titre: textes.demandeDates,
                valeur: '$dates ($duree)',
              ),
              if (demande.message.isNotEmpty) ...[
                Divider(color: CouleursMarque.mauve.withValues(alpha: 0.18)),
                _Ligne(
                  icone: Icons.chat_bubble_outline,
                  titre: textes.demandeMessage,
                  valeur: demande.message,
                ),
              ],
              if (adresse != null) ...[
                Divider(color: CouleursMarque.mauve.withValues(alpha: 0.18)),
                _Ligne(
                  icone: Icons.place_outlined,
                  titre: textes.demandeAdresse,
                  valeur: [
                    adresse.cite,
                    adresse.rue,
                  ].where((partie) => partie.isNotEmpty).join(', '),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: Espacements.l),
        if (permis(StatutDemande.acceptee)) ...[
          BoutonPrincipal(
            libelle: textes.demandeAccepter,
            enChargement: occupe,
            onPressed: occupe ? null : () => actions.accepter(demande),
          ),
          const SizedBox(height: Espacements.s),
        ],
        if (permis(StatutDemande.refusee))
          OutlinedButton(
            onPressed: occupe
                ? null
                : () async {
                    if (await _confirmer(
                      context,
                      textes.demandeConfirmerRefuser,
                    )) {
                      await actions.changer(
                        demande,
                        StatutDemande.refusee,
                        RoleDemande.proprietaire,
                      );
                    }
                  },
            child: Text(textes.demandeRefuser),
          ),
        if (permis(StatutDemande.enCours))
          BoutonPrincipal(
            libelle: textes.demandeMarquerRemis,
            enChargement: occupe,
            onPressed: occupe
                ? null
                : () => actions.changer(
                    demande,
                    StatutDemande.enCours,
                    RoleDemande.proprietaire,
                  ),
          ),
        if (permis(StatutDemande.terminee))
          BoutonPrincipal(
            libelle: textes.demandeMarquerRendu,
            enChargement: occupe,
            onPressed: occupe
                ? null
                : () => actions.changer(
                    demande,
                    StatutDemande.terminee,
                    RoleDemande.proprietaire,
                  ),
          ),
        if (permis(StatutDemande.annulee))
          OutlinedButton(
            onPressed: occupe
                ? null
                : () async {
                    if (await _confirmer(
                      context,
                      textes.demandeConfirmerAnnuler,
                    )) {
                      await actions.changer(
                        demande,
                        StatutDemande.annulee,
                        RoleDemande.emprunteur,
                      );
                    }
                  },
            child: Text(textes.demandeAnnuler),
          ),
        if (demande.statut == StatutDemande.terminee && role != null)
          BlocAvis(demande: demande),
      ],
    );
  }
}

class _Ligne extends StatelessWidget {
  const new({required this.icone, required this.titre, required this.valeur});

  final IconData icone;
  final String titre;
  final String valeur;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final accent = switch (icone) {
      Icons.person_outline => CouleursMarque.prune,
      Icons.date_range_outlined => CouleursMarque.mauve,
      Icons.chat_bubble_outline => CouleursMarque.corail,
      Icons.place_outlined => CouleursMarque.prune,
      _ => scheme.primary,
    };
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: Espacements.m),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              color: accent.withValues(alpha: 0.13),
              borderRadius: BorderRadius.circular(Rayons.m),
            ),
            child: SizedBox.square(
              dimension: 40,
              child: Icon(icone, size: 20, color: accent),
            ),
          ),
          const SizedBox(width: Espacements.m),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  titre,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.brightness == Brightness.light
                        ? CouleursMarque.prune
                        : scheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  valeur,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: scheme.onSurface,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
