// Freezed écrit le nom de la classe dans ses constructeurs factory.
// ignore_for_file: unnecessary_type_name_in_constructor

import 'package:freezed_annotation/freezed_annotation.dart';

part 'avis.freezed.dart';

@freezed
abstract class Avis with _$Avis {
  const factory Avis({
    required String id,
    required String demandeId,
    required String auteurId,
    required String auteurNom,
    required String destinataireId,
    required String objetTitre,
    required int note,
    required DateTime creeLe,
    @Default('') String commentaire,
  }) = _Avis;
}

@freezed
abstract class BrouillonAvis with _$BrouillonAvis {
  const factory BrouillonAvis({
    required String demandeId,
    required String destinataireId,
    required String auteurNom,
    required String objetTitre,
    required int note,
    @Default('') String commentaire,
  }) = _BrouillonAvis;
}
