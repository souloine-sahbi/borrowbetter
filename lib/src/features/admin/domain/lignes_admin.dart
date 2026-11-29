// freezed écrit le nom de la classe dans ses constructeurs factory.
// ignore_for_file: unnecessary_type_name_in_constructor

import 'package:borrowbetter/src/features/demandes/domain/statut_demande.dart';
import 'package:borrowbetter/src/features/objets/domain/objet.dart';
import 'package:borrowbetter/src/features/profil/domain/utilisateur.dart';
import 'package:borrowbetter/src/features/signalement/domain/signalement.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'lignes_admin.freezed.dart';

enum StatutSignalement { ouvert, traite }

@freezed
abstract class LigneUtilisateur with _$LigneUtilisateur {
  const factory LigneUtilisateur({
    required String uid,
    required String nom,
    required String email,
    required StatutCompte statut,
    required DateTime creeLe,
    String? photoUrl,
  }) = _LigneUtilisateur;
}

@freezed
abstract class LigneObjet with _$LigneObjet {
  const factory LigneObjet({
    required String id,
    required String titre,
    required String proprietaireNom,
    required CategorieObjet categorie,
    required StatutObjet statut,
    required DateTime creeLe,
    String? imageUrl,
  }) = _LigneObjet;
}

@freezed
abstract class LigneDemande with _$LigneDemande {
  const factory LigneDemande({
    required String id,
    required String objetTitre,
    required String emprunteurNom,
    required StatutDemande statut,
    required DateTime dateDebut,
    required DateTime dateRetourPrevue,
  }) = _LigneDemande;
}

@freezed
abstract class LigneSignalement with _$LigneSignalement {
  const factory LigneSignalement({
    required String id,
    required CibleSignalement cible,
    required String cibleId,
    required MotifSignalement motif,
    required String description,
    required StatutSignalement statut,
    required DateTime creeLe,
  }) = _LigneSignalement;
}
