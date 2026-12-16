import '../../../../core/models/review.dart';

/// Community reports (272:10861, 272:11152). Our team checks each report
/// within 24 hours. Throws on failure.
abstract class ReportsRepository {
  Future<void> reportReview(String reviewId, ReviewReportReason reason);

  Future<void> reportPhoto(
    String reviewId,
    String photoUrl,
    PhotoReportReason reason,
  );
}

/// Fake reports API. [failNextRequests] makes the next N calls fail.
class MockReportsRepository implements ReportsRepository {
  MockReportsRepository({
    this.delay = const Duration(milliseconds: 600),
    this.failNextRequests = 0,
  });

  final Duration delay;
  int failNextRequests;

  /// What was reported, newest last (for tests).
  final List<String> sent = [];

  Future<void> _request() async {
    await Future<void>.delayed(delay);
    if (failNextRequests > 0) {
      failNextRequests--;
      throw Exception('network');
    }
  }

  @override
  Future<void> reportReview(String reviewId, ReviewReportReason reason) async {
    await _request();
    sent.add('review:$reviewId:${reason.name}');
  }

  @override
  Future<void> reportPhoto(
    String reviewId,
    String photoUrl,
    PhotoReportReason reason,
  ) async {
    await _request();
    sent.add('photo:$reviewId:${reason.name}');
  }
}
