import 'package:borrowbetter/src/features/demandes/domain/demande.dart';

enum ErreurDates { debutPasse, retourAvantDebut }

/// Garde seulement l'année, le mois et le jour.
DateTime jourSeul(DateTime date) => DateTime(date.year, date.month, date.day);

ErreurDates? validerDates({
  required DateTime debut,
  required DateTime retour,
  required DateTime aujourdhui,
}) {
  final d = jourSeul(debut);
  final r = jourSeul(retour);
  if (d.isBefore(jourSeul(aujourdhui))) return ErreurDates.debutPasse;
  if (r.isBefore(d)) return ErreurDates.retourAvantDebut;
  return null;
}

/// Deux périodes se chevauchent si elles partagent au moins un jour
/// (bornes incluses).
bool periodesSeChevauchent(
  DateTime debutA,
  DateTime finA,
  DateTime debutB,
  DateTime finB,
) {
  final a1 = jourSeul(debutA);
  final a2 = jourSeul(finA);
  final b1 = jourSeul(debutB);
  final b2 = jourSeul(finB);
  return !a1.isAfter(b2) && !b1.isAfter(a2);
}

/// Vrai si [candidate] chevauche l'une des [autres] (hors elle-même).
bool chevaucheUneAutre(Demande candidate, Iterable<Demande> autres) => autres
    .where((autre) => autre.id != candidate.id)
    .any(
      (autre) => periodesSeChevauchent(
        candidate.dateDebut,
        candidate.dateRetourPrevue,
        autre.dateDebut,
        autre.dateRetourPrevue,
      ),
    );
