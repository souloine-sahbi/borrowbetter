// freezed écrit le nom de la classe dans ses constructeurs factory.
// ignore_for_file: unnecessary_type_name_in_constructor

import 'package:borrowbetter/src/features/demandes/domain/statut_demande.dart';
import 'package:borrowbetter/src/features/objets/domain/adresse_privee.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'demande.freezed.dart';

@freezed
abstract class Demande with _$Demande {
  const factory Demande({
    required String id,
    required String objetId,
    required String objetTitre,
    required String proprietaireId,
    required String emprunteurId,
    required String emprunteurNom,
    required DateTime dateDebut,
    required DateTime dateRetourPrevue,
    required StatutDemande statut,
    required DateTime createdAt,
    required DateTime updatedAt,
    @Default('') String message,

    /// Rempli par le propriétaire à l'acceptation.
    AdressePrivee? adresseRemise,
  }) = _Demande;
}

/// Données saisies dans l'écran de demande.
@freezed
abstract class BrouillonDemande with _$BrouillonDemande {
  const factory BrouillonDemande({
    required String objetId,
    required String objetTitre,
    required String proprietaireId,
    required String emprunteurNom,
    required DateTime dateDebut,
    required DateTime dateRetourPrevue,
    @Default('') String message,
  }) = _BrouillonDemande;
}
