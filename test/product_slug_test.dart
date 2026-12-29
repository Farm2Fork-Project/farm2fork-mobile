import 'package:flutter_test/flutter_test.dart';
import 'package:farm2fork_mobile/app/navigation/product_slug.dart';

void main() {
  const id = '6acf31a55ab403729542ef2c';

  test('extracts product id from web slugs and bare ids', () {
    expect(parseProductIdFromSlug('chaunsa-mangoes-grade-a-$id'), id);
    expect(parseProductIdFromSlug(id.toUpperCase()), id);
    expect(parseProductIdFromSlug(Uri.encodeComponent('mango-$id')), id);
  });

  test('rejects invalid slugs', () {
    expect(parseProductIdFromSlug(''), isNull);
    expect(parseProductIdFromSlug('chaunsa-mangoes'), isNull);
    expect(parseProductIdFromSlug('mango-12345'), isNull);
  });
}
