import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:taskit/src/providers/notifiers/time_ago_notifier.dart';
import 'package:timeago/timeago.dart' as timeago;

void main() {
  test('TimeAgoNotifier updates dynamically based on elapsed time', () {
    fakeAsync((async) {
      // Initialize the container for testing
      final container = ProviderContainer();
      addTearDown(container.dispose);

      // Test start time (e.g., 2 hours ago)
      final now = DateTime.now();
      final dateTime = now.subtract(const Duration(hours: 2));

      // Watch the notifier
      final provider = timeAgoProvider(dateTime);
      expect(container.read(provider), timeago.format(dateTime));

      // Simulate 1 hour passing (should trigger hourly update)
      async.elapse(const Duration(hours: 1));
      container.refresh(provider); // Refresh the provider
      expect(container.read(provider), timeago.format(dateTime));

      // Simulate 23 hours passing (should now update daily)
      async.elapse(const Duration(hours: 23));
      container.refresh(provider); // Refresh the provider
      expect(container.read(provider), timeago.format(dateTime));
    });
  });
}
