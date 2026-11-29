import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('fr'),
  ];

  /// No description provided for @appTitre.
  ///
  /// In fr, this message translates to:
  /// **'BorrowBetter'**
  String get appTitre;

  /// No description provided for @actionReessayer.
  ///
  /// In fr, this message translates to:
  /// **'Réessayer'**
  String get actionReessayer;

  /// No description provided for @erreurChargement.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de charger les données.'**
  String get erreurChargement;

  /// No description provided for @aucunResultat.
  ///
  /// In fr, this message translates to:
  /// **'Aucun résultat'**
  String get aucunResultat;

  /// No description provided for @statutEnAttente.
  ///
  /// In fr, this message translates to:
  /// **'En attente'**
  String get statutEnAttente;

  /// No description provided for @statutAcceptee.
  ///
  /// In fr, this message translates to:
  /// **'Acceptée'**
  String get statutAcceptee;

  /// No description provided for @statutRefusee.
  ///
  /// In fr, this message translates to:
  /// **'Refusée'**
  String get statutRefusee;

  /// No description provided for @statutAnnulee.
  ///
  /// In fr, this message translates to:
  /// **'Annulée'**
  String get statutAnnulee;

  /// No description provided for @statutEnCours.
  ///
  /// In fr, this message translates to:
  /// **'En cours'**
  String get statutEnCours;

  /// No description provided for @statutRendue.
  ///
  /// In fr, this message translates to:
  /// **'Rendue'**
  String get statutRendue;

  /// No description provided for @navAccueil.
  ///
  /// In fr, this message translates to:
  /// **'Accueil'**
  String get navAccueil;

  /// No description provided for @navRecherche.
  ///
  /// In fr, this message translates to:
  /// **'Recherche'**
  String get navRecherche;

  /// No description provided for @navParametres.
  ///
  /// In fr, this message translates to:
  /// **'Paramètres'**
  String get navParametres;

  /// No description provided for @parametresLangue.
  ///
  /// In fr, this message translates to:
  /// **'Langue'**
  String get parametresLangue;

  /// No description provided for @parametresTheme.
  ///
  /// In fr, this message translates to:
  /// **'Thème'**
  String get parametresTheme;

  /// No description provided for @authConnexion.
  ///
  /// In fr, this message translates to:
  /// **'Connexion'**
  String get authConnexion;

  /// No description provided for @authInscription.
  ///
  /// In fr, this message translates to:
  /// **'Inscription'**
  String get authInscription;

  /// No description provided for @authEmail.
  ///
  /// In fr, this message translates to:
  /// **'Adresse e-mail'**
  String get authEmail;

  /// No description provided for @authMotDePasse.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe'**
  String get authMotDePasse;

  /// No description provided for @authNom.
  ///
  /// In fr, this message translates to:
  /// **'Nom complet'**
  String get authNom;

  /// No description provided for @authPasDeCompte.
  ///
  /// In fr, this message translates to:
  /// **'Pas encore de compte ? S’inscrire'**
  String get authPasDeCompte;

  /// No description provided for @authDejaCompte.
  ///
  /// In fr, this message translates to:
  /// **'Déjà un compte ? Se connecter'**
  String get authDejaCompte;

  /// No description provided for @authDeconnexion.
  ///
  /// In fr, this message translates to:
  /// **'Se déconnecter'**
  String get authDeconnexion;

  /// No description provided for @validationObligatoire.
  ///
  /// In fr, this message translates to:
  /// **'Ce champ est obligatoire'**
  String get validationObligatoire;

  /// No description provided for @validationEmail.
  ///
  /// In fr, this message translates to:
  /// **'Adresse e-mail invalide'**
  String get validationEmail;

  /// No description provided for @validationMotDePasse.
  ///
  /// In fr, this message translates to:
  /// **'6 caractères minimum'**
  String get validationMotDePasse;

  /// No description provided for @erreurIdentifiants.
  ///
  /// In fr, this message translates to:
  /// **'E-mail ou mot de passe incorrect'**
  String get erreurIdentifiants;

  /// No description provided for @erreurEmailUtilise.
  ///
  /// In fr, this message translates to:
  /// **'Cette adresse e-mail est déjà utilisée'**
  String get erreurEmailUtilise;

  /// No description provided for @erreurMotDePasseFaible.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe trop faible'**
  String get erreurMotDePasseFaible;

  /// No description provided for @erreurReseau.
  ///
  /// In fr, this message translates to:
  /// **'Problème de connexion réseau'**
  String get erreurReseau;

  /// No description provided for @erreurInconnue.
  ///
  /// In fr, this message translates to:
  /// **'Une erreur est survenue, réessayez'**
  String get erreurInconnue;

  /// No description provided for @forceFaible.
  ///
  /// In fr, this message translates to:
  /// **'Faible'**
  String get forceFaible;

  /// No description provided for @forceMoyenne.
  ///
  /// In fr, this message translates to:
  /// **'Moyen'**
  String get forceMoyenne;

  /// No description provided for @forceBonne.
  ///
  /// In fr, this message translates to:
  /// **'Bon'**
  String get forceBonne;

  /// No description provided for @forceForte.
  ///
  /// In fr, this message translates to:
  /// **'Fort'**
  String get forceForte;

  /// No description provided for @forceConseil.
  ///
  /// In fr, this message translates to:
  /// **'Utilisez 8 caractères ou plus, avec majuscules, chiffres et symboles'**
  String get forceConseil;

  /// No description provided for @authBienvenue.
  ///
  /// In fr, this message translates to:
  /// **'Bon retour !'**
  String get authBienvenue;

  /// No description provided for @authSousTitreConnexion.
  ///
  /// In fr, this message translates to:
  /// **'Connectez-vous à votre compte'**
  String get authSousTitreConnexion;

  /// No description provided for @authCreerTitre.
  ///
  /// In fr, this message translates to:
  /// **'Créez votre compte'**
  String get authCreerTitre;

  /// No description provided for @authCreerSousTitre.
  ///
  /// In fr, this message translates to:
  /// **'Rejoignez la communauté et commencez à emprunter ou prêter.'**
  String get authCreerSousTitre;

  /// No description provided for @authMotDePasseOublie.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe oublié ?'**
  String get authMotDePasseOublie;

  /// No description provided for @authContinuerGoogle.
  ///
  /// In fr, this message translates to:
  /// **'Continuer avec Google'**
  String get authContinuerGoogle;

  /// No description provided for @authPasDeCompteQuestion.
  ///
  /// In fr, this message translates to:
  /// **'Pas encore de compte ?'**
  String get authPasDeCompteQuestion;

  /// No description provided for @authSInscrire.
  ///
  /// In fr, this message translates to:
  /// **'S’inscrire'**
  String get authSInscrire;

  /// No description provided for @authDejaCompteQuestion.
  ///
  /// In fr, this message translates to:
  /// **'Déjà un compte ?'**
  String get authDejaCompteQuestion;

  /// No description provided for @authSeConnecter.
  ///
  /// In fr, this message translates to:
  /// **'Se connecter'**
  String get authSeConnecter;

  /// No description provided for @authReinitEnvoyee.
  ///
  /// In fr, this message translates to:
  /// **'E-mail de réinitialisation envoyé'**
  String get authReinitEnvoyee;

  /// No description provided for @lieuGouvernorat.
  ///
  /// In fr, this message translates to:
  /// **'Gouvernorat'**
  String get lieuGouvernorat;

  /// No description provided for @lieuVille.
  ///
  /// In fr, this message translates to:
  /// **'Ville'**
  String get lieuVille;

  /// No description provided for @objetNouveau.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter un objet'**
  String get objetNouveau;

  /// No description provided for @objetTitre.
  ///
  /// In fr, this message translates to:
  /// **'Titre de l’annonce'**
  String get objetTitre;

  /// No description provided for @objetDescription.
  ///
  /// In fr, this message translates to:
  /// **'Description'**
  String get objetDescription;

  /// No description provided for @objetCategorie.
  ///
  /// In fr, this message translates to:
  /// **'Catégorie'**
  String get objetCategorie;

  /// No description provided for @objetEtat.
  ///
  /// In fr, this message translates to:
  /// **'État'**
  String get objetEtat;

  /// No description provided for @objetCite.
  ///
  /// In fr, this message translates to:
  /// **'Cité ou quartier'**
  String get objetCite;

  /// No description provided for @objetRue.
  ///
  /// In fr, this message translates to:
  /// **'Rue (facultatif)'**
  String get objetRue;

  /// No description provided for @objetPublier.
  ///
  /// In fr, this message translates to:
  /// **'Publier'**
  String get objetPublier;

  /// No description provided for @objetPublie.
  ///
  /// In fr, this message translates to:
  /// **'Objet publié'**
  String get objetPublie;

  /// No description provided for @categorieOutils.
  ///
  /// In fr, this message translates to:
  /// **'Outils'**
  String get categorieOutils;

  /// No description provided for @categorieCamping.
  ///
  /// In fr, this message translates to:
  /// **'Camping'**
  String get categorieCamping;

  /// No description provided for @categorieCuisine.
  ///
  /// In fr, this message translates to:
  /// **'Cuisine'**
  String get categorieCuisine;

  /// No description provided for @categorieSport.
  ///
  /// In fr, this message translates to:
  /// **'Sport'**
  String get categorieSport;

  /// No description provided for @categorieElectronique.
  ///
  /// In fr, this message translates to:
  /// **'Électronique'**
  String get categorieElectronique;

  /// No description provided for @categorieLivres.
  ///
  /// In fr, this message translates to:
  /// **'Livres'**
  String get categorieLivres;

  /// No description provided for @categorieJeux.
  ///
  /// In fr, this message translates to:
  /// **'Jeux'**
  String get categorieJeux;

  /// No description provided for @categorieAutre.
  ///
  /// In fr, this message translates to:
  /// **'Autre'**
  String get categorieAutre;

  /// No description provided for @etatNeuf.
  ///
  /// In fr, this message translates to:
  /// **'Neuf'**
  String get etatNeuf;

  /// No description provided for @etatCommeNeuf.
  ///
  /// In fr, this message translates to:
  /// **'Comme neuf'**
  String get etatCommeNeuf;

  /// No description provided for @etatBonEtat.
  ///
  /// In fr, this message translates to:
  /// **'Bon état'**
  String get etatBonEtat;

  /// No description provided for @etatUsage.
  ///
  /// In fr, this message translates to:
  /// **'Usagé'**
  String get etatUsage;

  /// No description provided for @erreurNonAutorise.
  ///
  /// In fr, this message translates to:
  /// **'Votre session a expiré'**
  String get erreurNonAutorise;

  /// No description provided for @erreurIntrouvable.
  ///
  /// In fr, this message translates to:
  /// **'Cet objet n\'existe plus'**
  String get erreurIntrouvable;

  /// No description provided for @erreurServeur.
  ///
  /// In fr, this message translates to:
  /// **'Service indisponible'**
  String get erreurServeur;

  /// No description provided for @photosAjouter.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter des photos'**
  String get photosAjouter;

  /// No description provided for @photosRetirer.
  ///
  /// In fr, this message translates to:
  /// **'Retirer la photo'**
  String get photosRetirer;

  /// No description provided for @objetDetailTitre.
  ///
  /// In fr, this message translates to:
  /// **'Détails de l\'objet'**
  String get objetDetailTitre;

  /// No description provided for @objetProposePar.
  ///
  /// In fr, this message translates to:
  /// **'Proposé par {nom}'**
  String objetProposePar(String nom);

  /// No description provided for @objetDemander.
  ///
  /// In fr, this message translates to:
  /// **'Demander à emprunter'**
  String get objetDemander;

  /// No description provided for @objetDemanderBientot.
  ///
  /// In fr, this message translates to:
  /// **'La demande d\'emprunt arrive bientôt.'**
  String get objetDemanderBientot;

  /// No description provided for @objetProprietaire.
  ///
  /// In fr, this message translates to:
  /// **'Propriétaire'**
  String get objetProprietaire;

  /// No description provided for @accueilBonjour.
  ///
  /// In fr, this message translates to:
  /// **'Bonjour'**
  String get accueilBonjour;

  /// No description provided for @accueilBonjourNom.
  ///
  /// In fr, this message translates to:
  /// **'Bonjour, {nom}'**
  String accueilBonjourNom(String nom);

  /// No description provided for @accueilRechercher.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher un objet…'**
  String get accueilRechercher;

  /// No description provided for @accueilRecents.
  ///
  /// In fr, this message translates to:
  /// **'Récemment ajoutés'**
  String get accueilRecents;

  /// No description provided for @rechercheToutes.
  ///
  /// In fr, this message translates to:
  /// **'Tout'**
  String get rechercheToutes;

  /// No description provided for @rechercheFiltres.
  ///
  /// In fr, this message translates to:
  /// **'Filtres'**
  String get rechercheFiltres;

  /// No description provided for @rechercheReinitialiser.
  ///
  /// In fr, this message translates to:
  /// **'Réinitialiser le lieu'**
  String get rechercheReinitialiser;

  /// No description provided for @rechercheTerminer.
  ///
  /// In fr, this message translates to:
  /// **'Terminer'**
  String get rechercheTerminer;

  /// No description provided for @profilTitre.
  ///
  /// In fr, this message translates to:
  /// **'Profil'**
  String get profilTitre;

  /// No description provided for @profilModifier.
  ///
  /// In fr, this message translates to:
  /// **'Modifier le profil'**
  String get profilModifier;

  /// No description provided for @profilChangerPhoto.
  ///
  /// In fr, this message translates to:
  /// **'Changer la photo'**
  String get profilChangerPhoto;

  /// No description provided for @profilEnregistrer.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer'**
  String get profilEnregistrer;

  /// No description provided for @profilEchec.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrement impossible. Réessayez.'**
  String get profilEchec;

  /// No description provided for @profilLieu.
  ///
  /// In fr, this message translates to:
  /// **'Zone'**
  String get profilLieu;

  /// No description provided for @profilLieuVide.
  ///
  /// In fr, this message translates to:
  /// **'Non renseignée'**
  String get profilLieuVide;

  /// No description provided for @barreAccueil.
  ///
  /// In fr, this message translates to:
  /// **'Accueil'**
  String get barreAccueil;

  /// No description provided for @barreRecherche.
  ///
  /// In fr, this message translates to:
  /// **'Recherche'**
  String get barreRecherche;

  /// No description provided for @barreAjouter.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter un objet'**
  String get barreAjouter;

  /// No description provided for @barreDemandes.
  ///
  /// In fr, this message translates to:
  /// **'Demandes'**
  String get barreDemandes;

  /// No description provided for @barreProfil.
  ///
  /// In fr, this message translates to:
  /// **'Profil'**
  String get barreProfil;

  /// No description provided for @bientotMessage.
  ///
  /// In fr, this message translates to:
  /// **'Cette section arrive bientôt.'**
  String get bientotMessage;

  /// No description provided for @tiroirMenu.
  ///
  /// In fr, this message translates to:
  /// **'Menu'**
  String get tiroirMenu;

  /// No description provided for @tiroirAide.
  ///
  /// In fr, this message translates to:
  /// **'Aide'**
  String get tiroirAide;

  /// No description provided for @tiroirAideTexte.
  ///
  /// In fr, this message translates to:
  /// **'Pour publier un objet, touchez le bouton + de la barre du bas. Pour emprunter, ouvrez la fiche d\'un objet.'**
  String get tiroirAideTexte;

  /// No description provided for @tiroirFermer.
  ///
  /// In fr, this message translates to:
  /// **'Fermer'**
  String get tiroirFermer;

  /// No description provided for @tarifGratuit.
  ///
  /// In fr, this message translates to:
  /// **'Gratuit'**
  String get tarifGratuit;

  /// No description provided for @tarifPrix.
  ///
  /// In fr, this message translates to:
  /// **'Prix (DT)'**
  String get tarifPrix;

  /// No description provided for @tarifUnite.
  ///
  /// In fr, this message translates to:
  /// **'Par'**
  String get tarifUnite;

  /// No description provided for @tarifPrixInvalide.
  ///
  /// In fr, this message translates to:
  /// **'Saisissez un prix supérieur à 0'**
  String get tarifPrixInvalide;

  /// No description provided for @tarifPrixTropEleve.
  ///
  /// In fr, this message translates to:
  /// **'Prix trop élevé'**
  String get tarifPrixTropEleve;

  /// No description provided for @tarifUniteManquante.
  ///
  /// In fr, this message translates to:
  /// **'Choisissez une unité'**
  String get tarifUniteManquante;

  /// No description provided for @uniteHeure.
  ///
  /// In fr, this message translates to:
  /// **'heure'**
  String get uniteHeure;

  /// No description provided for @uniteJour.
  ///
  /// In fr, this message translates to:
  /// **'jour'**
  String get uniteJour;

  /// No description provided for @uniteSemaine.
  ///
  /// In fr, this message translates to:
  /// **'semaine'**
  String get uniteSemaine;

  /// No description provided for @uniteMois.
  ///
  /// In fr, this message translates to:
  /// **'mois'**
  String get uniteMois;

  /// No description provided for @tarifPrixUnite.
  ///
  /// In fr, this message translates to:
  /// **'{prix} DT / {unite}'**
  String tarifPrixUnite(String prix, String unite);

  /// No description provided for @objetModifierTitre.
  ///
  /// In fr, this message translates to:
  /// **'Modifier l\'objet'**
  String get objetModifierTitre;

  /// No description provided for @objetModifier.
  ///
  /// In fr, this message translates to:
  /// **'Modifier'**
  String get objetModifier;

  /// No description provided for @objetEchecModification.
  ///
  /// In fr, this message translates to:
  /// **'Modification impossible. Réessayez.'**
  String get objetEchecModification;

  /// No description provided for @traductionTraduire.
  ///
  /// In fr, this message translates to:
  /// **'Traduire'**
  String get traductionTraduire;

  /// No description provided for @traductionTraduitAuto.
  ///
  /// In fr, this message translates to:
  /// **'Traduit automatiquement'**
  String get traductionTraduitAuto;

  /// No description provided for @traductionVoirOriginal.
  ///
  /// In fr, this message translates to:
  /// **'Voir l\'original'**
  String get traductionVoirOriginal;

  /// No description provided for @traductionEchec.
  ///
  /// In fr, this message translates to:
  /// **'Traduction impossible. Le texte original reste affiché.'**
  String get traductionEchec;

  /// No description provided for @traductionReessayer.
  ///
  /// In fr, this message translates to:
  /// **'Réessayer'**
  String get traductionReessayer;

  /// No description provided for @signalementTitre.
  ///
  /// In fr, this message translates to:
  /// **'Signaler'**
  String get signalementTitre;

  /// No description provided for @signalementSignaler.
  ///
  /// In fr, this message translates to:
  /// **'Signaler cet objet'**
  String get signalementSignaler;

  /// No description provided for @signalementMotif.
  ///
  /// In fr, this message translates to:
  /// **'Motif'**
  String get signalementMotif;

  /// No description provided for @signalementDescription.
  ///
  /// In fr, this message translates to:
  /// **'Description'**
  String get signalementDescription;

  /// No description provided for @signalementQuestion.
  ///
  /// In fr, this message translates to:
  /// **'Pourquoi signalez-vous cet objet ?'**
  String get signalementQuestion;

  /// No description provided for @signalementDetails.
  ///
  /// In fr, this message translates to:
  /// **'Détails (facultatif)'**
  String get signalementDetails;

  /// No description provided for @signalementDetailsAutre.
  ///
  /// In fr, this message translates to:
  /// **'Précisez le motif'**
  String get signalementDetailsAutre;

  /// No description provided for @signalementEnvoyer.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer le signalement'**
  String get signalementEnvoyer;

  /// No description provided for @signalementMerci.
  ///
  /// In fr, this message translates to:
  /// **'Merci, votre signalement a été envoyé.'**
  String get signalementMerci;

  /// No description provided for @signalementEchec.
  ///
  /// In fr, this message translates to:
  /// **'Envoi impossible. Réessayez.'**
  String get signalementEchec;

  /// No description provided for @signalementMotifObligatoire.
  ///
  /// In fr, this message translates to:
  /// **'Choisissez un motif'**
  String get signalementMotifObligatoire;

  /// No description provided for @signalementDescriptionCourte.
  ///
  /// In fr, this message translates to:
  /// **'10 caractères minimum'**
  String get signalementDescriptionCourte;

  /// No description provided for @signalementDescriptionLongue.
  ///
  /// In fr, this message translates to:
  /// **'500 caractères maximum'**
  String get signalementDescriptionLongue;

  /// No description provided for @motifContenu.
  ///
  /// In fr, this message translates to:
  /// **'Contenu inapproprié'**
  String get motifContenu;

  /// No description provided for @motifArnaque.
  ///
  /// In fr, this message translates to:
  /// **'Arnaque ou fraude'**
  String get motifArnaque;

  /// No description provided for @motifInexistant.
  ///
  /// In fr, this message translates to:
  /// **'Objet inexistant ou trompeur'**
  String get motifInexistant;

  /// No description provided for @motifComportement.
  ///
  /// In fr, this message translates to:
  /// **'Comportement problématique'**
  String get motifComportement;

  /// No description provided for @motifAutre.
  ///
  /// In fr, this message translates to:
  /// **'Autre'**
  String get motifAutre;

  /// No description provided for @iaBouton.
  ///
  /// In fr, this message translates to:
  /// **'Remplir à partir de la photo'**
  String get iaBouton;

  /// No description provided for @iaPhotoRequise.
  ///
  /// In fr, this message translates to:
  /// **'Ajoutez d\'abord une photo'**
  String get iaPhotoRequise;

  /// No description provided for @iaIndice.
  ///
  /// In fr, this message translates to:
  /// **'Quelques mots (facultatif)'**
  String get iaIndice;

  /// No description provided for @iaBandeau.
  ///
  /// In fr, this message translates to:
  /// **'Suggestion IA, à vérifier avant de publier'**
  String get iaBandeau;

  /// No description provided for @iaConfidTitre.
  ///
  /// In fr, this message translates to:
  /// **'Analyse de la photo'**
  String get iaConfidTitre;

  /// No description provided for @iaConfidTexte.
  ///
  /// In fr, this message translates to:
  /// **'La photo est envoyée à Google (Gemini) pour proposer une fiche. Vous pouvez tout modifier avant de publier. Ce bouton est facultatif.'**
  String get iaConfidTexte;

  /// No description provided for @iaAccepter.
  ///
  /// In fr, this message translates to:
  /// **'Continuer'**
  String get iaAccepter;

  /// No description provided for @iaRefuser.
  ///
  /// In fr, this message translates to:
  /// **'Annuler'**
  String get iaRefuser;

  /// No description provided for @iaEchec.
  ///
  /// In fr, this message translates to:
  /// **'Suggestion indisponible. Remplissez la fiche à la main.'**
  String get iaEchec;

  /// No description provided for @parametresAPropos.
  ///
  /// In fr, this message translates to:
  /// **'À propos de BorrowBetter'**
  String get parametresAPropos;

  /// No description provided for @aProposTitre.
  ///
  /// In fr, this message translates to:
  /// **'BorrowBetter'**
  String get aProposTitre;

  /// No description provided for @aProposSlogan.
  ///
  /// In fr, this message translates to:
  /// **'Empruntez ce dont vous avez besoin, partagez ce que vous avez.'**
  String get aProposSlogan;

  /// No description provided for @aProposTexte.
  ///
  /// In fr, this message translates to:
  /// **'BorrowBetter met en relation des particuliers pour prêter et emprunter des objets du quotidien : perceuse, tente, livres, matériel de sport... Moins de dépenses, moins de gaspillage, plus d\'entraide.'**
  String get aProposTexte;

  /// No description provided for @aProposVersion.
  ///
  /// In fr, this message translates to:
  /// **'Version {version}'**
  String aProposVersion(String version);

  /// No description provided for @aProposFermer.
  ///
  /// In fr, this message translates to:
  /// **'Fermer'**
  String get aProposFermer;

  /// No description provided for @profilMesEmprunts.
  ///
  /// In fr, this message translates to:
  /// **'Mes emprunts'**
  String get profilMesEmprunts;

  /// No description provided for @profilMesObjets.
  ///
  /// In fr, this message translates to:
  /// **'Mes objets'**
  String get profilMesObjets;

  /// No description provided for @erreurDatesInvalides.
  ///
  /// In fr, this message translates to:
  /// **'Les dates choisies ne sont pas valides.'**
  String get erreurDatesInvalides;

  /// No description provided for @erreurConflitDisponibilite.
  ///
  /// In fr, this message translates to:
  /// **'Ces dates sont déjà prises pour cet objet.'**
  String get erreurConflitDisponibilite;

  /// No description provided for @demandeTitre.
  ///
  /// In fr, this message translates to:
  /// **'Demande d\'emprunt'**
  String get demandeTitre;

  /// No description provided for @demandePeriode.
  ///
  /// In fr, this message translates to:
  /// **'Période d\'emprunt'**
  String get demandePeriode;

  /// No description provided for @demandePeriodeChoisir.
  ///
  /// In fr, this message translates to:
  /// **'Choisir les dates'**
  String get demandePeriodeChoisir;

  /// No description provided for @demandePeriodeObligatoire.
  ///
  /// In fr, this message translates to:
  /// **'Choisissez les dates de début et de retour'**
  String get demandePeriodeObligatoire;

  /// No description provided for @demandePeriodeResume.
  ///
  /// In fr, this message translates to:
  /// **'Du {debut} au {fin}'**
  String demandePeriodeResume(String debut, String fin);

  /// No description provided for @demandeNbJours.
  ///
  /// In fr, this message translates to:
  /// **'{n, plural, =1{1 jour} other{{n} jours}}'**
  String demandeNbJours(int n);

  /// No description provided for @demandeMessage.
  ///
  /// In fr, this message translates to:
  /// **'Message au propriétaire (facultatif)'**
  String get demandeMessage;

  /// No description provided for @demandeEnvoyer.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer la demande'**
  String get demandeEnvoyer;

  /// No description provided for @demandeEnvoyee.
  ///
  /// In fr, this message translates to:
  /// **'Demande envoyée'**
  String get demandeEnvoyee;

  /// No description provided for @detailDemandeTitre.
  ///
  /// In fr, this message translates to:
  /// **'Détails de la demande'**
  String get detailDemandeTitre;

  /// No description provided for @demandeObjet.
  ///
  /// In fr, this message translates to:
  /// **'Objet'**
  String get demandeObjet;

  /// No description provided for @demandeEmprunteur.
  ///
  /// In fr, this message translates to:
  /// **'Emprunteur'**
  String get demandeEmprunteur;

  /// No description provided for @demandeDates.
  ///
  /// In fr, this message translates to:
  /// **'Dates'**
  String get demandeDates;

  /// No description provided for @demandeAdresse.
  ///
  /// In fr, this message translates to:
  /// **'Adresse de remise'**
  String get demandeAdresse;

  /// No description provided for @demandeAccepter.
  ///
  /// In fr, this message translates to:
  /// **'Accepter'**
  String get demandeAccepter;

  /// No description provided for @demandeRefuser.
  ///
  /// In fr, this message translates to:
  /// **'Refuser'**
  String get demandeRefuser;

  /// No description provided for @demandeAnnuler.
  ///
  /// In fr, this message translates to:
  /// **'Annuler la demande'**
  String get demandeAnnuler;

  /// No description provided for @demandeMarquerRemis.
  ///
  /// In fr, this message translates to:
  /// **'Marquer comme remis'**
  String get demandeMarquerRemis;

  /// No description provided for @demandeMarquerRendu.
  ///
  /// In fr, this message translates to:
  /// **'Marquer comme rendu'**
  String get demandeMarquerRendu;

  /// No description provided for @demandeConfirmerRefuser.
  ///
  /// In fr, this message translates to:
  /// **'Refuser cette demande ?'**
  String get demandeConfirmerRefuser;

  /// No description provided for @demandeConfirmerAnnuler.
  ///
  /// In fr, this message translates to:
  /// **'Annuler cette demande ?'**
  String get demandeConfirmerAnnuler;

  /// No description provided for @demandeConfirmer.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer'**
  String get demandeConfirmer;

  /// No description provided for @demandeRetour.
  ///
  /// In fr, this message translates to:
  /// **'Retour'**
  String get demandeRetour;

  /// No description provided for @demandesActifs.
  ///
  /// In fr, this message translates to:
  /// **'Actifs'**
  String get demandesActifs;

  /// No description provided for @demandesHistorique.
  ///
  /// In fr, this message translates to:
  /// **'Historique'**
  String get demandesHistorique;

  /// No description provided for @demandesVideEmpruntsActifs.
  ///
  /// In fr, this message translates to:
  /// **'Aucun emprunt en cours. Trouvez un objet et envoyez une demande.'**
  String get demandesVideEmpruntsActifs;

  /// No description provided for @demandesVideEmpruntsHistorique.
  ///
  /// In fr, this message translates to:
  /// **'Aucun emprunt terminé pour le moment.'**
  String get demandesVideEmpruntsHistorique;

  /// No description provided for @demandesVideRecuesActives.
  ///
  /// In fr, this message translates to:
  /// **'Aucune demande reçue pour vos objets.'**
  String get demandesVideRecuesActives;

  /// No description provided for @demandesVideRecuesHistorique.
  ///
  /// In fr, this message translates to:
  /// **'Aucune demande dans l\'historique.'**
  String get demandesVideRecuesHistorique;

  /// No description provided for @notifTitre.
  ///
  /// In fr, this message translates to:
  /// **'Notifications'**
  String get notifTitre;

  /// No description provided for @notifToutLu.
  ///
  /// In fr, this message translates to:
  /// **'Tout marquer comme lu'**
  String get notifToutLu;

  /// No description provided for @notifVide.
  ///
  /// In fr, this message translates to:
  /// **'Aucune notification pour le moment.'**
  String get notifVide;

  /// No description provided for @notifPushVoir.
  ///
  /// In fr, this message translates to:
  /// **'Voir'**
  String get notifPushVoir;

  /// No description provided for @notifMessage.
  ///
  /// In fr, this message translates to:
  /// **'{type, select, nouvelleDemande{{nom} souhaite emprunter « {objet} »} acceptee{{nom} a accepté votre demande pour « {objet} »} refusee{{nom} a refusé votre demande pour « {objet} »} annulee{{nom} a annulé sa demande pour « {objet} »} enCours{{nom} a confirmé la remise de « {objet} »} terminee{{nom} a confirmé le retour de « {objet} »} avisRecu{{nom} a laissé un avis sur « {objet} »} other{Mise à jour de « {objet} »}}'**
  String notifMessage(String type, String nom, String objet);

  /// No description provided for @erreurAvisDejaDonne.
  ///
  /// In fr, this message translates to:
  /// **'Vous avez déjà laissé un avis pour ce prêt.'**
  String get erreurAvisDejaDonne;

  /// No description provided for @avisTitre.
  ///
  /// In fr, this message translates to:
  /// **'Avis'**
  String get avisTitre;

  /// No description provided for @avisLaisser.
  ///
  /// In fr, this message translates to:
  /// **'Laisser un avis'**
  String get avisLaisser;

  /// No description provided for @avisVotreNote.
  ///
  /// In fr, this message translates to:
  /// **'Votre note'**
  String get avisVotreNote;

  /// No description provided for @avisCommentaire.
  ///
  /// In fr, this message translates to:
  /// **'Commentaire (facultatif)'**
  String get avisCommentaire;

  /// No description provided for @avisEnvoyer.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer l\'avis'**
  String get avisEnvoyer;

  /// No description provided for @avisNoteObligatoire.
  ///
  /// In fr, this message translates to:
  /// **'Choisissez une note de 1 à 5'**
  String get avisNoteObligatoire;

  /// No description provided for @avisMerci.
  ///
  /// In fr, this message translates to:
  /// **'Merci pour votre avis'**
  String get avisMerci;

  /// No description provided for @avisDejaDonne.
  ///
  /// In fr, this message translates to:
  /// **'Vous avez noté ce prêt'**
  String get avisDejaDonne;

  /// No description provided for @avisEmprunteur.
  ///
  /// In fr, this message translates to:
  /// **'Avis de l\'emprunteur'**
  String get avisEmprunteur;

  /// No description provided for @avisAucun.
  ///
  /// In fr, this message translates to:
  /// **'Pas encore d\'avis'**
  String get avisAucun;

  /// No description provided for @avisRecus.
  ///
  /// In fr, this message translates to:
  /// **'Avis reçus'**
  String get avisRecus;

  /// No description provided for @avisVide.
  ///
  /// In fr, this message translates to:
  /// **'Aucun avis pour le moment.'**
  String get avisVide;

  /// No description provided for @avisNote.
  ///
  /// In fr, this message translates to:
  /// **'{note} sur 5'**
  String avisNote(String note);

  /// No description provided for @avisNb.
  ///
  /// In fr, this message translates to:
  /// **'{n, plural, =0{Aucun avis} =1{1 avis} other{{n} avis}}'**
  String avisNb(int n);

  /// No description provided for @adminTitre.
  ///
  /// In fr, this message translates to:
  /// **'BorrowBetter Administration'**
  String get adminTitre;

  /// No description provided for @adminConnexionTitre.
  ///
  /// In fr, this message translates to:
  /// **'Espace administrateur'**
  String get adminConnexionTitre;

  /// No description provided for @adminAccesRefuse.
  ///
  /// In fr, this message translates to:
  /// **'Accès refusé'**
  String get adminAccesRefuse;

  /// No description provided for @adminAccesRefuseTexte.
  ///
  /// In fr, this message translates to:
  /// **'Ce compte n\'est pas autorisé à utiliser l\'espace administrateur.'**
  String get adminAccesRefuseTexte;

  /// No description provided for @adminMenuTableau.
  ///
  /// In fr, this message translates to:
  /// **'Tableau de bord'**
  String get adminMenuTableau;

  /// No description provided for @adminMenuUtilisateurs.
  ///
  /// In fr, this message translates to:
  /// **'Utilisateurs'**
  String get adminMenuUtilisateurs;

  /// No description provided for @adminMenuObjets.
  ///
  /// In fr, this message translates to:
  /// **'Objets'**
  String get adminMenuObjets;

  /// No description provided for @adminMenuDemandes.
  ///
  /// In fr, this message translates to:
  /// **'Demandes'**
  String get adminMenuDemandes;

  /// No description provided for @adminMenuSignalements.
  ///
  /// In fr, this message translates to:
  /// **'Signalements'**
  String get adminMenuSignalements;

  /// No description provided for @adminMenuRapports.
  ///
  /// In fr, this message translates to:
  /// **'Rapports'**
  String get adminMenuRapports;

  /// No description provided for @adminRecherche.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher'**
  String get adminRecherche;

  /// No description provided for @adminTous.
  ///
  /// In fr, this message translates to:
  /// **'Tous'**
  String get adminTous;

  /// No description provided for @adminAucunResultat.
  ///
  /// In fr, this message translates to:
  /// **'Aucun résultat'**
  String get adminAucunResultat;

  /// No description provided for @adminLimite.
  ///
  /// In fr, this message translates to:
  /// **'Seuls les 200 éléments les plus récents sont affichés.'**
  String get adminLimite;

  /// No description provided for @adminColStatut.
  ///
  /// In fr, this message translates to:
  /// **'Statut'**
  String get adminColStatut;

  /// No description provided for @adminColDate.
  ///
  /// In fr, this message translates to:
  /// **'Date'**
  String get adminColDate;

  /// No description provided for @adminColActions.
  ///
  /// In fr, this message translates to:
  /// **'Actions'**
  String get adminColActions;

  /// No description provided for @adminColCible.
  ///
  /// In fr, this message translates to:
  /// **'Cible'**
  String get adminColCible;

  /// No description provided for @adminStatutActif.
  ///
  /// In fr, this message translates to:
  /// **'Actif'**
  String get adminStatutActif;

  /// No description provided for @adminStatutSuspendu.
  ///
  /// In fr, this message translates to:
  /// **'Suspendu'**
  String get adminStatutSuspendu;

  /// No description provided for @adminSuspendre.
  ///
  /// In fr, this message translates to:
  /// **'Suspendre'**
  String get adminSuspendre;

  /// No description provided for @adminReactiver.
  ///
  /// In fr, this message translates to:
  /// **'Réactiver'**
  String get adminReactiver;

  /// No description provided for @adminMasquer.
  ///
  /// In fr, this message translates to:
  /// **'Masquer'**
  String get adminMasquer;

  /// No description provided for @adminRetablir.
  ///
  /// In fr, this message translates to:
  /// **'Rétablir'**
  String get adminRetablir;

  /// No description provided for @adminObjetDisponible.
  ///
  /// In fr, this message translates to:
  /// **'Disponible'**
  String get adminObjetDisponible;

  /// No description provided for @adminObjetIndisponible.
  ///
  /// In fr, this message translates to:
  /// **'Indisponible'**
  String get adminObjetIndisponible;

  /// No description provided for @adminObjetModeration.
  ///
  /// In fr, this message translates to:
  /// **'En modération'**
  String get adminObjetModeration;

  /// No description provided for @adminObjetMasque.
  ///
  /// In fr, this message translates to:
  /// **'Masqué'**
  String get adminObjetMasque;

  /// No description provided for @adminSignalementOuvert.
  ///
  /// In fr, this message translates to:
  /// **'Ouvert'**
  String get adminSignalementOuvert;

  /// No description provided for @adminSignalementTraite.
  ///
  /// In fr, this message translates to:
  /// **'Traité'**
  String get adminSignalementTraite;

  /// No description provided for @adminMarquerTraite.
  ///
  /// In fr, this message translates to:
  /// **'Marquer comme traité'**
  String get adminMarquerTraite;

  /// No description provided for @adminRouvrir.
  ///
  /// In fr, this message translates to:
  /// **'Rouvrir'**
  String get adminRouvrir;

  /// No description provided for @adminCibleObjet.
  ///
  /// In fr, this message translates to:
  /// **'Objet'**
  String get adminCibleObjet;

  /// No description provided for @adminCibleUtilisateur.
  ///
  /// In fr, this message translates to:
  /// **'Utilisateur'**
  String get adminCibleUtilisateur;

  /// No description provided for @adminConfirmerQuestion.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer cette action ?'**
  String get adminConfirmerQuestion;

  /// No description provided for @adminActionFaite.
  ///
  /// In fr, this message translates to:
  /// **'Action enregistrée'**
  String get adminActionFaite;

  /// No description provided for @adminStatUtilisateurs.
  ///
  /// In fr, this message translates to:
  /// **'Utilisateurs'**
  String get adminStatUtilisateurs;

  /// No description provided for @adminStatObjets.
  ///
  /// In fr, this message translates to:
  /// **'Objets'**
  String get adminStatObjets;

  /// No description provided for @adminStatEnAttente.
  ///
  /// In fr, this message translates to:
  /// **'Demandes en attente'**
  String get adminStatEnAttente;

  /// No description provided for @adminStatTerminees.
  ///
  /// In fr, this message translates to:
  /// **'Prêts terminés'**
  String get adminStatTerminees;

  /// No description provided for @adminStatSignalements.
  ///
  /// In fr, this message translates to:
  /// **'Signalements ouverts'**
  String get adminStatSignalements;

  /// No description provided for @adminRapportCategories.
  ///
  /// In fr, this message translates to:
  /// **'Objets par catégorie'**
  String get adminRapportCategories;

  /// No description provided for @adminRapportDemandes.
  ///
  /// In fr, this message translates to:
  /// **'Demandes par statut'**
  String get adminRapportDemandes;

  /// No description provided for @adminActiviteRecente.
  ///
  /// In fr, this message translates to:
  /// **'Activité des demandes — 6 derniers mois'**
  String get adminActiviteRecente;

  /// No description provided for @suspenduTitre.
  ///
  /// In fr, this message translates to:
  /// **'Compte suspendu'**
  String get suspenduTitre;

  /// No description provided for @suspenduTexte.
  ///
  /// In fr, this message translates to:
  /// **'Votre compte a été suspendu par un administrateur.'**
  String get suspenduTexte;

  /// No description provided for @demandesRecues.
  ///
  /// In fr, this message translates to:
  /// **'Demandes reçues'**
  String get demandesRecues;

  /// No description provided for @mesObjetsVides.
  ///
  /// In fr, this message translates to:
  /// **'Aucun objet publié pour le moment.'**
  String get mesObjetsVides;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
