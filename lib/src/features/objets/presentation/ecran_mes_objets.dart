import 'package:borrowbetter/src/features/notifications/presentation/bouton_notifications.dart';
import 'package:borrowbetter/src/features/objets/domain/objet.dart';
import 'package:borrowbetter/src/features/objets/presentation/libelles_objet.dart';
import 'package:borrowbetter/src/features/objets/presentation/objets_providers.dart';
import 'package:borrowbetter/src/routing/chemins.dart';
import 'package:borrowbetter/src/shared/l10n/app_localizations.dart';
import 'package:borrowbetter/src/shared/presentation/message_pour.dart';
import 'package:borrowbetter/src/shared/theme/dimensions.dart';
import 'package:borrowbetter/src/shared/widgets/centre_chargement.dart';
import 'package:borrowbetter/src/shared/widgets/erreur_vue.dart';
import 'package:borrowbetter/src/shared/widgets/etat_vide.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

class EcranMesObjets extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textes = AppLocalizations.of(context);
    final objets = ref.watch(mesObjetsProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text(textes.profilMesObjets),
        actions: const [BoutonNotifications()],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push(Chemins.nouvelObjet),
        icon: const Icon(Icons.add),
        label: Text(textes.objetNouveau),
      ),
      body: objets.when(
        loading: () => const CentreChargement(),
        error: (erreur, trace) => ErreurVue(
          message: messagePour(textes, erreur),
          libelleReessayer: textes.actionReessayer,
          onReessayer: () => ref.invalidate(mesObjetsProvider),
        ),
        data: (liste) => liste.isEmpty
            ? EtatVide(
                titre: textes.aucunResultat,
                message: textes.mesObjetsVides,
                icone: Icons.inventory_2_outlined,
              )
            : ListView.separated(
                padding: const EdgeInsets.fromLTRB(
                  Espacements.l,
                  Espacements.l,
                  Espacements.l,
                  96,
                ),
                itemCount: liste.length,
                separatorBuilder: (_, _) =>
                    const SizedBox(height: Espacements.m),
                itemBuilder: (context, index) =>
                    _CarteObjetProprietaire(objet: liste[index]),
              ),
      ),
    );
  }
}

class _CarteObjetProprietaire extends StatelessWidget {
  const new({required this.objet});

  final Objet objet;

  @override
  Widget build(BuildContext context) {
    final textes = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final locale = Localizations.localeOf(context).languageCode;
    final date = DateFormat.yMMMd(locale).format(objet.creeLe);
    final (libelle, couleurFond, couleurTexte, icone) = switch (objet.statut) {
      StatutObjet.disponible => (
        textes.adminObjetDisponible,
        scheme.tertiaryContainer,
        scheme.onTertiaryContainer,
        Icons.check_circle_outline,
      ),
      StatutObjet.indisponible => (
        textes.adminObjetIndisponible,
        scheme.secondaryContainer,
        scheme.onSecondaryContainer,
        Icons.pause_circle_outline,
      ),
      StatutObjet.enAttenteModeration => (
        textes.adminObjetModeration,
        scheme.primaryContainer,
        scheme.onPrimaryContainer,
        Icons.hourglass_top,
      ),
      StatutObjet.masque => (
        textes.adminObjetMasque,
        scheme.errorContainer,
        scheme.onErrorContainer,
        Icons.visibility_off_outlined,
      ),
    };

    return Card(
      clipBehavior: Clip.antiAlias,
      color: scheme.surfaceContainerLow,
      child: InkWell(
        onTap: () => context.push(Chemins.detailObjet(objet.id), extra: objet),
        child: Padding(
          padding: const EdgeInsets.all(Espacements.m),
          child: Row(
            children: [
              _MiniatureObjet(photos: objet.photos),
              const SizedBox(width: Espacements.m),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      objet.titre,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: scheme.primary,
                      ),
                    ),
                    const SizedBox(height: Espacements.xs),
                    Text(
                      libelleCategorie(textes, objet.categorie),
                      style: theme.textTheme.bodyMedium,
                    ),
                    const SizedBox(height: Espacements.s),
                    Wrap(
                      spacing: Espacements.s,
                      runSpacing: Espacements.xs,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        DecoratedBox(
                          decoration: ShapeDecoration(
                            color: couleurFond,
                            shape: const StadiumBorder(),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: Espacements.s,
                              vertical: Espacements.xs,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(icone, size: 14, color: couleurTexte),
                                const SizedBox(width: Espacements.xs),
                                Text(
                                  libelle,
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    color: couleurTexte,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Text(
                          date,
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: scheme.primary),
            ],
          ),
        ),
      ),
    );
  }
}

class _MiniatureObjet extends StatelessWidget {
  const new({required this.photos});

  final List<String> photos;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final photo = photos.firstOrNull;
    return ClipRRect(
      borderRadius: BorderRadius.circular(Rayons.m),
      child: SizedBox.square(
        dimension: 76,
        child: photo == null
            ? ColoredBox(
                color: scheme.primaryContainer,
                child: Icon(
                  Icons.inventory_2_outlined,
                  color: scheme.onPrimaryContainer,
                ),
              )
            : Image.network(
                photo,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => ColoredBox(
                  color: scheme.primaryContainer,
                  child: Icon(
                    Icons.broken_image_outlined,
                    color: scheme.onPrimaryContainer,
                  ),
                ),
              ),
      ),
    );
  }
}
