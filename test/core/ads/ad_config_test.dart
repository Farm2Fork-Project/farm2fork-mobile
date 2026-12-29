import 'package:farm2fork_mobile/core/ads/ad_config.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('non-release builds only request Google test ads', () {
    const testPublisher = 'ca-app-pub-3940256099942544/';
    expect(AdUnits.banner, startsWith(testPublisher));
    expect(AdUnits.native, startsWith(testPublisher));
  });

  test('feed ads follow the third post, then every eighth', () {
    final positions = [
      for (var i = 0; i < 20; i++)
        if (showsFeedAdAfter(i)) i,
    ];
    expect(positions, [2, 10, 18]);
  });
}
