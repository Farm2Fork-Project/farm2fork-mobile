final RegExp _objectId = RegExp(r'^[a-fA-F0-9]{24}$');
final RegExp _slugId = RegExp(r'(?:^|-)([a-fA-F0-9]{24})$');

/// Extracts the 24-hex product id from a web product slug
/// (e.g. `chaunsa-mangoes-grade-a-6acf31a55ab403729542ef2c`) or bare id.
String? parseProductIdFromSlug(String slug) {
  var value = slug;
  try {
    value = Uri.decodeComponent(slug);
  } catch (_) {
    // Malformed escapes fall through and fail the id check below.
  }
  if (_objectId.hasMatch(value)) return value.toLowerCase();
  final match = _slugId.firstMatch(value);
  return match?.group(1)?.toLowerCase();
}
