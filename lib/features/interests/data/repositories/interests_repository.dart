import '../models/interest_model.dart';

/// Thrown by an [InterestsRepository] when a request fails.
class InterestsException implements Exception {
  const InterestsException({this.isNetwork = false, this.message});

  final bool isNetwork;
  final String? message;

  @override
  String toString() => 'InterestsException(network: $isNetwork, $message)';
}

/// Interests backend contract. UI never uses this directly: InterestsProvider does.
abstract class InterestsRepository {
  Future<List<InterestModel>> getInterests();

  Future<void> saveUserInterests({
    required String userId,
    required List<String> interestIds,
  });
}
