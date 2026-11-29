import 'dart:math' as math;

import 'package:borrowbetter/src/features/admin/presentation/admin_providers.dart';
import 'package:borrowbetter/src/features/demandes/domain/statut_demande.dart';
import 'package:borrowbetter/src/features/objets/domain/objet.dart';
import 'package:borrowbetter/src/features/objets/presentation/libelles_objet.dart';
import 'package:borrowbetter/src/shared/l10n/app_localizations.dart';
import 'package:borrowbetter/src/shared/presentation/message_pour.dart';
import 'package:borrowbetter/src/shared/theme/couleurs_marque.dart';
import 'package:borrowbetter/src/shared/theme/dimensions.dart';
import 'package:borrowbetter/src/shared/widgets/centre_chargement.dart';
import 'package:borrowbetter/src/shared/widgets/erreur_vue.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

const List<Color> _couleursGraphique = [
  CouleursMarque.prune,
  CouleursMarque.corail,
  CouleursMarque.mauve,
  Color(0xFF5278A8),
  Color(0xFF72A98F),
  Color(0xFFE4B85C),
  Color(0xFF9C74B5),
  Color(0xFF78A7A1),
];

String _pourcentage(int part, int total) =>
    total == 0 ? '0%' : '${(100 * part / total).round()}%';

