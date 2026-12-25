// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Rafigni';

  @override
  String get whereToNext => 'Where to next,\nAhmed?';

  @override
  String get discoverTravel =>
      'Discover seamless travel across Algeria with shared rides and premium comfort.';

  @override
  String get searchRides => 'Search Rides';

  @override
  String get confirmBooking => 'Confirm Booking';

  @override
  String get offerRide => 'Offer a Ride';

  @override
  String get activeRoutes => 'Active Routes Near You';

  @override
  String get trendingDestinations => 'Trending Destinations';

  @override
  String get tripInformation => 'Trip Information';

  @override
  String get selectSeats => 'Select Seats';

  @override
  String get totalPrice => 'Total Price';

  @override
  String get typeMessage => 'Type your message...';

  @override
  String get bookingRequestSent => 'Booking request sent!';

  @override
  String get rideCreatedSuccess => 'Ride created successfully!';

  @override
  String get inboxTitle => 'Inbox';

  @override
  String get inboxSubtitle => 'Messages from drivers and passengers.';

  @override
  String get noMessages => 'No messages';

  @override
  String get contactDriverHint =>
      'When you contact a driver, it will appear here.';

  @override
  String get scrollToStart => 'SCROLL TO START';

  @override
  String get activeRoutesNearYou => 'Active Routes Near You';

  @override
  String get realTimeAvailability => 'Real-time ride availability.';

  @override
  String get viewFullMap => 'View full map';

  @override
  String get activeHub => 'Active Hub';

  @override
  String get frequentConnections => 'The most frequent connections this week.';

  @override
  String get noRidesFound => 'No active rides found.';

  @override
  String get profileVerifiedMember => 'Verified Member';

  @override
  String get profileTraveler => 'Traveler';

  @override
  String get profileTotalRides => 'Total Rides';

  @override
  String get profileRating => 'Rating';

  @override
  String get profileKmTraveled => 'km Traveled';

  @override
  String get profileAccount => 'Account';

  @override
  String get profileEditProfile => 'Edit Profile';

  @override
  String get profileEditProfileSubtitle => 'Name, photo, phone number';

  @override
  String get profileVerification => 'Verification';

  @override
  String get profileVerificationSubtitle => 'ID and driver\'s license';

  @override
  String get profilePaymentMethods => 'Payment Methods';

  @override
  String get profilePaymentMethodsSubtitle => 'Cards and mobile wallets';

  @override
  String get profileNotifications => 'Notifications';

  @override
  String get profileNotificationsSubtitle => 'Push, SMS, email';

  @override
  String get profileLanguage => 'Language';

  @override
  String get profileHelpSupport => 'Help & Support';

  @override
  String get profileSession => 'Session';

  @override
  String get profileLogOut => 'Log Out';

  @override
  String get profileLogOutConfirmTitle => 'Log Out';

  @override
  String get profileLogOutConfirmMessage => 'Are you sure you want to log out?';

  @override
  String get profileCancel => 'Cancel';

  @override
  String get myRidesTitle => 'My Rides';

  @override
  String get myRidesSubtitle => 'Track and manage your journey history.';

  @override
  String get filterAll => 'All';

  @override
  String get filterUpcoming => 'Upcoming';

  @override
  String get filterCompleted => 'Completed';

  @override
  String get filterCancelled => 'Cancelled';

  @override
  String noRidesFilterMessage(Object filter) {
    return 'Rides matching \"$filter\" will appear here.';
  }
}
