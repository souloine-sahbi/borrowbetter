abstract final class Chemins {
  static const accueil = '/';
  static const recherche = '/recherche';
  static const demandes = '/demandes';
  static const mesEmprunts = '/demandes/emprunts';
  static const demandesRecues = '/demandes/recues';
  static const notifications = '/notifications';
  static const avis = '/avis/:uid';
  static const profil = '/profil';
  static const mesObjets = '/profil/objets';
  static const modifierProfil = '/profil/modifier';
  static const parametres = '/parametres';
  static const connexion = '/connexion';
  static const suspendu = '/suspendu';
  static const inscription = '/inscription';
  static const splash = '/splash';
  static const nouvelObjet = '/objets/nouveau';
  static const signalement = '/signalement';

  /// Modèles de route : l'identifiant fait partie de l'adresse.
  static const objet = '/objet/:id';
  static const modifierObjet = '/objet/:id/modifier';
  static const demanderObjet = '/objet/:id/demander';
  static const demande = '/demande/:id';

  /// Adresses concrètes.
  static String detailObjet(String id) => '/objet/$id';
  static String editerObjet(String id) => '/objet/$id/modifier';
  static String nouvelleDemande(String objetId) => '/objet/$objetId/demander';
  static String detailDemande(String id) => '/demande/$id';
  static String avisDe(String uid) => '/avis/$uid';
  static String signalerObjet(String id) => Uri(
    path: signalement,
    queryParameters: {'type': 'objet', 'id': id},
  ).toString();
}
