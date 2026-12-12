import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_kk.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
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
    Locale('kk'),
    Locale('en'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'KBTU Canteen'**
  String get appTitle;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @goBack.
  ///
  /// In en, this message translates to:
  /// **'Go back'**
  String get goBack;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get loading;

  /// No description provided for @staleData.
  ///
  /// In en, this message translates to:
  /// **'Saved data · no connection'**
  String get staleData;

  /// No description provided for @errorNoConnectionTitle.
  ///
  /// In en, this message translates to:
  /// **'No connection'**
  String get errorNoConnectionTitle;

  /// No description provided for @errorNoConnection.
  ///
  /// In en, this message translates to:
  /// **'No connection. Check the network.'**
  String get errorNoConnection;

  /// No description provided for @errorUnauthorizedTitle.
  ///
  /// In en, this message translates to:
  /// **'Not signed in'**
  String get errorUnauthorizedTitle;

  /// No description provided for @errorUnauthorized.
  ///
  /// In en, this message translates to:
  /// **'Your session has ended. Sign in again.'**
  String get errorUnauthorized;

  /// No description provided for @errorNotFoundTitle.
  ///
  /// In en, this message translates to:
  /// **'Not found'**
  String get errorNotFoundTitle;

  /// No description provided for @errorNotFound.
  ///
  /// In en, this message translates to:
  /// **'It is gone. Go back and pick another one.'**
  String get errorNotFound;

  /// No description provided for @errorClientTitle.
  ///
  /// In en, this message translates to:
  /// **'Request refused ({status})'**
  String errorClientTitle(int status);

  /// No description provided for @errorClient.
  ///
  /// In en, this message translates to:
  /// **'The request was refused ({status}).'**
  String errorClient(int status);

  /// No description provided for @errorServerTitle.
  ///
  /// In en, this message translates to:
  /// **'Server error ({status})'**
  String errorServerTitle(int status);

  /// No description provided for @errorServer.
  ///
  /// In en, this message translates to:
  /// **'Server error ({status}). Try again.'**
  String errorServer(int status);

  /// No description provided for @errorBadResponseTitle.
  ///
  /// In en, this message translates to:
  /// **'Unreadable answer'**
  String get errorBadResponseTitle;

  /// No description provided for @errorBadResponse.
  ///
  /// In en, this message translates to:
  /// **'The server sent data we could not read.'**
  String get errorBadResponse;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @tomorrow.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow'**
  String get tomorrow;

  /// No description provided for @yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterday;

  /// No description provided for @month.
  ///
  /// In en, this message translates to:
  /// **'{month, select, m1{Jan} m2{Feb} m3{Mar} m4{Apr} m5{May} m6{Jun} m7{Jul} m8{Aug} m9{Sep} m10{Oct} m11{Nov} m12{Dec} other{}}'**
  String month(String month);

  /// No description provided for @dayMonth.
  ///
  /// In en, this message translates to:
  /// **'{day} {month}'**
  String dayMonth(int day, String month);

  /// No description provided for @dayMonthYear.
  ///
  /// In en, this message translates to:
  /// **'{day} {month} {year}'**
  String dayMonthYear(int day, String month, int year);

  /// No description provided for @navMenu.
  ///
  /// In en, this message translates to:
  /// **'Menu'**
  String get navMenu;

  /// No description provided for @navOrders.
  ///
  /// In en, this message translates to:
  /// **'My orders'**
  String get navOrders;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @onboardingMenuTitle.
  ///
  /// In en, this message translates to:
  /// **'Today\'s menu'**
  String get onboardingMenuTitle;

  /// No description provided for @onboardingMenuText.
  ///
  /// In en, this message translates to:
  /// **'Browse the KBTU canteen menu by category or search a dish by name.'**
  String get onboardingMenuText;

  /// No description provided for @onboardingTimeTitle.
  ///
  /// In en, this message translates to:
  /// **'Order for a time'**
  String get onboardingTimeTitle;

  /// No description provided for @onboardingTimeText.
  ///
  /// In en, this message translates to:
  /// **'Pick a dish, choose how many and when you will come between classes.'**
  String get onboardingTimeText;

  /// No description provided for @onboardingQueueTitle.
  ///
  /// In en, this message translates to:
  /// **'Skip the queue'**
  String get onboardingQueueTitle;

  /// No description provided for @onboardingQueueText.
  ///
  /// In en, this message translates to:
  /// **'Your order waits for you at the counter. Change or cancel it any time.'**
  String get onboardingQueueText;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get getStarted;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signIn;

  /// No description provided for @wrongCredentials.
  ///
  /// In en, this message translates to:
  /// **'Wrong email or password.'**
  String get wrongCredentials;

  /// No description provided for @emailLabel.
  ///
  /// In en, this message translates to:
  /// **'KBTU email'**
  String get emailLabel;

  /// No description provided for @passwordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordLabel;

  /// No description provided for @passwordHelper.
  ///
  /// In en, this message translates to:
  /// **'Demo sign-in: any password of {min}+ characters'**
  String passwordHelper(int min);

  /// No description provided for @show.
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get show;

  /// No description provided for @hide.
  ///
  /// In en, this message translates to:
  /// **'Hide'**
  String get hide;

  /// No description provided for @emailEmpty.
  ///
  /// In en, this message translates to:
  /// **'Enter your email'**
  String get emailEmpty;

  /// No description provided for @emailInvalid.
  ///
  /// In en, this message translates to:
  /// **'This does not look like an email'**
  String get emailInvalid;

  /// No description provided for @emailDomain.
  ///
  /// In en, this message translates to:
  /// **'Use your @{domain} email'**
  String emailDomain(String domain);

  /// No description provided for @passwordEmpty.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get passwordEmpty;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search a dish'**
  String get searchHint;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @menuLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading the menu…'**
  String get menuLoading;

  /// No description provided for @nothingFound.
  ///
  /// In en, this message translates to:
  /// **'Nothing found'**
  String get nothingFound;

  /// No description provided for @noMatch.
  ///
  /// In en, this message translates to:
  /// **'No dish matches \"{query}\".'**
  String noMatch(String query);

  /// No description provided for @clearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get clearSearch;

  /// No description provided for @categoryEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No dishes here today'**
  String get categoryEmptyTitle;

  /// No description provided for @categoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'This category is empty. Pull to refresh or try again.'**
  String get categoryEmpty;

  /// No description provided for @refresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refresh;

  /// No description provided for @category.
  ///
  /// In en, this message translates to:
  /// **'{name}'**
  String category(String name);

  /// No description provided for @dish.
  ///
  /// In en, this message translates to:
  /// **'Dish'**
  String get dish;

  /// No description provided for @dishNumber.
  ///
  /// In en, this message translates to:
  /// **'Dish #{id}'**
  String dishNumber(String id);

  /// No description provided for @dishPhoto.
  ///
  /// In en, this message translates to:
  /// **'Dish photo'**
  String get dishPhoto;

  /// No description provided for @dishLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading the dish…'**
  String get dishLoading;

  /// No description provided for @orderForPickup.
  ///
  /// In en, this message translates to:
  /// **'Order for pickup'**
  String get orderForPickup;

  /// No description provided for @ingredients.
  ///
  /// In en, this message translates to:
  /// **'Ingredients'**
  String get ingredients;

  /// No description provided for @howCooked.
  ///
  /// In en, this message translates to:
  /// **'How it is cooked'**
  String get howCooked;

  /// No description provided for @ordered.
  ///
  /// In en, this message translates to:
  /// **'Ordered. Pick it up {day} at {time}.'**
  String ordered(String day, String time);

  /// No description provided for @ordersLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading your orders…'**
  String get ordersLoading;

  /// No description provided for @ordersEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No orders yet'**
  String get ordersEmptyTitle;

  /// No description provided for @ordersEmpty.
  ///
  /// In en, this message translates to:
  /// **'Pick a dish from the menu and order it for pickup.'**
  String get ordersEmpty;

  /// No description provided for @openMenu.
  ///
  /// In en, this message translates to:
  /// **'Open the menu'**
  String get openMenu;

  /// No description provided for @notUpdated.
  ///
  /// In en, this message translates to:
  /// **'Not updated. {reason}'**
  String notUpdated(String reason);

  /// No description provided for @nothingWaiting.
  ///
  /// In en, this message translates to:
  /// **'Nothing waiting for you'**
  String get nothingWaiting;

  /// No description provided for @waitingForPickup.
  ///
  /// In en, this message translates to:
  /// **'{count} waiting for pickup'**
  String waitingForPickup(int count);

  /// No description provided for @toPay.
  ///
  /// In en, this message translates to:
  /// **'To pay: {sum}'**
  String toPay(String sum);

  /// No description provided for @statusPlaced.
  ///
  /// In en, this message translates to:
  /// **'Placed'**
  String get statusPlaced;

  /// No description provided for @statusReady.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get statusReady;

  /// No description provided for @statusCollected.
  ///
  /// In en, this message translates to:
  /// **'Collected'**
  String get statusCollected;

  /// No description provided for @statusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get statusCancelled;

  /// No description provided for @order.
  ///
  /// In en, this message translates to:
  /// **'Order'**
  String get order;

  /// No description provided for @orderGoneTitle.
  ///
  /// In en, this message translates to:
  /// **'This order is gone'**
  String get orderGoneTitle;

  /// No description provided for @orderGone.
  ///
  /// In en, this message translates to:
  /// **'It was deleted. Go back to your orders.'**
  String get orderGone;

  /// No description provided for @portions.
  ///
  /// In en, this message translates to:
  /// **'Portions'**
  String get portions;

  /// No description provided for @pickup.
  ///
  /// In en, this message translates to:
  /// **'Pickup'**
  String get pickup;

  /// No description provided for @payAtCounter.
  ///
  /// In en, this message translates to:
  /// **'To pay at the counter'**
  String get payAtCounter;

  /// No description provided for @comment.
  ///
  /// In en, this message translates to:
  /// **'Comment'**
  String get comment;

  /// No description provided for @orderedAt.
  ///
  /// In en, this message translates to:
  /// **'Ordered'**
  String get orderedAt;

  /// No description provided for @change.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get change;

  /// No description provided for @cancelOrder.
  ///
  /// In en, this message translates to:
  /// **'Cancel order'**
  String get cancelOrder;

  /// No description provided for @deleteFromHistory.
  ///
  /// In en, this message translates to:
  /// **'Delete from history'**
  String get deleteFromHistory;

  /// No description provided for @cancelOrderTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel this order?'**
  String get cancelOrderTitle;

  /// No description provided for @cancelOrderText.
  ///
  /// In en, this message translates to:
  /// **'{dish} will not be cooked for you.'**
  String cancelOrderText(String dish);

  /// No description provided for @orderCancelled.
  ///
  /// In en, this message translates to:
  /// **'Order cancelled.'**
  String get orderCancelled;

  /// No description provided for @deleteOrderTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this order?'**
  String get deleteOrderTitle;

  /// No description provided for @deleteOrderText.
  ///
  /// In en, this message translates to:
  /// **'{dish} will disappear from your history.'**
  String deleteOrderText(String dish);

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @orderDeleted.
  ///
  /// In en, this message translates to:
  /// **'Order deleted.'**
  String get orderDeleted;

  /// No description provided for @notDone.
  ///
  /// In en, this message translates to:
  /// **'Not done. {reason}'**
  String notDone(String reason);

  /// No description provided for @notSaved.
  ///
  /// In en, this message translates to:
  /// **'Not saved. {reason}'**
  String notSaved(String reason);

  /// No description provided for @discardTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard this order?'**
  String get discardTitle;

  /// No description provided for @discardText.
  ///
  /// In en, this message translates to:
  /// **'What you changed here will be lost.'**
  String get discardText;

  /// No description provided for @discard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get discard;

  /// No description provided for @changeOrder.
  ///
  /// In en, this message translates to:
  /// **'Change order'**
  String get changeOrder;

  /// No description provided for @newOrder.
  ///
  /// In en, this message translates to:
  /// **'New order'**
  String get newOrder;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get saveChanges;

  /// No description provided for @placeOrder.
  ///
  /// In en, this message translates to:
  /// **'Place order'**
  String get placeOrder;

  /// No description provided for @kitchenComment.
  ///
  /// In en, this message translates to:
  /// **'Comment for the kitchen'**
  String get kitchenComment;

  /// No description provided for @optional.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get optional;

  /// No description provided for @pickupTime.
  ///
  /// In en, this message translates to:
  /// **'Pickup time'**
  String get pickupTime;

  /// No description provided for @tapToChoose.
  ///
  /// In en, this message translates to:
  /// **'Tap to choose'**
  String get tapToChoose;

  /// No description provided for @fewer.
  ///
  /// In en, this message translates to:
  /// **'Fewer'**
  String get fewer;

  /// No description provided for @more.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get more;

  /// No description provided for @pickupEmpty.
  ///
  /// In en, this message translates to:
  /// **'Choose a pickup time'**
  String get pickupEmpty;

  /// No description provided for @pickupClosed.
  ///
  /// In en, this message translates to:
  /// **'The canteen is open {from}–{to}'**
  String pickupClosed(String from, String to);

  /// No description provided for @pickupTooSoon.
  ///
  /// In en, this message translates to:
  /// **'At least {minutes} minutes from now'**
  String pickupTooSoon(int minutes);

  /// No description provided for @quantityMin.
  ///
  /// In en, this message translates to:
  /// **'At least one'**
  String get quantityMin;

  /// No description provided for @quantityMax.
  ///
  /// In en, this message translates to:
  /// **'At most {max} per order'**
  String quantityMax(int max);

  /// No description provided for @commentMax.
  ///
  /// In en, this message translates to:
  /// **'At most {max} characters'**
  String commentMax(int max);

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @fillProfile.
  ///
  /// In en, this message translates to:
  /// **'Fill in your profile'**
  String get fillProfile;

  /// No description provided for @profileHint.
  ///
  /// In en, this message translates to:
  /// **'Name, student ID, photo'**
  String get profileHint;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark mode'**
  String get darkMode;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @app.
  ///
  /// In en, this message translates to:
  /// **'App'**
  String get app;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// No description provided for @signOutTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign out?'**
  String get signOutTitle;

  /// No description provided for @signOutText.
  ///
  /// In en, this message translates to:
  /// **'You will need to sign in again to see your orders.'**
  String get signOutText;

  /// No description provided for @studentProfile.
  ///
  /// In en, this message translates to:
  /// **'Student profile'**
  String get studentProfile;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get fullName;

  /// No description provided for @studentId.
  ///
  /// In en, this message translates to:
  /// **'Student ID'**
  String get studentId;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @profileSaved.
  ///
  /// In en, this message translates to:
  /// **'Profile saved.'**
  String get profileSaved;

  /// No description provided for @nameEmpty.
  ///
  /// In en, this message translates to:
  /// **'Enter your name'**
  String get nameEmpty;

  /// No description provided for @nameMin.
  ///
  /// In en, this message translates to:
  /// **'At least {min} letters'**
  String nameMin(int min);

  /// No description provided for @nameMax.
  ///
  /// In en, this message translates to:
  /// **'At most {max} letters'**
  String nameMax(int max);

  /// No description provided for @studentIdEmpty.
  ///
  /// In en, this message translates to:
  /// **'Enter your student ID'**
  String get studentIdEmpty;

  /// No description provided for @studentIdFormat.
  ///
  /// In en, this message translates to:
  /// **'Like 22B030123: year, letter, 6 digits'**
  String get studentIdFormat;

  /// No description provided for @takePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take photo'**
  String get takePhoto;

  /// No description provided for @choosePhoto.
  ///
  /// In en, this message translates to:
  /// **'Choose photo'**
  String get choosePhoto;

  /// No description provided for @noCamera.
  ///
  /// In en, this message translates to:
  /// **'This device has no camera.'**
  String get noCamera;

  /// No description provided for @pickerFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open the picker.'**
  String get pickerFailed;

  /// No description provided for @cameraDenied.
  ///
  /// In en, this message translates to:
  /// **'No camera access. You can ask again or choose from the gallery.'**
  String get cameraDenied;

  /// No description provided for @cameraRestricted.
  ///
  /// In en, this message translates to:
  /// **'The camera is restricted on this device.'**
  String get cameraRestricted;

  /// No description provided for @cameraOffTitle.
  ///
  /// In en, this message translates to:
  /// **'Camera is turned off'**
  String get cameraOffTitle;

  /// No description provided for @cameraOffText.
  ///
  /// In en, this message translates to:
  /// **'You chose \"Don\'t allow\", so the system will not ask again. Open Settings and allow Camera for this app to take a photo. You can still choose a photo from the gallery.'**
  String get cameraOffText;

  /// No description provided for @notNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get notNow;

  /// No description provided for @openSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get openSettings;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get version;

  /// No description provided for @buildMode.
  ///
  /// In en, this message translates to:
  /// **'Build mode'**
  String get buildMode;

  /// No description provided for @data.
  ///
  /// In en, this message translates to:
  /// **'Data'**
  String get data;

  /// No description provided for @dataFake.
  ///
  /// In en, this message translates to:
  /// **'fakes'**
  String get dataFake;

  /// No description provided for @dataReal.
  ///
  /// In en, this message translates to:
  /// **'real API'**
  String get dataReal;

  /// No description provided for @environment.
  ///
  /// In en, this message translates to:
  /// **'Environment'**
  String get environment;

  /// No description provided for @menuHost.
  ///
  /// In en, this message translates to:
  /// **'Menu host'**
  String get menuHost;

  /// No description provided for @ordersHost.
  ///
  /// In en, this message translates to:
  /// **'Orders host'**
  String get ordersHost;

  /// No description provided for @hostFake.
  ///
  /// In en, this message translates to:
  /// **'fake (offline)'**
  String get hostFake;

  /// No description provided for @licences.
  ///
  /// In en, this message translates to:
  /// **'Licences'**
  String get licences;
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
      <String>['en', 'kk'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'kk':
      return AppLocalizationsKk();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
