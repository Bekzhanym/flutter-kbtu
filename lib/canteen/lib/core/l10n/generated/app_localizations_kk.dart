// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Kazakh (`kk`).
class AppLocalizationsKk extends AppLocalizations {
  AppLocalizationsKk([String locale = 'kk']) : super(locale);

  @override
  String get appTitle => 'ҚБТУ асханасы';

  @override
  String get retry => 'Қайталау';

  @override
  String get cancel => 'Артқа';

  @override
  String get goBack => 'Артқа қайту';

  @override
  String get loading => 'Жүктелуде…';

  @override
  String get staleData => 'Сақталған деректер · байланыс жоқ';

  @override
  String get errorNoConnectionTitle => 'Байланыс жоқ';

  @override
  String get errorNoConnection => 'Байланыс жоқ. Желіні тексеріңіз.';

  @override
  String get errorUnauthorizedTitle => 'Жүйеге кірмегенсіз';

  @override
  String get errorUnauthorized => 'Сеанс аяқталды. Қайта кіріңіз.';

  @override
  String get errorNotFoundTitle => 'Табылмады';

  @override
  String get errorNotFound => 'Бұл енді жоқ. Артқа қайтып, басқасын таңдаңыз.';

  @override
  String errorClientTitle(int status) {
    return 'Сұрау қабылданбады ($status)';
  }

  @override
  String errorClient(int status) {
    return 'Сұрау қабылданбады ($status).';
  }

  @override
  String errorServerTitle(int status) {
    return 'Сервер қатесі ($status)';
  }

  @override
  String errorServer(int status) {
    return 'Сервер қатесі ($status). Қайталап көріңіз.';
  }

  @override
  String get errorBadResponseTitle => 'Жауап оқылмады';

  @override
  String get errorBadResponse =>
      'Сервер жіберген деректерді оқу мүмкін болмады.';

  @override
  String get today => 'Бүгін';

  @override
  String get tomorrow => 'Ертең';

  @override
  String get yesterday => 'Кеше';

