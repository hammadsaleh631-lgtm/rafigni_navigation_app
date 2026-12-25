// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Rafigni';

  @override
  String get whereToNext => 'Où allez-vous ensuite,\nAhmed ?';

  @override
  String get discoverTravel =>
      'Découvrez des voyages fluides à travers l\'Algérie avec des trajets partagés et un confort premium.';

  @override
  String get searchRides => 'Rechercher des trajets';

  @override
  String get confirmBooking => 'Confirmer la réservation';

  @override
  String get offerRide => 'Proposer un trajet';

  @override
  String get activeRoutes => 'Itinéraires actifs à proximité';

  @override
  String get trendingDestinations => 'Destinations populaires';

  @override
  String get tripInformation => 'Informations sur le trajet';

  @override
  String get selectSeats => 'Sélectionner les places';

  @override
  String get totalPrice => 'Prix total';

  @override
  String get typeMessage => 'Tapez votre message...';

  @override
  String get bookingRequestSent => 'Demande de réservation envoyée !';

  @override
  String get rideCreatedSuccess => 'Trajet créé avec succès !';

  @override
  String get inboxTitle => 'Boîte de réception';

  @override
  String get inboxSubtitle => 'Messages des conducteurs et passagers.';

  @override
  String get noMessages => 'Aucun message';

  @override
  String get contactDriverHint =>
      'Lorsque vous contactez un conducteur, les messages s\'affichent ici.';

  @override
  String get scrollToStart => 'FAITES DÉFILER';

  @override
  String get activeRoutesNearYou => 'Itinéraires actifs à proximité';

  @override
  String get realTimeAvailability => 'Disponibilité des trajets en temps réel.';

  @override
  String get viewFullMap => 'Voir la carte complète';

  @override
  String get activeHub => 'Hub actif';

  @override
  String get frequentConnections =>
      'Les trajets les plus fréquents cette semaine.';

  @override
  String get noRidesFound => 'Aucun trajet actif trouvé.';

  @override
  String get profileVerifiedMember => 'Membre vérifié';

  @override
  String get profileTraveler => 'Voyageur';

  @override
  String get profileTotalRides => 'Total des trajets';

  @override
  String get profileRating => 'Évaluation';

  @override
  String get profileKmTraveled => 'km parcourus';

  @override
  String get profileAccount => 'Compte';

  @override
  String get profileEditProfile => 'Modifier le profil';

  @override
  String get profileEditProfileSubtitle => 'Nom, photo, numéro de téléphone';

  @override
  String get profileVerification => 'Vérification';

  @override
  String get profileVerificationSubtitle => 'ID et permis de conduire';

  @override
  String get profilePaymentMethods => 'Méthodes de paiement';

  @override
  String get profilePaymentMethodsSubtitle => 'Cartes et portefeuilles mobiles';

  @override
  String get profileNotifications => 'Notifications';

  @override
  String get profileNotificationsSubtitle => 'Push, SMS, e-mail';

  @override
  String get profileLanguage => 'Langue';

  @override
  String get profileHelpSupport => 'Aide et support';

  @override
  String get profileSession => 'Session';

  @override
  String get profileLogOut => 'Déconnexion';

  @override
  String get profileLogOutConfirmTitle => 'Déconnexion';

  @override
  String get profileLogOutConfirmMessage =>
      'Êtes-vous sûr de vouloir vous déconnecter ?';

  @override
  String get profileCancel => 'Annuler';

  @override
  String get myRidesTitle => 'Mes trajets';

  @override
  String get myRidesSubtitle => 'Suivez et gérez l\'historique de vos trajets.';

  @override
  String get filterAll => 'Tous';

  @override
  String get filterUpcoming => 'À venir';

  @override
  String get filterCompleted => 'Terminés';

  @override
  String get filterCancelled => 'Annulés';

  @override
  String noRidesFilterMessage(Object filter) {
    return 'Les trajets correspondant à \"$filter\" apparaîtront ici.';
  }
}
