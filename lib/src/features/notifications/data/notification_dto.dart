import 'package:borrowbetter/src/features/notifications/domain/notification_app.dart';
import 'package:borrowbetter/src/features/notifications/domain/type_notification.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class NotificationDto {
  const new({
    this.destinataireId,
    this.type,
    this.demandeId,
    this.objetTitre,
    this.acteurNom,
    this.lu,
    this.creeLe,
  });

  final String? destinataireId;
  final String? type;
  final String? demandeId;
  final String? objetTitre;
  final String? acteurNom;
  final bool? lu;
  final DateTime? creeLe;

  NotificationApp? versDomaine(String id) {
    final typeConnu = TypeNotification.values.asNameMap()[type];
    final demande = demandeId;
    if (typeConnu == null || demande == null || demande.isEmpty) return null;
    return NotificationApp(
      id: id,
      destinataireId: destinataireId ?? '',
      type: typeConnu,
      demandeId: demande,
      objetTitre: objetTitre ?? '',
      acteurNom: acteurNom ?? '',
      lu: lu ?? false,
      creeLe: creeLe ?? DateTime.now(),
    );
  }
}

String? _texte(Object? valeur) => valeur is String ? valeur : null;

NotificationDto notificationDtoDepuisMap(Map<String, dynamic> map) {
  final lu = map['lu'];
  final creeLe = map['creeLe'];
  return NotificationDto(
    destinataireId: _texte(map['destinataireId']),
    type: _texte(map['type']),
    demandeId: _texte(map['demandeId']),
    objetTitre: _texte(map['objetTitre']),
    acteurNom: _texte(map['acteurNom']),
    lu: lu is bool ? lu : null,
    creeLe: creeLe is Timestamp ? creeLe.toDate() : null,
  );
}
