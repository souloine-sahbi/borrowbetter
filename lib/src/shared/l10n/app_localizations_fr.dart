// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitre => 'BorrowBetter';

  @override
  String get actionReessayer => 'Réessayer';

  @override
  String get erreurChargement => 'Impossible de charger les données.';

  @override
  String get aucunResultat => 'Aucun résultat';

  @override
  String get statutEnAttente => 'En attente';

  @override
  String get statutAcceptee => 'Acceptée';

  @override
  String get statutRefusee => 'Refusée';

  @override
  String get statutAnnulee => 'Annulée';

  @override
  String get statutEnCours => 'En cours';

  @override
  String get statutRendue => 'Rendue';

  @override
  String get navAccueil => 'Accueil';

  @override
  String get navRecherche => 'Recherche';

  @override
  String get navParametres => 'Paramètres';

  @override
  String get parametresLangue => 'Langue';

  @override
  String get parametresTheme => 'Thème';

  @override
  String get authConnexion => 'Connexion';

  @override
  String get authInscription => 'Inscription';

  @override
  String get authEmail => 'Adresse e-mail';

  @override
  String get authMotDePasse => 'Mot de passe';

  @override
  String get authNom => 'Nom complet';

  @override
  String get authPasDeCompte => 'Pas encore de compte ? S’inscrire';

  @override
  String get authDejaCompte => 'Déjà un compte ? Se connecter';

  @override
  String get authDeconnexion => 'Se déconnecter';

  @override
  String get validationObligatoire => 'Ce champ est obligatoire';

  @override
  String get validationEmail => 'Adresse e-mail invalide';

  @override
  String get validationMotDePasse => '6 caractères minimum';

  @override
  String get erreurIdentifiants => 'E-mail ou mot de passe incorrect';

  @override
  String get erreurEmailUtilise => 'Cette adresse e-mail est déjà utilisée';

  @override
  String get erreurMotDePasseFaible => 'Mot de passe trop faible';

  @override
  String get erreurReseau => 'Problème de connexion réseau';

  @override
  String get erreurInconnue => 'Une erreur est survenue, réessayez';

  @override
  String get forceFaible => 'Faible';

  @override
  String get forceMoyenne => 'Moyen';

  @override
  String get forceBonne => 'Bon';

  @override
  String get forceForte => 'Fort';

  @override
  String get forceConseil =>
      'Utilisez 8 caractères ou plus, avec majuscules, chiffres et symboles';

  @override
  String get authBienvenue => 'Bon retour !';

  @override
  String get authSousTitreConnexion => 'Connectez-vous à votre compte';

  @override
  String get authCreerTitre => 'Créez votre compte';

  @override
  String get authCreerSousTitre =>
      'Rejoignez la communauté et commencez à emprunter ou prêter.';

  @override
  String get authMotDePasseOublie => 'Mot de passe oublié ?';

  @override
  String get authContinuerGoogle => 'Continuer avec Google';

  @override
  String get authPasDeCompteQuestion => 'Pas encore de compte ?';

  @override
  String get authSInscrire => 'S’inscrire';

  @override
  String get authDejaCompteQuestion => 'Déjà un compte ?';

  @override
  String get authSeConnecter => 'Se connecter';

  @override
  String get authReinitEnvoyee => 'E-mail de réinitialisation envoyé';

  @override
  String get lieuGouvernorat => 'Gouvernorat';

  @override
  String get lieuVille => 'Ville';

  @override
  String get objetNouveau => 'Ajouter un objet';

  @override
  String get objetTitre => 'Titre de l’annonce';

  @override
  String get objetDescription => 'Description';

  @override
  String get objetCategorie => 'Catégorie';

  @override
  String get objetEtat => 'État';

  @override
  String get objetCite => 'Cité ou quartier';

  @override
  String get objetRue => 'Rue (facultatif)';

  @override
  String get objetPublier => 'Publier';

  @override
  String get objetPublie => 'Objet publié';

  @override
  String get categorieOutils => 'Outils';

  @override
  String get categorieCamping => 'Camping';

  @override
  String get categorieCuisine => 'Cuisine';

  @override
  String get categorieSport => 'Sport';

  @override
  String get categorieElectronique => 'Électronique';

  @override
  String get categorieLivres => 'Livres';

  @override
  String get categorieJeux => 'Jeux';

  @override
  String get categorieAutre => 'Autre';

  @override
  String get etatNeuf => 'Neuf';

  @override
  String get etatCommeNeuf => 'Comme neuf';

  @override
  String get etatBonEtat => 'Bon état';

  @override
  String get etatUsage => 'Usagé';

  @override
  String get erreurNonAutorise => 'Votre session a expiré';

  @override
  String get erreurIntrouvable => 'Cet objet n\'existe plus';

  @override
  String get erreurServeur => 'Service indisponible';

  @override
  String get photosAjouter => 'Ajouter des photos';

  @override
  String get photosRetirer => 'Retirer la photo';

  @override
  String get objetDetailTitre => 'Détails de l\'objet';

  @override
  String objetProposePar(String nom) {
    return 'Proposé par $nom';
  }

  @override
  String get objetDemander => 'Demander à emprunter';

  @override
  String get objetDemanderBientot => 'La demande d\'emprunt arrive bientôt.';

  @override
  String get objetProprietaire => 'Propriétaire';

  @override
  String get accueilBonjour => 'Bonjour';

  @override
  String accueilBonjourNom(String nom) {
    return 'Bonjour, $nom';
  }

  @override
  String get accueilRechercher => 'Rechercher un objet…';

  @override
  String get accueilRecents => 'Récemment ajoutés';

  @override
  String get rechercheToutes => 'Tout';

  @override
  String get rechercheFiltres => 'Filtres';

  @override
  String get rechercheReinitialiser => 'Réinitialiser le lieu';

  @override
  String get rechercheTerminer => 'Terminer';

  @override
  String get profilTitre => 'Profil';

  @override
  String get profilModifier => 'Modifier le profil';

  @override
  String get profilChangerPhoto => 'Changer la photo';

  @override
  String get profilEnregistrer => 'Enregistrer';

  @override
  String get profilEchec => 'Enregistrement impossible. Réessayez.';

  @override
  String get profilLieu => 'Zone';

  @override
  String get profilLieuVide => 'Non renseignée';

  @override
  String get barreAccueil => 'Accueil';

  @override
  String get barreRecherche => 'Recherche';

  @override
  String get barreAjouter => 'Ajouter un objet';

  @override
  String get barreDemandes => 'Demandes';

  @override
  String get barreProfil => 'Profil';

  @override
  String get bientotMessage => 'Cette section arrive bientôt.';

  @override
  String get tiroirMenu => 'Menu';

  @override
  String get tiroirAide => 'Aide';

  @override
  String get tiroirAideTexte =>
      'Pour publier un objet, touchez le bouton + de la barre du bas. Pour emprunter, ouvrez la fiche d\'un objet.';

  @override
  String get tiroirFermer => 'Fermer';

  @override
  String get tarifGratuit => 'Gratuit';

  @override
  String get tarifPrix => 'Prix (DT)';

  @override
  String get tarifUnite => 'Par';

  @override
  String get tarifPrixInvalide => 'Saisissez un prix supérieur à 0';

  @override
  String get tarifPrixTropEleve => 'Prix trop élevé';

  @override
  String get tarifUniteManquante => 'Choisissez une unité';

  @override
  String get uniteHeure => 'heure';

  @override
  String get uniteJour => 'jour';

  @override
  String get uniteSemaine => 'semaine';

  @override
  String get uniteMois => 'mois';

  @override
  String tarifPrixUnite(String prix, String unite) {
    return '$prix DT / $unite';
  }

  @override
  String get objetModifierTitre => 'Modifier l\'objet';

  @override
  String get objetModifier => 'Modifier';

  @override
  String get objetEchecModification => 'Modification impossible. Réessayez.';

  @override
  String get traductionTraduire => 'Traduire';

  @override
  String get traductionTraduitAuto => 'Traduit automatiquement';

  @override
  String get traductionVoirOriginal => 'Voir l\'original';

  @override
  String get traductionEchec =>
      'Traduction impossible. Le texte original reste affiché.';

  @override
  String get traductionReessayer => 'Réessayer';

  @override
  String get signalementTitre => 'Signaler';

  @override
  String get signalementSignaler => 'Signaler cet objet';

  @override
  String get signalementMotif => 'Motif';

  @override
  String get signalementDescription => 'Description';

  @override
  String get signalementQuestion => 'Pourquoi signalez-vous cet objet ?';

  @override
  String get signalementDetails => 'Détails (facultatif)';

  @override
  String get signalementDetailsAutre => 'Précisez le motif';

  @override
  String get signalementEnvoyer => 'Envoyer le signalement';

  @override
  String get signalementMerci => 'Merci, votre signalement a été envoyé.';

  @override
  String get signalementEchec => 'Envoi impossible. Réessayez.';

  @override
  String get signalementMotifObligatoire => 'Choisissez un motif';

  @override
  String get signalementDescriptionCourte => '10 caractères minimum';

  @override
  String get signalementDescriptionLongue => '500 caractères maximum';

  @override
  String get motifContenu => 'Contenu inapproprié';

  @override
  String get motifArnaque => 'Arnaque ou fraude';

  @override
  String get motifInexistant => 'Objet inexistant ou trompeur';

  @override
  String get motifComportement => 'Comportement problématique';

  @override
  String get motifAutre => 'Autre';

  @override
  String get iaBouton => 'Remplir à partir de la photo';

  @override
  String get iaPhotoRequise => 'Ajoutez d\'abord une photo';

  @override
  String get iaIndice => 'Quelques mots (facultatif)';

  @override
  String get iaBandeau => 'Suggestion IA, à vérifier avant de publier';

  @override
  String get iaConfidTitre => 'Analyse de la photo';

  @override
  String get iaConfidTexte =>
      'La photo est envoyée à Google (Gemini) pour proposer une fiche. Vous pouvez tout modifier avant de publier. Ce bouton est facultatif.';

  @override
  String get iaAccepter => 'Continuer';

  @override
  String get iaRefuser => 'Annuler';

  @override
  String get iaEchec =>
      'Suggestion indisponible. Remplissez la fiche à la main.';

  @override
  String get parametresAPropos => 'À propos de BorrowBetter';

  @override
  String get aProposTitre => 'BorrowBetter';

  @override
  String get aProposSlogan =>
      'Empruntez ce dont vous avez besoin, partagez ce que vous avez.';

  @override
  String get aProposTexte =>
      'BorrowBetter met en relation des particuliers pour prêter et emprunter des objets du quotidien : perceuse, tente, livres, matériel de sport... Moins de dépenses, moins de gaspillage, plus d\'entraide.';

  @override
  String aProposVersion(String version) {
    return 'Version $version';
  }

  @override
  String get aProposFermer => 'Fermer';

  @override
  String get profilMesEmprunts => 'Mes emprunts';

  @override
  String get profilMesObjets => 'Mes objets';

  @override
  String get erreurDatesInvalides => 'Les dates choisies ne sont pas valides.';

  @override
  String get erreurConflitDisponibilite =>
      'Ces dates sont déjà prises pour cet objet.';

  @override
  String get demandeTitre => 'Demande d\'emprunt';

  @override
  String get demandePeriode => 'Période d\'emprunt';

  @override
  String get demandePeriodeChoisir => 'Choisir les dates';

  @override
  String get demandePeriodeObligatoire =>
      'Choisissez les dates de début et de retour';

  @override
  String demandePeriodeResume(String debut, String fin) {
    return 'Du $debut au $fin';
  }

  @override
  String demandeNbJours(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n jours',
      one: '1 jour',
    );
    return '$_temp0';
  }

  @override
  String get demandeMessage => 'Message au propriétaire (facultatif)';

  @override
  String get demandeEnvoyer => 'Envoyer la demande';

  @override
  String get demandeEnvoyee => 'Demande envoyée';

  @override
  String get detailDemandeTitre => 'Détails de la demande';

  @override
  String get demandeObjet => 'Objet';

  @override
  String get demandeEmprunteur => 'Emprunteur';

  @override
  String get demandeDates => 'Dates';

  @override
  String get demandeAdresse => 'Adresse de remise';

  @override
  String get demandeAccepter => 'Accepter';

  @override
  String get demandeRefuser => 'Refuser';

  @override
  String get demandeAnnuler => 'Annuler la demande';

  @override
  String get demandeMarquerRemis => 'Marquer comme remis';

  @override
  String get demandeMarquerRendu => 'Marquer comme rendu';

  @override
  String get demandeConfirmerRefuser => 'Refuser cette demande ?';

  @override
  String get demandeConfirmerAnnuler => 'Annuler cette demande ?';

  @override
  String get demandeConfirmer => 'Confirmer';

  @override
  String get demandeRetour => 'Retour';

  @override
  String get demandesActifs => 'Actifs';

  @override
  String get demandesHistorique => 'Historique';

  @override
  String get demandesVideEmpruntsActifs =>
      'Aucun emprunt en cours. Trouvez un objet et envoyez une demande.';

  @override
  String get demandesVideEmpruntsHistorique =>
      'Aucun emprunt terminé pour le moment.';

  @override
  String get demandesVideRecuesActives =>
      'Aucune demande reçue pour vos objets.';

  @override
  String get demandesVideRecuesHistorique =>
      'Aucune demande dans l\'historique.';

  @override
  String get notifTitre => 'Notifications';

  @override
  String get notifToutLu => 'Tout marquer comme lu';

  @override
  String get notifVide => 'Aucune notification pour le moment.';

  @override
  String get notifPushVoir => 'Voir';

  @override
  String notifMessage(String type, String nom, String objet) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'nouvelleDemande': '$nom souhaite emprunter « $objet »',
      'acceptee': '$nom a accepté votre demande pour « $objet »',
      'refusee': '$nom a refusé votre demande pour « $objet »',
      'annulee': '$nom a annulé sa demande pour « $objet »',
      'enCours': '$nom a confirmé la remise de « $objet »',
      'terminee': '$nom a confirmé le retour de « $objet »',
      'avisRecu': '$nom a laissé un avis sur « $objet »',
      'other': 'Mise à jour de « $objet »',
    });
    return '$_temp0';
  }

  @override
  String get erreurAvisDejaDonne =>
      'Vous avez déjà laissé un avis pour ce prêt.';

  @override
  String get avisTitre => 'Avis';

  @override
  String get avisLaisser => 'Laisser un avis';

  @override
  String get avisVotreNote => 'Votre note';

  @override
  String get avisCommentaire => 'Commentaire (facultatif)';

  @override
  String get avisEnvoyer => 'Envoyer l\'avis';

  @override
  String get avisNoteObligatoire => 'Choisissez une note de 1 à 5';

  @override
  String get avisMerci => 'Merci pour votre avis';

  @override
  String get avisDejaDonne => 'Vous avez noté ce prêt';

  @override
  String get avisEmprunteur => 'Avis de l\'emprunteur';

  @override
  String get avisAucun => 'Pas encore d\'avis';

  @override
  String get avisRecus => 'Avis reçus';

  @override
  String get avisVide => 'Aucun avis pour le moment.';

  @override
  String avisNote(String note) {
    return '$note sur 5';
  }

  @override
  String avisNb(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n avis',
      one: '1 avis',
      zero: 'Aucun avis',
    );
    return '$_temp0';
  }

  @override
  String get adminTitre => 'BorrowBetter Administration';

  @override
  String get adminConnexionTitre => 'Espace administrateur';

  @override
  String get adminAccesRefuse => 'Accès refusé';

  @override
  String get adminAccesRefuseTexte =>
      'Ce compte n\'est pas autorisé à utiliser l\'espace administrateur.';

  @override
  String get adminMenuTableau => 'Tableau de bord';

  @override
  String get adminMenuUtilisateurs => 'Utilisateurs';

  @override
  String get adminMenuObjets => 'Objets';

  @override
  String get adminMenuDemandes => 'Demandes';

  @override
  String get adminMenuSignalements => 'Signalements';

  @override
  String get adminMenuRapports => 'Rapports';

  @override
  String get adminRecherche => 'Rechercher';

  @override
  String get adminTous => 'Tous';

  @override
  String get adminAucunResultat => 'Aucun résultat';

  @override
  String get adminLimite =>
      'Seuls les 200 éléments les plus récents sont affichés.';

  @override
  String get adminColStatut => 'Statut';

  @override
  String get adminColDate => 'Date';

  @override
  String get adminColActions => 'Actions';

  @override
  String get adminColCible => 'Cible';

  @override
  String get adminStatutActif => 'Actif';

  @override
  String get adminStatutSuspendu => 'Suspendu';

  @override
  String get adminSuspendre => 'Suspendre';

  @override
  String get adminReactiver => 'Réactiver';

  @override
  String get adminMasquer => 'Masquer';

  @override
  String get adminRetablir => 'Rétablir';

  @override
  String get adminObjetDisponible => 'Disponible';

  @override
  String get adminObjetIndisponible => 'Indisponible';

  @override
  String get adminObjetModeration => 'En modération';

  @override
  String get adminObjetMasque => 'Masqué';

  @override
  String get adminSignalementOuvert => 'Ouvert';

  @override
  String get adminSignalementTraite => 'Traité';

  @override
  String get adminMarquerTraite => 'Marquer comme traité';

  @override
  String get adminRouvrir => 'Rouvrir';

  @override
  String get adminCibleObjet => 'Objet';

  @override
  String get adminCibleUtilisateur => 'Utilisateur';

  @override
  String get adminConfirmerQuestion => 'Confirmer cette action ?';

  @override
  String get adminActionFaite => 'Action enregistrée';

  @override
  String get adminStatUtilisateurs => 'Utilisateurs';

  @override
  String get adminStatObjets => 'Objets';

  @override
  String get adminStatEnAttente => 'Demandes en attente';

  @override
  String get adminStatTerminees => 'Prêts terminés';

  @override
  String get adminStatSignalements => 'Signalements ouverts';

  @override
  String get adminRapportCategories => 'Objets par catégorie';

  @override
  String get adminRapportDemandes => 'Demandes par statut';

  @override
  String get adminActiviteRecente => 'Activité des demandes — 6 derniers mois';

  @override
  String get suspenduTitre => 'Compte suspendu';

  @override
  String get suspenduTexte =>
      'Votre compte a été suspendu par un administrateur.';

  @override
  String get demandesRecues => 'Demandes reçues';

  @override
  String get mesObjetsVides => 'Aucun objet publié pour le moment.';
}
