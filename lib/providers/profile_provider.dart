import 'package:flutter/widgets.dart';

import '../core/models/load_state.dart';
import '../core/services/photo_picker.dart';
import '../features/home/data/models/category_model.dart';
import '../features/home/data/models/place_filters.dart';
import '../features/home/data/models/place_model.dart';
import '../features/home/data/repositories/places_repository.dart';
import '../features/hotels/data/models/hotel_model.dart';
import '../features/hotels/data/repositories/hotels_repository.dart';
import '../features/interests/data/models/interest_model.dart';
import '../features/interests/data/repositories/interests_repository.dart';
import '../features/profile/data/models/profile_models.dart';
import '../features/profile/data/repositories/profile_repository.dart';
import '../core/resources/strings.dart';
import '../core/storage/app_preferences.dart';
import '../core/storage/local_database.dart';
import '../core/utils/data_text.dart';

bool _isNetwork(Object e) => switch (e) {
  ProfileException(:final isNetwork) => isNetwork,
  HotelsException(:final isNetwork) => isNetwork,
  InterestsException(:final isNetwork) => isNetwork,
  _ => false,
};

/// The signed-in user's profile and app language, shared app-wide
/// (Profile header, Edit profile, the language toggle).
///
/// The language is saved on the device ([AppPreferences]) and comes back on
/// the next launch; English is the default on first launch.
class ProfileProvider extends ChangeNotifier {
  ProfileProvider(this._repository, {AppPreferences? prefs, LocalDatabase? db})
    : _prefs = prefs,
      _db = db,
      _language = prefs?.languageCode == 'ar'
          ? AppLanguage.arabic
          : AppLanguage.english;

  final ProfileRepository _repository;
  final AppPreferences? _prefs;
  final LocalDatabase? _db;

  LoadState _state = LoadState.initial;
  UserProfile? _profile;
  AppLanguage _language;
  bool _isNetworkError = false;

  LoadState get state => _state;
  UserProfile? get profile => _profile;
  AppLanguage get language => _language;
  bool get isNetworkError => _isNetworkError;

  /// MaterialApp.locale; Arabic lays the app out right to left.
  Locale get locale => switch (_language) {
    AppLanguage.english => const Locale('en'),
    AppLanguage.arabic => const Locale('ar'),
  };

  Future<void> load() async {
    _state = LoadState.loading;
    notifyListeners();
    try {
      _profile = await _repository.getProfile();
      _state = LoadState.loaded;
    } catch (e) {
      _isNetworkError = _isNetwork(e);
      _state = LoadState.error;
    }
    notifyListeners();
  }

  Future<void> ensureLoaded() async {
    if (_state == LoadState.initial || _state == LoadState.error) {
      await load();
    }
  }

  void setLanguage(AppLanguage language) {
    if (_language == language) return;
    _language = language;
    _prefs?.setLanguageCode(locale.languageCode);
    notifyListeners();
  }

  /// After Edit profile saves.
  void replaceProfile(UserProfile profile) {
    _profile = profile;
    _state = LoadState.loaded;
    notifyListeners();
  }

