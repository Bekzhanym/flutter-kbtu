// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'KBTU Canteen';

  @override
  String get retry => 'Retry';

  @override
  String get cancel => 'Cancel';

  @override
  String get goBack => 'Go back';

  @override
  String get loading => 'Loading…';

  @override
  String get staleData => 'Saved data · no connection';

  @override
  String get errorNoConnectionTitle => 'No connection';

  @override
  String get errorNoConnection => 'No connection. Check the network.';

  @override
  String get errorUnauthorizedTitle => 'Not signed in';

  @override
  String get errorUnauthorized => 'Your session has ended. Sign in again.';

  @override
  String get errorNotFoundTitle => 'Not found';

  @override
  String get errorNotFound => 'It is gone. Go back and pick another one.';

  @override
  String errorClientTitle(int status) {
    return 'Request refused ($status)';
  }

  @override
  String errorClient(int status) {
    return 'The request was refused ($status).';
  }

  @override
  String errorServerTitle(int status) {
    return 'Server error ($status)';
  }

  @override
  String errorServer(int status) {
    return 'Server error ($status). Try again.';
  }

  @override
  String get errorBadResponseTitle => 'Unreadable answer';

  @override
  String get errorBadResponse => 'The server sent data we could not read.';

  @override
  String get today => 'Today';

  @override
  String get tomorrow => 'Tomorrow';

  @override
  String get yesterday => 'Yesterday';

  @override
  String month(String month) {
    String _temp0 = intl.Intl.selectLogic(
      month,
      {
        'm1': 'Jan',
        'm2': 'Feb',
        'm3': 'Mar',
        'm4': 'Apr',
        'm5': 'May',
        'm6': 'Jun',
        'm7': 'Jul',
        'm8': 'Aug',
        'm9': 'Sep',
        'm10': 'Oct',
        'm11': 'Nov',
        'm12': 'Dec',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String dayMonth(int day, String month) {
    return '$day $month';
  }

  @override
  String dayMonthYear(int day, String month, int year) {
    return '$day $month $year';
  }

  @override
  String get navMenu => 'Menu';

  @override
  String get navOrders => 'My orders';

  @override
  String get navSettings => 'Settings';

  @override
  String get onboardingMenuTitle => 'Today\'s menu';

  @override
  String get onboardingMenuText =>
      'Browse the KBTU canteen menu by category or search a dish by name.';

  @override
  String get onboardingTimeTitle => 'Order for a time';

  @override
  String get onboardingTimeText =>
      'Pick a dish, choose how many and when you will come between classes.';

  @override
  String get onboardingQueueTitle => 'Skip the queue';

  @override
  String get onboardingQueueText =>
      'Your order waits for you at the counter. Change or cancel it any time.';

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';

  @override
  String get getStarted => 'Get started';

  @override
  String get signIn => 'Sign in';

  @override
  String get wrongCredentials => 'Wrong email or password.';

  @override
  String get emailLabel => 'KBTU email';

  @override
  String get passwordLabel => 'Password';

  @override
  String passwordHelper(int min) {
    return 'Demo sign-in: any password of $min+ characters';
  }

  @override
  String get show => 'Show';

  @override
  String get hide => 'Hide';

  @override
  String get emailEmpty => 'Enter your email';

  @override
  String get emailInvalid => 'This does not look like an email';

  @override
  String emailDomain(String domain) {
    return 'Use your @$domain email';
  }

  @override
  String get passwordEmpty => 'Enter your password';

  @override
  String get searchHint => 'Search a dish';

  @override
  String get clear => 'Clear';

  @override
  String get menuLoading => 'Loading the menu…';

  @override
  String get nothingFound => 'Nothing found';

  @override
  String noMatch(String query) {
    return 'No dish matches \"$query\".';
  }

  @override
  String get clearSearch => 'Clear search';

  @override
  String get categoryEmptyTitle => 'No dishes here today';

  @override
  String get categoryEmpty =>
      'This category is empty. Pull to refresh or try again.';

  @override
  String get refresh => 'Refresh';

  @override
  String category(String name) {
    return '$name';
  }

  @override
  String get dish => 'Dish';

  @override
  String dishNumber(String id) {
    return 'Dish #$id';
  }

  @override
  String get dishPhoto => 'Dish photo';

  @override
  String get dishLoading => 'Loading the dish…';

  @override
  String get orderForPickup => 'Order for pickup';

  @override
  String get ingredients => 'Ingredients';

  @override
  String get howCooked => 'How it is cooked';

  @override
  String ordered(String day, String time) {
    return 'Ordered. Pick it up $day at $time.';
  }

  @override
  String get ordersLoading => 'Loading your orders…';

  @override
  String get ordersEmptyTitle => 'No orders yet';

  @override
  String get ordersEmpty =>
      'Pick a dish from the menu and order it for pickup.';

  @override
  String get openMenu => 'Open the menu';

  @override
  String notUpdated(String reason) {
    return 'Not updated. $reason';
  }

  @override
  String get nothingWaiting => 'Nothing waiting for you';

  @override
  String waitingForPickup(int count) {
    return '$count waiting for pickup';
  }

  @override
  String toPay(String sum) {
    return 'To pay: $sum';
  }

  @override
  String get statusPlaced => 'Placed';

  @override
  String get statusReady => 'Ready';

  @override
  String get statusCollected => 'Collected';

  @override
  String get statusCancelled => 'Cancelled';

  @override
  String get order => 'Order';

  @override
  String get orderGoneTitle => 'This order is gone';

  @override
  String get orderGone => 'It was deleted. Go back to your orders.';

  @override
  String get portions => 'Portions';

  @override
  String get pickup => 'Pickup';

  @override
  String get payAtCounter => 'To pay at the counter';

  @override
  String get comment => 'Comment';

  @override
  String get orderedAt => 'Ordered';

  @override
  String get change => 'Change';

  @override
  String get cancelOrder => 'Cancel order';

  @override
  String get deleteFromHistory => 'Delete from history';

  @override
  String get cancelOrderTitle => 'Cancel this order?';

  @override
  String cancelOrderText(String dish) {
    return '$dish will not be cooked for you.';
  }

  @override
  String get orderCancelled => 'Order cancelled.';

  @override
  String get deleteOrderTitle => 'Delete this order?';

  @override
  String deleteOrderText(String dish) {
    return '$dish will disappear from your history.';
  }

  @override
  String get delete => 'Delete';

  @override
  String get orderDeleted => 'Order deleted.';

  @override
  String notDone(String reason) {
    return 'Not done. $reason';
  }

  @override
  String notSaved(String reason) {
    return 'Not saved. $reason';
  }

  @override
  String get discardTitle => 'Discard this order?';

  @override
  String get discardText => 'What you changed here will be lost.';

  @override
  String get discard => 'Discard';

  @override
  String get changeOrder => 'Change order';

  @override
  String get newOrder => 'New order';

  @override
  String get saveChanges => 'Save changes';

  @override
  String get placeOrder => 'Place order';

  @override
  String get kitchenComment => 'Comment for the kitchen';

  @override
  String get optional => 'Optional';

  @override
  String get pickupTime => 'Pickup time';

  @override
  String get tapToChoose => 'Tap to choose';

  @override
  String get fewer => 'Fewer';

  @override
  String get more => 'More';

  @override
  String get pickupEmpty => 'Choose a pickup time';

  @override
  String pickupClosed(String from, String to) {
    return 'The canteen is open $from–$to';
  }

  @override
  String pickupTooSoon(int minutes) {
    return 'At least $minutes minutes from now';
  }

  @override
  String get quantityMin => 'At least one';

  @override
  String quantityMax(int max) {
    return 'At most $max per order';
  }

  @override
  String commentMax(int max) {
    return 'At most $max characters';
  }

  @override
  String get profile => 'Profile';

  @override
  String get fillProfile => 'Fill in your profile';

  @override
  String get profileHint => 'Name, student ID, photo';

  @override
  String get appearance => 'Appearance';

  @override
  String get darkMode => 'Dark mode';

  @override
  String get language => 'Language';

  @override
  String get app => 'App';

  @override
  String get about => 'About';

  @override
  String get signOut => 'Sign out';

  @override
  String get signOutTitle => 'Sign out?';

  @override
  String get signOutText =>
      'You will need to sign in again to see your orders.';

  @override
  String get studentProfile => 'Student profile';

  @override
  String get fullName => 'Full name';

  @override
  String get studentId => 'Student ID';

  @override
  String get save => 'Save';

  @override
  String get profileSaved => 'Profile saved.';

  @override
  String get nameEmpty => 'Enter your name';

  @override
  String nameMin(int min) {
    return 'At least $min letters';
  }

  @override
  String nameMax(int max) {
    return 'At most $max letters';
  }

  @override
  String get studentIdEmpty => 'Enter your student ID';

  @override
  String get studentIdFormat => 'Like 22B030123: year, letter, 6 digits';

  @override
  String get takePhoto => 'Take photo';

  @override
  String get choosePhoto => 'Choose photo';

  @override
  String get noCamera => 'This device has no camera.';

  @override
  String get pickerFailed => 'Could not open the picker.';

  @override
  String get cameraDenied =>
      'No camera access. You can ask again or choose from the gallery.';

  @override
  String get cameraRestricted => 'The camera is restricted on this device.';

  @override
  String get cameraOffTitle => 'Camera is turned off';

  @override
  String get cameraOffText =>
      'You chose \"Don\'t allow\", so the system will not ask again. Open Settings and allow Camera for this app to take a photo. You can still choose a photo from the gallery.';

  @override
  String get notNow => 'Not now';

  @override
  String get openSettings => 'Open settings';

  @override
  String get version => 'Version';

  @override
  String get buildMode => 'Build mode';

  @override
  String get data => 'Data';

  @override
  String get dataFake => 'fakes';

  @override
  String get dataReal => 'real API';

  @override
  String get environment => 'Environment';

  @override
  String get menuHost => 'Menu host';

  @override
  String get ordersHost => 'Orders host';

  @override
  String get hostFake => 'fake (offline)';

  @override
  String get licences => 'Licences';
}
