import 'package:borrowbetter/src/shared/theme/couleurs_marque.dart';
import 'package:flutter/material.dart';

class AvatarAdmin extends StatelessWidget {
  const new({required this.nom, this.photoUrl, super.key});

  final String nom;
  final String? photoUrl;

  String get _initiales {
    final mots = nom
        .trim()
        .split(RegExp(r'\s+'))
        .where((mot) => mot.isNotEmpty);
    if (mots.isEmpty) return '?';
    final liste = mots.toList();
    return (liste.first[0] + (liste.length > 1 ? liste.last[0] : ''))
        .toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final url = photoUrl;
    if (url == null) return _InitialesAdmin(texte: _initiales);
    return ClipOval(
      child: Image.network(
        url,
        width: 36,
        height: 36,
        fit: BoxFit.cover,
        errorBuilder: (context, erreur, trace) =>
            _InitialesAdmin(texte: _initiales),
      ),
    );
  }
}

class _InitialesAdmin extends StatelessWidget {
  const new({required this.texte});

  final String texte;

  @override
  Widget build(BuildContext context) => CircleAvatar(
    radius: 18,
    backgroundColor: CouleursMarque.peche,
    foregroundColor: CouleursMarque.prune,
    child: Text(texte, style: const TextStyle(fontWeight: FontWeight.w700)),
  );
}

class VignetteAdmin extends StatelessWidget {
  const new({this.url, super.key});

  final String? url;

  @override
  Widget build(BuildContext context) {
    final fallback = ColoredBox(
      color: CouleursMarque.creme,
      child: Icon(
        Icons.inventory_2_outlined,
        color: CouleursMarque.prune.withValues(alpha: 0.65),
      ),
    );
    final imageUrl = url;
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: SizedBox(
        width: 42,
        height: 42,
        child: imageUrl == null
            ? fallback
            : Image.network(
                imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, erreur, trace) => fallback,
              ),
      ),
    );
  }
}

class PastilleStatutAdmin extends StatelessWidget {
  const new({required this.libelle, required this.statut, super.key});

  final String libelle;
  final String statut;

  @override
  Widget build(BuildContext context) {
    final (fond, texte) = switch (statut) {
      'actif' ||
      'disponible' ||
      'terminee' ||
      'traite' => (const Color(0xFFE5F5EC), const Color(0xFF23824F)),
      'suspendu' ||
      'masque' ||
      'refusee' ||
      'annulee' => (const Color(0xFFFDE9E8), const Color(0xFFC44448)),
      'acceptee' ||
      'enCours' => (const Color(0xFFE8EFFB), const Color(0xFF4969AA)),
      _ => (const Color(0xFFFFF1DA), const Color(0xFFB47515)),
    };
    return DecoratedBox(
      decoration: BoxDecoration(
        color: fond,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
        child: Text(
          libelle,
          style: Theme.of(context).textTheme.labelSmall
              ?.copyWith(color: texte, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}