  /// Ends the session. Returns false when the request failed.
  Future<bool> logout() async {
    try {
      await _repository.logout();
      // The account's data stays (it lives on the server); only the
      // remembered session is forgotten.
      await _prefs?.clearSession();
      _clear();
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<bool> deleteAccount() async {
    try {
      await _repository.deleteAccount();
      // Nothing of the account is kept on the device.
      await _prefs?.clearUserData();
      await _db?.clear();
      _clear();
      return true;
    } catch (_) {
      return false;
    }
  }

  void _clear() {
    _profile = null;
    _state = LoadState.initial;
    notifyListeners();
  }
}

/// Edit profile (88:7041).
class EditProfileProvider extends ChangeNotifier {
  EditProfileProvider(this._repository, this._picker, UserProfile initial)
    : _initial = initial,
      _countryCode = initial.countryCode,
      _dateOfBirth = initial.dateOfBirth,
      _photoUrl = initial.photoUrl;

  final ProfileRepository _repository;
  final PhotoPicker _picker;
  final UserProfile _initial;

  static final RegExp _emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  String? _countryCode;
  DateTime? _dateOfBirth;
  String? _photoUrl;
  PickedPhoto? _newPhoto;
  bool _isSaving = false;
  bool _submitted = false;
  String _name = '';
  String _email = '';
  bool _disposed = false;

  UserProfile get initial => _initial;
  String? get countryCode => _countryCode;
  DateTime? get dateOfBirth => _dateOfBirth;
  String? get photoUrl => _photoUrl;
  bool get isSaving => _isSaving;

  /// "Please enter your name" after a save attempt.
  bool get nameMissing => _submitted && _name.trim().isEmpty;
  bool get emailInvalid => _submitted && !_emailPattern.hasMatch(_email.trim());

  void setCountry(String code) {
    _countryCode = code;
    _notify();
  }

  void setDateOfBirth(DateTime date) {
    _dateOfBirth = date;
    _notify();
  }

  /// Picks a new photo from the gallery; shown at once, uploaded on save.
  Future<void> pickPhoto() async {
    final photo = await _picker.pickPhoto();
    if (photo == null) return;
    _newPhoto = photo;
    _photoUrl = Uri.dataFromBytes(
      photo.bytes,
      mimeType: photo.mimeType,
    ).toString();
    _notify();
  }

  /// Returns the saved profile, or null when the form is invalid or the
  /// request failed ([failed] tells which).
  Future<UserProfile?> save({
    required String name,
    required String email,
    required String phone,
  }) async {
    _name = name;
    _email = email;
    _submitted = true;
    _failed = false;
    if (nameMissing || emailInvalid) {
      _notify();
      return null;
    }
    _isSaving = true;
    _notify();
    try {
      var photoUrl = _initial.photoUrl;
      if (_newPhoto != null) {
        photoUrl = await _repository.uploadPhoto(_newPhoto!);
      }
      final trimmedPhone = phone.trim();
      final saved = await _repository.updateProfile(
        _initial.copyWith(
          fullName: name.trim(),
          email: email.trim(),
          phone: () => trimmedPhone.isEmpty ? null : trimmedPhone,
          countryCode: () => _countryCode,
          dateOfBirth: () => _dateOfBirth,
          photoUrl: () => photoUrl,
        ),
      );
      return saved;
    } catch (_) {
      _failed = true;
      return null;
    } finally {
      _isSaving = false;
      _notify();
    }
  }

  bool _failed = false;
  bool get failed => _failed;

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}

enum SavedTab { places, hotels }

/// Saved (88:7142): places and hotels the user saved with the heart or
/// bookmark. The ids come from SavedPlacesProvider.
class SavedProvider extends ChangeNotifier {
  SavedProvider(this._places, this._hotels);

  final PlacesRepository _places;
  final HotelsRepository _hotels;

  LoadState _state = LoadState.initial;
  List<PlaceModel> _allPlaces = const [];
  List<HotelModel> _allHotels = const [];
  Map<String, String> _categoryNames = const {};
  bool _isNetworkError = false;
  SavedTab _tab = SavedTab.places;
  String? _city;

  LoadState get state => _state;
  bool get isNetworkError => _isNetworkError;
  SavedTab get tab => _tab;

  /// Selected city chip; null = All.
  String? get city => _city;

  Future<void> load() async {
    _state = LoadState.loading;
    notifyListeners();
    try {
      final results = await Future.wait([
        _places.filterPlaces(const PlaceFilters()),
        _hotels.getHotels(const HotelFilters()),
        _places.getCategories(),
      ]);
      _allPlaces = results[0] as List<PlaceModel>;
      _allHotels = results[1] as List<HotelModel>;
      _categoryNames = {
        for (final c in results[2] as List<CategoryModel>) c.id: c.name,
      };
      _state = LoadState.loaded;
    } catch (e) {
      _isNetworkError = _isNetwork(e);
      _state = LoadState.error;
    }
    notifyListeners();
  }

  void setTab(SavedTab tab) {
    if (_tab == tab) return;
    _tab = tab;
    _city = null;
    notifyListeners();
  }

  void setCity(String? city) {
    _city = city;
    notifyListeners();
  }

  /// "Temples" for "Luxor · Temples".
  String categoryName(PlaceModel place) =>
      _categoryNames[place.mainCategoryId] ?? '';

  List<PlaceModel> places(Set<String> ids) =>
      _allPlaces.where((p) => ids.contains(p.id)).toList();

  List<HotelModel> hotels(Set<String> ids) =>
      _allHotels.where((h) => ids.contains(h.id)).toList();

  /// City chips for the open tab, in first-seen order.
  List<String> cities(Set<String> ids) => {
    for (final c
        in _tab == SavedTab.places
            ? places(ids).map((p) => p.city)
            : hotels(ids).map((h) => h.city))
      c,
  }.toList();

  List<PlaceModel> visiblePlaces(Set<String> ids) =>
      places(ids).where((p) => _city == null || p.city == _city).toList();

  List<HotelModel> visibleHotels(Set<String> ids) =>
      hotels(ids).where((h) => _city == null || h.city == _city).toList();
}

enum MyReviewsFilter { all, landmarks, hotels }

/// My reviews (88:7304).
class MyReviewsProvider extends ChangeNotifier {
  MyReviewsProvider(this._repository);

  final ProfileRepository _repository;

  LoadState _state = LoadState.initial;
  List<MyReview> _reviews = const [];
  MyReviewsFilter _filter = MyReviewsFilter.all;
  bool _isNetworkError = false;

  LoadState get state => _state;
  bool get isNetworkError => _isNetworkError;
  MyReviewsFilter get filter => _filter;
  List<MyReview> get reviews => _reviews;

  int get reviewCount => _reviews.length;
  int get photoCount => _reviews.fold(0, (sum, r) => sum + r.photos.length);
  int get helpfulCount => _reviews.fold(0, (sum, r) => sum + r.helpfulCount);

  List<MyReview> get visible => switch (_filter) {
    MyReviewsFilter.all => _reviews,
    MyReviewsFilter.landmarks =>
      _reviews.where((r) => r.target == ReviewTarget.landmark).toList(),
    MyReviewsFilter.hotels =>
      _reviews.where((r) => r.target == ReviewTarget.hotel).toList(),
  };

  Future<void> load() async {
    _state = LoadState.loading;
    notifyListeners();
    try {
      _reviews = await _repository.getMyReviews();
      _state = _reviews.isEmpty ? LoadState.empty : LoadState.loaded;
    } catch (e) {
      _isNetworkError = _isNetwork(e);
      _state = LoadState.error;
    }
    notifyListeners();
  }

  void setFilter(MyReviewsFilter filter) {
    _filter = filter;
    notifyListeners();
  }

  /// Removes the review right away; puts it back and returns false when
  /// the request fails.
  Future<bool> delete(MyReview review) async {
    final index = _reviews.indexOf(review);
    _reviews = [..._reviews]..remove(review);
    _state = _reviews.isEmpty ? LoadState.empty : LoadState.loaded;
    notifyListeners();
    try {
      await _repository.deleteReview(review.id);
      return true;
    } catch (_) {
      _reinsert(review, index);
      return false;
    }
  }

  /// Undo after [delete].
  Future<bool> restore(MyReview review) async {
    try {
      await _repository.restoreReview(review);
      _reinsert(review, null);
      return true;
    } catch (_) {
      return false;
    }
  }

  void _reinsert(MyReview review, int? index) {
    if (_reviews.any((r) => r.id == review.id)) return;
    final list = [..._reviews];
    if (index != null && index <= list.length) {
      list.insert(index, review);
    } else {
      list
        ..add(review)
        ..sort((a, b) => b.date.compareTo(a.date));
    }
    _reviews = list;
    _state = LoadState.loaded;
    notifyListeners();
  }
}

/// My interests (88:7485): same tiles as onboarding, at least 3.
class MyInterestsProvider extends ChangeNotifier {
  MyInterestsProvider(this._interests, this._profile);

  final InterestsRepository _interests;
  final ProfileRepository _profile;

  static const int minSelection = 3;

  LoadState _state = LoadState.initial;
  List<InterestModel> _all = const [];
  Set<String> _saved = const {};
  final Set<String> _selected = {};
  bool _isNetworkError = false;
  bool _isSaving = false;

  LoadState get state => _state;
  List<InterestModel> get interests => _all;
  bool get isNetworkError => _isNetworkError;
  bool get isSaving => _isSaving;
  int get selectedCount => _selected.length;
  bool isSelected(String id) => _selected.contains(id);
  bool get canSave => _selected.length >= minSelection;
  bool get hasChanges =>
      _selected.length != _saved.length || !_selected.containsAll(_saved);

  Future<void> load() async {
    _state = LoadState.loading;
    notifyListeners();
    try {
      final results = await Future.wait([
        _interests.getInterests(),
        _profile.getInterestIds(),
      ]);
      _all = results[0] as List<InterestModel>;
      _saved = results[1] as Set<String>;
      _selected
        ..clear()
        ..addAll(_saved);
      _state = _all.isEmpty ? LoadState.empty : LoadState.loaded;
    } catch (e) {
      _isNetworkError = _isNetwork(e);
      _state = LoadState.error;
    }
    notifyListeners();
  }

  void toggle(String id) {
    if (!_selected.remove(id)) _selected.add(id);
    notifyListeners();
  }

  Future<bool> save() async {
    if (!canSave) return false;
    _isSaving = true;
    notifyListeners();
    try {
      await _profile.saveInterestIds({..._selected});
      _saved = {..._selected};
      return true;
    } catch (_) {
      return false;
    } finally {
      _isSaving = false;
      notifyListeners();
    }
  }
}

enum DiscoverySort { newest, byPlace, byCity }

/// My Discoveries (88:7577).
class DiscoveriesProvider extends ChangeNotifier {
  DiscoveriesProvider(this._repository);

  final ProfileRepository _repository;

  LoadState _state = LoadState.initial;
  List<Discovery> _items = const [];
  DiscoverySort _sort = DiscoverySort.newest;
  bool _isNetworkError = false;

  LoadState get state => _state;
  bool get isNetworkError => _isNetworkError;
  DiscoverySort get sort => _sort;
  int get photoCount => _items.length;
  int get placeCount => _items.map((d) => d.name).toSet().length;

  List<Discovery> get items {
    final list = [..._items];
    switch (_sort) {
      case DiscoverySort.newest:
        list.sort((a, b) => b.scannedAt.compareTo(a.scannedAt));
      case DiscoverySort.byPlace:
        list.sort((a, b) => a.name.compareTo(b.name));
      case DiscoverySort.byCity:
        list.sort((a, b) {
          final byCity = a.city.compareTo(b.city);
          return byCity != 0 ? byCity : b.scannedAt.compareTo(a.scannedAt);
        });
    }
    return list;
  }

  Future<void> load() async {
    _state = LoadState.loading;
    notifyListeners();
    try {
      _items = await _repository.getDiscoveries();
      _state = _items.isEmpty ? LoadState.empty : LoadState.loaded;
    } catch (e) {
      _isNetworkError = _isNetwork(e);
      _state = LoadState.error;
    }
    notifyListeners();
  }

  void setSort(DiscoverySort sort) {
    _sort = sort;
    notifyListeners();
  }
}

/// Notification settings (89:7600) and Privacy (89:7798) toggles.
class SettingsProvider extends ChangeNotifier {
  SettingsProvider(this._repository);

  final ProfileRepository _repository;

  LoadState _state = LoadState.initial;
  Map<SettingKey, bool> _values = const {};
  bool _isNetworkError = false;
  bool _disposed = false;

  LoadState get state => _state;
  bool get isNetworkError => _isNetworkError;
  bool value(SettingKey key) => _values[key] ?? false;

  Future<void> load() async {
    _state = LoadState.loading;
    _notify();
    try {
      _values = await _repository.getSettings();
      _state = LoadState.loaded;
    } catch (e) {
      _isNetworkError = _isNetwork(e);
      _state = LoadState.error;
    }
    _notify();
  }

  /// Flips the toggle right away; flips it back and returns false when
  /// saving fails.
  Future<bool> toggle(SettingKey key) async {
    final next = !value(key);
    _values = {..._values, key: next};
    _notify();
    try {
      await _repository.setSetting(key, next);
      return true;
    } catch (_) {
      _values = {..._values, key: !next};
      _notify();
      return false;
    }
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}

enum ChangePasswordResult { success, wrongPassword, failed }

/// Change password (89:7713): live rule checks.
class ChangePasswordProvider extends ChangeNotifier {
  ChangePasswordProvider(this._repository);

  final ProfileRepository _repository;

  static const int minLength = 8;
  static final RegExp _digit = RegExp(r'\d');
  static final RegExp _symbol = RegExp(r'[^A-Za-z0-9\s]');

  String _current = '';
  String _new = '';
  String _confirm = '';
  bool _isSaving = false;
  bool _wrongCurrent = false;
  bool _disposed = false;

  bool get hasMinLength => _new.length >= minLength;
  bool get hasNumber => _digit.hasMatch(_new);
  bool get hasSymbol => _symbol.hasMatch(_new);
  bool get rulesMet => hasMinLength && hasNumber && hasSymbol;

  /// Shown once the confirm field has text that differs.
  bool get confirmMismatch => _confirm.isNotEmpty && _confirm != _new;
  bool get wrongCurrent => _wrongCurrent;
  bool get isSaving => _isSaving;
  bool get canSubmit =>
      _current.isNotEmpty && rulesMet && _confirm == _new && !_isSaving;

  void setCurrent(String value) {
    _current = value;
    _wrongCurrent = false;
    _notify();
  }

  void setNew(String value) {
    _new = value;
    _notify();
  }

  void setConfirm(String value) {
    _confirm = value;
    _notify();
  }

  Future<ChangePasswordResult> submit() async {
    if (!canSubmit) return ChangePasswordResult.failed;
    _isSaving = true;
    _notify();
    try {
      await _repository.changePassword(current: _current, newPassword: _new);
      return ChangePasswordResult.success;
    } on ProfileException catch (e) {
      if (e.kind == ProfileErrorKind.wrongPassword) {
        _wrongCurrent = true;
        return ChangePasswordResult.wrongPassword;
      }
      return ChangePasswordResult.failed;
    } catch (_) {
      return ChangePasswordResult.failed;
    } finally {
      _isSaving = false;
      _notify();
    }
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}

/// Help centre (89:7918): FAQ search and accordion, contacts.
class HelpCenterProvider extends ChangeNotifier {
  HelpCenterProvider(this._repository);

  final ProfileRepository _repository;

  LoadState _state = LoadState.initial;
  HelpInfo? _info;
  String _query = '';
  String? _expandedId;
  bool _isNetworkError = false;

  LoadState get state => _state;
  HelpInfo? get info => _info;
  String get query => _query;
  bool get isNetworkError => _isNetworkError;
  bool isExpanded(String id) => _expandedId == id;

  /// Questions or answers containing every word of the search.
  List<FaqItem> get faqs {
    final all = _info?.faqs ?? const <FaqItem>[];
    final words = searchQuery(
      _query,
    ).split(RegExp(r'\s+')).where((w) => w.isNotEmpty).toList();
    if (words.isEmpty) return all;
    return all.where((f) {
      final text = searchText('${f.question} ${f.answer}');
      return words.every(text.contains);
    }).toList();
  }

  Future<void> load() async {
    _state = LoadState.loading;
    notifyListeners();
    try {
      _info = await _repository.getHelpInfo();
      _expandedId = _info!.faqs.isEmpty ? null : _info!.faqs.first.id;
      _state = LoadState.loaded;
    } catch (e) {
      _isNetworkError = _isNetwork(e);
      _state = LoadState.error;
    }
    notifyListeners();
  }

  void setQuery(String query) {
    _query = query;
    notifyListeners();
  }

  /// One answer open at a time.
  void toggle(String id) {
    _expandedId = _expandedId == id ? null : id;
    notifyListeners();
  }
}

/// Delete account (98:8379): the button unlocks when DELETE (Arabic: حذف)
/// is typed.
class DeleteAccountController extends ValueNotifier<String> {
  DeleteAccountController() : super('');

  static String get confirmWord => AppStrings.deleteConfirmWord;

  bool get confirmed {
    final typed = value.trim();
    return typed == confirmWord || typed.toUpperCase() == 'DELETE';
  }
}
