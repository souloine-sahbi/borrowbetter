import 'package:borrowbetter/src/features/admin/domain/depot_admin.dart';
import 'package:borrowbetter/src/shared/l10n/app_localizations.dart';
import 'package:borrowbetter/src/shared/presentation/message_pour.dart';
import 'package:borrowbetter/src/shared/theme/couleurs_marque.dart';
import 'package:borrowbetter/src/shared/theme/dimensions.dart';
import 'package:borrowbetter/src/shared/widgets/centre_chargement.dart';
import 'package:borrowbetter/src/shared/widgets/erreur_vue.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Un filtre déroulant : [options] associe un identifiant à son libellé,
/// [valeurDe] donne l'identifiant d'une ligne.
class FiltreAdmin<T> {
  const new({
    required this.libelle,
    required this.options,
    required this.valeurDe,
  });

  final String libelle;
  final Map<String, String> options;
  final String Function(T element) valeurDe;
}

/// Tableau avec recherche et filtres, et les états chargement, erreur, vide.
class VueListeAdmin<T> extends StatefulWidget {
  const new({
    required this.donnees,
    required this.onReessayer,
    required this.colonnes,
    required this.ligne,
    required this.texteRecherche,
    this.filtres = const [],
    super.key,
  });

  final AsyncValue<List<T>> donnees;
  final VoidCallback onReessayer;
  final List<DataColumn> colonnes;
  final DataRow Function(T element) ligne;
  final String Function(T element) texteRecherche;
  final List<FiltreAdmin<T>> filtres;

  @override
  State<VueListeAdmin<T>> createState() => _EtatVueListeAdmin<T>();
}

class _EtatVueListeAdmin<T> extends State<VueListeAdmin<T>> {
  final _recherche = TextEditingController();
  var _requete = '';
  final _choix = <int, String>{};

  @override
  void dispose() {
    _recherche.dispose();
    super.dispose();
  }

  bool _garde(T element) {
    if (_requete.isNotEmpty &&
        !widget.texteRecherche(element).toLowerCase().contains(_requete)) {
      return false;
    }
    for (var i = 0; i < widget.filtres.length; i++) {
      final choisi = _choix[i] ?? '';
      if (choisi.isNotEmpty && widget.filtres[i].valeurDe(element) != choisi) {
        return false;
      }
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final textes = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        LayoutBuilder(
          builder: (context, contraintes) {
            final recherche = _champRecherche(textes);
            final filtres = [
              for (var i = 0; i < widget.filtres.length; i++)
                _filtre(textes, i),
            ];
            final contenu = contraintes.maxWidth >= 920
                ? Row(
                    children: [
                      Expanded(child: recherche),
                      const SizedBox(width: Espacements.m),
                      for (var i = 0; i < filtres.length; i++) ...[
                        if (i > 0) const SizedBox(width: Espacements.m),
                        filtres[i],
                      ],
                    ],
                  )
                : Wrap(
                    spacing: Espacements.m,
                    runSpacing: Espacements.s,
                    children: [
                      SizedBox(width: contraintes.maxWidth, child: recherche),
                      ...filtres,
                    ],
                  );
            return Padding(
              padding: const EdgeInsets.fromLTRB(
                Espacements.xl,
                Espacements.l,
                Espacements.xl,
                Espacements.m,
              ),
              child: contenu,
            );
          },
        ),
        Expanded(
          child: widget.donnees.when(
            loading: () => const CentreChargement(),
            error: (erreur, trace) => ErreurVue(
              message: messagePour(textes, erreur),
              libelleReessayer: textes.actionReessayer,
              onReessayer: widget.onReessayer,
            ),
            data: (liste) {
              final visibles = liste.where(_garde).toList();
              if (visibles.isEmpty) {
                return Center(child: Text(textes.adminAucunResultat));
              }
              return Padding(
                padding: const EdgeInsets.fromLTRB(
                  Espacements.xl,
                  0,
                  Espacements.xl,
                  Espacements.xl,
                ),
                child: Card(
                  margin: EdgeInsets.zero,
                  color: Colors.white,
                  elevation: 1,
                  clipBehavior: Clip.antiAlias,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                    side: BorderSide(
                      color: CouleursMarque.prune.withValues(alpha: 0.08),
                    ),
                  ),
                  child: LayoutBuilder(
                    builder: (context, contraintes) => SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: ConstrainedBox(
                              constraints: BoxConstraints(
                                minWidth: contraintes.maxWidth,
                              ),
                              child: DataTable(
                                headingRowColor: const WidgetStatePropertyAll(
                                  CouleursMarque.creme,
                                ),
                                headingTextStyle: Theme.of(context)
                                    .textTheme
                                    .labelLarge
                                    ?.copyWith(
                                      color: CouleursMarque.prune,
                                      fontWeight: FontWeight.w700,
                                    ),
                                dataTextStyle: Theme.of(context)
                                    .textTheme
                                    .bodyMedium,
                                horizontalMargin: 22,
                                columnSpacing: 28,
                                dataRowMinHeight: 58,
                                dataRowMaxHeight: 76,
                                columns: widget.colonnes,
                                rows: [
                                  for (final e in visibles) widget.ligne(e),
                                ],
                              ),
                            ),
                          ),
                          if (liste.length >= limiteAdmin)
                            Padding(
                              padding: const EdgeInsets.all(Espacements.m),
                              child: Text(
                                textes.adminLimite,
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _champRecherche(AppLocalizations textes) => Card(
    margin: EdgeInsets.zero,
    elevation: 0,
    color: Colors.white,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(14),
      side: BorderSide(color: CouleursMarque.prune.withValues(alpha: 0.1)),
    ),
    child: TextField(
      controller: _recherche,
      decoration: InputDecoration(
        hintText: textes.adminRecherche,
        prefixIcon: const Icon(Icons.search),
        border: InputBorder.none,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(vertical: 15),
      ),
      onChanged: (valeur) =>
          setState(() => _requete = valeur.trim().toLowerCase()),
    ),
  );

  Widget _filtre(AppLocalizations textes, int index) => Card(
    margin: EdgeInsets.zero,
    elevation: 0,
    color: Colors.white,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(14),
      side: BorderSide(color: CouleursMarque.prune.withValues(alpha: 0.1)),
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: DropdownButton<String>(
        underline: const SizedBox.shrink(),
        value: _choix[index] ?? '',
        items: [
          DropdownMenuItem(
            value: '',
            child: Text(
              '${widget.filtres[index].libelle} : ${textes.adminTous}',
            ),
          ),
          for (final option in widget.filtres[index].options.entries)
            DropdownMenuItem(value: option.key, child: Text(option.value)),
        ],
        onChanged: (valeur) => setState(() => _choix[index] = valeur ?? ''),
      ),
    ),
  );
}
