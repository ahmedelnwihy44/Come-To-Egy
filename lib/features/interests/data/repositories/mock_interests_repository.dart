import '../../../../core/resources/images.dart';
import '../../../../core/storage/app_preferences.dart';
import '../models/interest_model.dart';
import 'interests_repository.dart';

/// Fake interests API with network-like delays.
/// Set [failFirstLoad] to see the offline/error state once, then "Try again".
class MockInterestsRepository implements InterestsRepository {
  MockInterestsRepository({
    this.delay = const Duration(milliseconds: 900),
    this.failFirstLoad = false,
    AppPreferences? prefs,
  }) : _prefs = prefs;

  final Duration delay;

  /// Keeps the picks on the device, so Profile › My interests shows them.
  final AppPreferences? _prefs;
  bool failFirstLoad;

  /// Saved selections per user (inspect in tests).
  final Map<String, List<String>> savedInterests = {};

  static const List<InterestModel> _interests = [
    InterestModel(
      id: 'pharaonic',
      name: 'Pharaonic',
      imageUrl: AppImages.interestPharaonic,
    ),
    InterestModel(
      id: 'islamic',
      name: 'Islamic',
      imageUrl: AppImages.interestIslamic,
    ),
    InterestModel(
      id: 'coptic',
      name: 'Coptic',
      imageUrl: AppImages.interestCoptic,
    ),
    InterestModel(
      id: 'museums',
      name: 'Museums',
      imageUrl: AppImages.interestMuseums,
    ),
    InterestModel(
      id: 'temples',
      name: 'Temples',
      imageUrl: AppImages.interestTemples,
    ),
    InterestModel(
      id: 'historic_streets',
      name: 'Historic Streets',
      imageUrl: AppImages.interestHistoricStreets,
    ),
    InterestModel(
      id: 'greco_roman',
      name: 'Greco-Roman',
      imageUrl: AppImages.interestGrecoRoman,
    ),
    InterestModel(
      id: 'nature_beaches',
      name: 'Nature & Beaches',
      imageUrl: AppImages.interestNatureBeaches,
    ),
  ];

  @override
  Future<List<InterestModel>> getInterests() async {
    await Future<void>.delayed(delay);
    if (failFirstLoad) {
      failFirstLoad = false;
      throw const InterestsException(isNetwork: true);
    }
    // Round-trip through JSON like a real response would.
    return _interests.map((i) => InterestModel.fromJson(i.toJson())).toList();
  }

  @override
  Future<void> saveUserInterests({
    required String userId,
    required List<String> interestIds,
  }) async {
    await Future<void>.delayed(delay);
    savedInterests[userId] = List.unmodifiable(interestIds);
    await _prefs?.setInterestIds(interestIds.toSet());
  }
}