  @override
  String month(String month) {
    String _temp0 = intl.Intl.selectLogic(
      month,
      {
        'm1': 'қаңтар',
        'm2': 'ақпан',
        'm3': 'наурыз',
        'm4': 'сәуір',
        'm5': 'мамыр',
        'm6': 'маусым',
        'm7': 'шілде',
        'm8': 'тамыз',
        'm9': 'қыркүйек',
        'm10': 'қазан',
        'm11': 'қараша',
        'm12': 'желтоқсан',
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
    return '$year ж. $day $month';
  }

  @override
  String get navMenu => 'Мәзір';

  @override
  String get navOrders => 'Тапсырыстар';

  @override
  String get navSettings => 'Баптаулар';

  @override
  String get onboardingMenuTitle => 'Бүгінгі мәзір';

  @override
  String get onboardingMenuText =>
      'Асхана мәзірін санаттар бойынша қараңыз немесе тағамды аты бойынша іздеңіз.';

  @override
  String get onboardingTimeTitle => 'Уақытына тапсырыс';

  @override
  String get onboardingTimeText =>
      'Тағамды, порция санын және сабақ арасында келетін уақытыңызды таңдаңыз.';

  @override
  String get onboardingQueueTitle => 'Кезексіз алыңыз';

  @override
  String get onboardingQueueText =>
      'Тапсырысыңыз сізді сөреде күтеді. Оны кез келген уақытта өзгертуге немесе одан бас тартуға болады.';

  @override
  String get skip => 'Өткізіп жіберу';

  @override
  String get next => 'Келесі';

  @override
  String get getStarted => 'Бастау';

  @override
  String get signIn => 'Кіру';

  @override
  String get wrongCredentials => 'Пошта немесе құпиясөз қате.';

  @override
  String get emailLabel => 'ҚБТУ поштасы';

  @override
  String get passwordLabel => 'Құпиясөз';

  @override
  String passwordHelper(int min) {
    return 'Демо кіру: кемінде $min таңбалы кез келген құпиясөз';
  }

  @override
  String get show => 'Көрсету';

  @override
  String get hide => 'Жасыру';

  @override
  String get emailEmpty => 'Поштаңызды енгізіңіз';

  @override
  String get emailInvalid => 'Бұл пошта мекенжайына ұқсамайды';

  @override
  String emailDomain(String domain) {
    return '@$domain поштасын пайдаланыңыз';
  }

  @override
  String get passwordEmpty => 'Құпиясөзді енгізіңіз';

  @override
  String get searchHint => 'Тағам іздеу';

  @override
  String get clear => 'Тазалау';

  @override
  String get menuLoading => 'Мәзір жүктелуде…';

  @override
  String get nothingFound => 'Ештеңе табылмады';

  @override
  String noMatch(String query) {
    return '«$query» бойынша тағам жоқ.';
  }

  @override
  String get clearSearch => 'Іздеуді тазалау';

  @override
  String get categoryEmptyTitle => 'Бүгін мұнда тағам жоқ';

  @override
  String get categoryEmpty => 'Бұл санат бос. Жаңартып көріңіз.';

  @override
  String get refresh => 'Жаңарту';

  @override
  String category(String name) {
    String _temp0 = intl.Intl.selectLogic(
      name,
      {
        'Beef': 'Сиыр еті',
        'Breakfast': 'Таңғы ас',
        'Chicken': 'Тауық еті',
        'Dessert': 'Десерт',
        'Goat': 'Ешкі еті',
        'Lamb': 'Қой еті',
        'Miscellaneous': 'Әртүрлі',
        'Pasta': 'Паста',
        'Pork': 'Шошқа еті',
        'Seafood': 'Теңіз өнімдері',
        'Side': 'Гарнир',
        'Starter': 'Жеңіл тағам',
        'Vegan': 'Вегандық',
        'Vegetarian': 'Вегетариандық',
        'other': '$name',
      },
    );
    return '$_temp0';
  }

  @override
  String get dish => 'Тағам';

  @override
  String dishNumber(String id) {
    return '№$id тағам';
  }

  @override
  String get dishPhoto => 'Тағам суреті';

  @override
  String get dishLoading => 'Тағам жүктелуде…';

  @override
  String get orderForPickup => 'Тапсырыс беру';

  @override
  String get ingredients => 'Құрамы';

  @override
  String get howCooked => 'Қалай дайындалады';

  @override
  String ordered(String day, String time) {
    return 'Тапсырыс қабылданды. Алып кету уақыты: $day, $time.';
  }

  @override
  String get ordersLoading => 'Тапсырыстар жүктелуде…';

  @override
  String get ordersEmptyTitle => 'Әзірге тапсырыс жоқ';

  @override
  String get ordersEmpty =>
      'Мәзірден тағам таңдап, алып кетуге тапсырыс беріңіз.';

  @override
  String get openMenu => 'Мәзірді ашу';

  @override
  String notUpdated(String reason) {
    return 'Жаңартылмады. $reason';
  }

  @override
  String get nothingWaiting => 'Сізді күтіп тұрған тапсырыс жоқ';

  @override
  String waitingForPickup(int count) {
    return 'Алуды күтіп тұр: $count';
  }

  @override
  String toPay(String sum) {
    return 'Төлеу: $sum';
  }

  @override
  String get statusPlaced => 'Қабылданды';

  @override
  String get statusReady => 'Дайын';

  @override
  String get statusCollected => 'Алынды';

  @override
  String get statusCancelled => 'Бас тартылды';

  @override
  String get order => 'Тапсырыс';

  @override
  String get orderGoneTitle => 'Бұл тапсырыс жоқ';

  @override
  String get orderGone => 'Ол жойылған. Тапсырыстарыңызға қайтыңыз.';

  @override
  String get portions => 'Порция саны';

  @override
  String get pickup => 'Алып кету';

  @override
  String get payAtCounter => 'Сөреде төленеді';

  @override
  String get comment => 'Пікір';

  @override
  String get orderedAt => 'Тапсырыс берілген уақыт';

  @override
  String get change => 'Өзгерту';

  @override
  String get cancelOrder => 'Тапсырыстан бас тарту';

  @override
  String get deleteFromHistory => 'Тарихтан жою';

  @override
  String get cancelOrderTitle => 'Тапсырыстан бас тартасыз ба?';

  @override
  String cancelOrderText(String dish) {
    return '$dish сізге дайындалмайды.';
  }

  @override
  String get orderCancelled => 'Тапсырыстан бас тартылды.';

  @override
  String get deleteOrderTitle => 'Тапсырысты жоясыз ба?';

  @override
  String deleteOrderText(String dish) {
    return '$dish тарихыңыздан жойылады.';
  }

  @override
  String get delete => 'Жою';

  @override
  String get orderDeleted => 'Тапсырыс жойылды.';

  @override
  String notDone(String reason) {
    return 'Орындалмады. $reason';
  }

  @override
  String notSaved(String reason) {
    return 'Сақталмады. $reason';
  }

  @override
  String get discardTitle => 'Өзгерістерді тастайсыз ба?';

  @override
  String get discardText => 'Мұнда өзгерткендеріңіз сақталмайды.';

  @override
  String get discard => 'Тастау';

  @override
  String get changeOrder => 'Тапсырысты өзгерту';

  @override
  String get newOrder => 'Жаңа тапсырыс';

  @override
  String get saveChanges => 'Өзгерістерді сақтау';

  @override
  String get placeOrder => 'Тапсырыс беру';

  @override
  String get kitchenComment => 'Асүйге пікір';

  @override
  String get optional => 'Міндетті емес';

  @override
  String get pickupTime => 'Алып кету уақыты';

  @override
  String get tapToChoose => 'Таңдау үшін басыңыз';

  @override
  String get fewer => 'Азайту';

  @override
  String get more => 'Көбейту';

  @override
  String get pickupEmpty => 'Алып кету уақытын таңдаңыз';

  @override
  String pickupClosed(String from, String to) {
    return 'Асхана $from–$to аралығында ашық';
  }

  @override
  String pickupTooSoon(int minutes) {
    return 'Кемінде $minutes минуттан кейін';
  }

  @override
  String get quantityMin => 'Кемінде біреу';

  @override
  String quantityMax(int max) {
    return 'Бір тапсырыста ең көбі $max';
  }

  @override
  String commentMax(int max) {
    return 'Ең көбі $max таңба';
  }

  @override
  String get profile => 'Профиль';

  @override
  String get fillProfile => 'Профильді толтырыңыз';

  @override
  String get profileHint => 'Аты-жөні, студент ID, фото';

  @override
  String get appearance => 'Көрініс';

  @override
  String get darkMode => 'Қараңғы режим';

  @override
  String get language => 'Тіл';

  @override
  String get app => 'Қолданба';

  @override
  String get about => 'Қолданба туралы';

  @override
  String get signOut => 'Шығу';

  @override
  String get signOutTitle => 'Аккаунттан шығасыз ба?';

  @override
  String get signOutText => 'Тапсырыстарды көру үшін қайта кіру керек болады.';

  @override
  String get studentProfile => 'Студент профилі';

  @override
  String get fullName => 'Аты-жөні';

  @override
  String get studentId => 'Студент ID';

  @override
  String get save => 'Сақтау';

  @override
  String get profileSaved => 'Профиль сақталды.';

  @override
  String get nameEmpty => 'Атыңызды енгізіңіз';

  @override
  String nameMin(int min) {
    return 'Кемінде $min әріп';
  }

  @override
  String nameMax(int max) {
    return 'Ең көбі $max әріп';
  }

  @override
  String get studentIdEmpty => 'Студент ID-ін енгізіңіз';

  @override
  String get studentIdFormat => 'Мысалы, 22B030123: жыл, әріп, 6 сан';

  @override
  String get takePhoto => 'Суретке түсіру';

  @override
  String get choosePhoto => 'Фото таңдау';

  @override
  String get noCamera => 'Бұл құрылғыда камера жоқ.';

  @override
  String get pickerFailed => 'Фото таңдауды ашу мүмкін болмады.';

  @override
  String get cameraDenied =>
      'Камераға рұқсат жоқ. Қайта сұраңыз немесе галереядан таңдаңыз.';

  @override
  String get cameraRestricted => 'Бұл құрылғыда камераға шектеу қойылған.';

  @override
  String get cameraOffTitle => 'Камераға рұқсат берілмеген';

  @override
  String get cameraOffText =>
      'Сіз рұқсат бермегендіктен, жүйе қайта сұрамайды. Суретке түсіру үшін баптауларды ашып, осы қолданбаға камераны қосыңыз. Фотоны галереядан да таңдай аласыз.';

  @override
  String get notNow => 'Қазір емес';

  @override
  String get openSettings => 'Баптауларды ашу';

  @override
  String get version => 'Нұсқа';

  @override
  String get buildMode => 'Жинақ режимі';

  @override
  String get data => 'Деректер';

  @override
  String get dataFake => 'жалған деректер';

  @override
  String get dataReal => 'нақты API';

  @override
  String get environment => 'Орта';

  @override
  String get menuHost => 'Мәзір сервері';

  @override
  String get ordersHost => 'Тапсырыс сервері';

  @override
  String get hostFake => 'жалған (офлайн)';

  @override
  String get licences => 'Лицензиялар';
}
