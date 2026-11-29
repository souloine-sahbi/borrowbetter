import 'package:borrowbetter/src/features/avis/domain/calcul_avis.dart';
import 'package:borrowbetter/src/shared/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class Etoiles extends StatelessWidget {
  const new({required this.note, this.onChanged, this.taille = 20, super.key});

  final int note;
  final ValueChanged<int>? onChanged;
  final double taille;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textes = AppLocalizations.of(context);
    final etoiles = <Widget>[];
    for (var i = 1; i <= noteMax; i++) {
      final icone = Icon(
        i <= note ? Icons.star : Icons.star_border,
        size: taille,
        color: scheme.primary,
      );
      etoiles.add(
        onChanged == null
            ? icone
            : IconButton(
                tooltip: textes.avisNote('$i'),
                icon: icone,
                onPressed: () => onChanged!(i),
              ),
      );
    }
    return Semantics(
      label: textes.avisNote('$note'),
      child: ExcludeSemantics(
        child: Row(mainAxisSize: MainAxisSize.min, children: etoiles),
      ),
    );
  }
}