class EcranTableauAdmin extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textes = AppLocalizations.of(context);
    final stats = ref.watch(statistiquesAdminProvider);
    return stats.when(
      loading: () => const CentreChargement(),
      error: (erreur, trace) => ErreurVue(
        message: messagePour(textes, erreur),
        libelleReessayer: textes.actionReessayer,
        onReessayer: () => ref.invalidate(statistiquesAdminProvider),
      ),
      data: (s) => LayoutBuilder(
        builder: (context, contraintes) {
          final largeur = contraintes.maxWidth;
          final largeurContenu = largeur - Espacements.xl * 2;
          final largeurGraphique = largeurContenu >= 1000
              ? (largeurContenu - Espacements.l) / 2
              : largeurContenu;
          final colonnesCartes = largeurContenu >= 1380
              ? 5
              : largeurContenu >= 1080
              ? 4
              : largeurContenu >= 760
              ? 3
              : largeurContenu >= 500
              ? 2
              : 1;
          final largeurCarte =
              (largeurContenu - Espacements.m * (colonnesCartes - 1)) /
              colonnesCartes;
          final locale = Localizations.localeOf(context).languageCode;
          return SingleChildScrollView(
            padding: const EdgeInsets.all(Espacements.xl),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: Espacements.m,
                  runSpacing: Espacements.m,
                  children: [
                    _CarteStatistique(
                      largeur: largeurCarte,
                      libelle: textes.adminStatUtilisateurs,
                      valeur: s.utilisateurs,
                      icone: Icons.people_alt_outlined,
                      couleur: const Color(0xFF5278A8),
                      fond: const Color(0xFFEAF0FA),
                    ),
                    _CarteStatistique(
                      largeur: largeurCarte,
                      libelle: textes.adminStatObjets,
                      valeur: s.objets,
                      icone: Icons.inventory_2_outlined,
                      couleur: CouleursMarque.prune,
                      fond: const Color(0xFFF2EAF4),
                    ),
                    _CarteStatistique(
                      largeur: largeurCarte,
                      libelle: textes.adminStatEnAttente,
                      valeur: s.parStatutDemande[StatutDemande.enAttente] ?? 0,
                      icone: Icons.schedule_rounded,
                      couleur: const Color(0xFFB47515),
                      fond: const Color(0xFFFFF3DE),
                    ),
                    _CarteStatistique(
                      largeur: largeurCarte,
                      libelle: textes.adminStatTerminees,
                      valeur: s.parStatutDemande[StatutDemande.terminee] ?? 0,
                      icone: Icons.check_circle_outline_rounded,
                      couleur: const Color(0xFF23824F),
                      fond: const Color(0xFFE7F5EC),
                    ),
                    _CarteStatistique(
                      largeur: largeurCarte,
                      libelle: textes.adminStatSignalements,
                      valeur: s.signalementsOuverts,
                      icone: Icons.flag_outlined,
                      couleur: const Color(0xFFC44448),
                      fond: const Color(0xFFFCEAE8),
                    ),
                  ],
                ),
                const SizedBox(height: Espacements.xl),
                Wrap(
                  spacing: Espacements.l,
                  runSpacing: Espacements.l,
                  children: [
                    SizedBox(
                      width: largeurGraphique,
                      child: _CarteGraphique(
                        titre: textes.adminActiviteRecente,
                        enfant: _CourbeDemandes(
                          valeurs: s.activiteDemandes,
                          locale: locale,
                        ),
                      ),
                    ),
                    SizedBox(
                      width: largeurGraphique,
                      child: _CarteGraphique(
                        titre: textes.adminRapportCategories,
                        enfant: _RepartitionCategories(
                          valeurs: s.parCategorie,
                          locale: locale,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _CarteStatistique extends StatelessWidget {
  const new({
    required this.largeur,
    required this.libelle,
    required this.valeur,
    required this.icone,
    required this.couleur,
    required this.fond,
  });

  final double largeur;
  final String libelle;
  final int valeur;
  final IconData icone;
  final Color couleur;
  final Color fond;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SizedBox(
      width: largeur,
      child: Card(
        color: Colors.white,
        elevation: 1,
        shadowColor: CouleursMarque.prune.withValues(alpha: 0.07),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(Rayons.l),
          side: BorderSide(color: CouleursMarque.prune.withValues(alpha: 0.07)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(Espacements.l),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: fond,
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Icon(icone, color: couleur, size: 22),
              ),
              const SizedBox(width: Espacements.m),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      NumberFormat.decimalPattern(
                        Localizations.localeOf(context).languageCode,
                      ).format(valeur),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.headlineSmall?.copyWith(
                        color: CouleursMarque.texte,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      libelle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: const Color(0xFF746B75),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CarteGraphique extends StatelessWidget {
  const new({required this.titre, required this.enfant});

  final String titre;
  final Widget enfant;

  @override
  Widget build(BuildContext context) => Card(
    color: Colors.white,
    elevation: 1,
    shadowColor: CouleursMarque.prune.withValues(alpha: 0.07),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(Rayons.l),
      side: BorderSide(color: CouleursMarque.prune.withValues(alpha: 0.07)),
    ),
    child: Padding(
      padding: const EdgeInsets.all(Espacements.l),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            titre,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: CouleursMarque.prune,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: Espacements.l),
          enfant,
        ],
      ),
    ),
  );
}

class _CourbeDemandes extends StatelessWidget {
  const new({required this.valeurs, required this.locale});

  final List<(DateTime, int)> valeurs;
  final String locale;

  @override
  Widget build(BuildContext context) {
    final format = DateFormat.MMM(locale);
    return Column(
      children: [
        SizedBox(
          height: 158,
          width: double.infinity,
          child: CustomPaint(painter: _CourbeDemandesPainter(valeurs)),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            for (final (mois, _) in valeurs)
              Text(
                format.format(mois),
                style: Theme.of(context).textTheme.labelSmall
                    ?.copyWith(color: const Color(0xFF887D89)),
              ),
          ],
        ),
      ],
    );
  }
}

class _CourbeDemandesPainter extends CustomPainter {
  const new(this.valeurs);

  final List<(DateTime, int)> valeurs;

  @override
  void paint(Canvas canvas, Size size) {
    const gauche = 8.0;
    const droite = 8.0;
    const haut = 10.0;
    const bas = 16.0;
    final zone = Rect.fromLTRB(
      gauche,
      haut,
      size.width - droite,
      size.height - bas,
    );
    final grille = Paint()
      ..color = const Color(0xFFEDE6EA)
      ..strokeWidth = 1;
    for (var i = 0; i < 4; i++) {
      final y = haut + (zone.height * i / 3);
      canvas.drawLine(
        Offset(gauche, y),
        Offset(size.width - droite, y),
        grille,
      );
    }
    if (valeurs.isEmpty) return;
    final maximum = math.max(1, valeurs.map((e) => e.$2).reduce(math.max));
    final points = <Offset>[
      for (var i = 0; i < valeurs.length; i++)
        Offset(
          zone.left + zone.width * i / math.max(1, valeurs.length - 1),
          zone.bottom - zone.height * valeurs[i].$2 / maximum,
        ),
    ];
    if (points.length == 1) {
      points[0] = Offset(zone.center.dx, points[0].dy);
    }
    final chemin = Path()..moveTo(points.first.dx, points.first.dy);
    for (var i = 1; i < points.length; i++) {
      final milieu = (points[i - 1].dx + points[i].dx) / 2;
      chemin.cubicTo(
        milieu,
        points[i - 1].dy,
        milieu,
        points[i].dy,
        points[i].dx,
        points[i].dy,
      );
    }
    final aire = Path.from(chemin)
      ..lineTo(points.last.dx, zone.bottom)
      ..lineTo(points.first.dx, zone.bottom)
      ..close();
    canvas
      ..drawPath(
        aire,
        Paint()
          ..shader = const LinearGradient(
            colors: [Color(0x55A5588F), Color(0x00A5588F)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ).createShader(zone),
      )
      ..drawPath(
        chemin,
        Paint()
          ..color = CouleursMarque.mauve
          ..strokeWidth = 3
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round
          ..style = PaintingStyle.stroke,
      );
    for (final point in points) {
      canvas
        ..drawCircle(point, 4, Paint()..color = Colors.white)
        ..drawCircle(point, 3, Paint()..color = CouleursMarque.prune);
    }
  }

  @override
  bool shouldRepaint(_CourbeDemandesPainter oldDelegate) =>
      oldDelegate.valeurs != valeurs;
}

class _RepartitionCategories extends StatelessWidget {
  const new({required this.valeurs, required this.locale});

  final Map<CategorieObjet, int> valeurs;
  final String locale;

  @override
  Widget build(BuildContext context) {
    final total = valeurs.values.fold<int>(
      0,
      (somme, valeur) => somme + valeur,
    );
    final textes = AppLocalizations.of(context);
    final categories = valeurs.entries.toList();
    return SizedBox(
      height: 190,
      child: Row(
        children: [
          SizedBox(
            width: 172,
            height: 172,
            child: Stack(
              alignment: Alignment.center,
              children: [
                CustomPaint(
                  size: const Size.square(164),
                  painter: _DonutPainter(categories, total),
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      NumberFormat.decimalPattern(locale).format(total),
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: CouleursMarque.texte,
                      ),
                    ),
                    Text(
                      textes.adminStatObjets,
                      style: Theme.of(context).textTheme.labelSmall
                          ?.copyWith(color: const Color(0xFF807782)),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: Espacements.m),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                for (var i = 0; i < categories.length; i++)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      children: [
                        Container(
                          width: 9,
                          height: 9,
                          decoration: BoxDecoration(
                            color:
                                _couleursGraphique[i %
                                    _couleursGraphique.length],
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 7),
                        Expanded(
                          child: Text(
                            libelleCategorie(textes, categories[i].key),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.labelMedium,
                          ),
                        ),
                        Text(
                          _pourcentage(categories[i].value, total),
                          style: Theme.of(context).textTheme.labelSmall
                              ?.copyWith(color: const Color(0xFF807782)),
                        ),
                      ],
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

class _DonutPainter extends CustomPainter {
  const new(this.categories, this.total);

  final List<MapEntry<CategorieObjet, int>> categories;
  final int total;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromCircle(center: size.center(Offset.zero), radius: 68);
    final brush = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 17
      ..strokeCap = StrokeCap.butt;
    if (total == 0) {
      canvas.drawArc(
        rect,
        0,
        math.pi * 2,
        false,
        brush..color = const Color(0xFFEDE6EA),
      );
      return;
    }
    var depart = -math.pi / 2;
    for (var i = 0; i < categories.length; i++) {
      final part = math.pi * 2 * categories[i].value / total;
      brush.color = _couleursGraphique[i % _couleursGraphique.length];
      canvas.drawArc(rect, depart, part, false, brush);
      depart += part;
    }
  }

  @override
  bool shouldRepaint(_DonutPainter oldDelegate) =>
      oldDelegate.categories != categories || oldDelegate.total != total;
}
