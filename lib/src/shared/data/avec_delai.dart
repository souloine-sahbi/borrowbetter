import 'package:borrowbetter/src/shared/domain/failure.dart';

const delaiEcriture = Duration(seconds: 15);

/// Termine le chargement si une écriture Firestore reste en attente hors ligne.
///
/// Firestore peut garder l'écriture en file et l'envoyer au retour du réseau.
/// Un nouvel essai peut donc créer un doublon pour une opération de création.
Future<T> avecDelai<T>(Future<T> operation) => operation.timeout(
  delaiEcriture,
  onTimeout: () => throw const PasDeReseau(),
);
