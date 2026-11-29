import 'package:borrowbetter/src/features/demandes/domain/statut_demande.dart';
import 'package:borrowbetter/src/features/objets/domain/objet.dart';

typedef StatistiquesAdmin = ({
  int utilisateurs,
  int objets,
  int signalementsOuverts,
  List<(DateTime, int)> activiteDemandes,
  Map<CategorieObjet, int> parCategorie,
  Map<StatutDemande, int> parStatutDemande,
});
