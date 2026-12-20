import 'package:flutter_test/flutter_test.dart';
import 'package:live_urdu_text_converter/features/converter/domain/conversion_mode.dart';
import 'package:live_urdu_text_converter/features/converter/domain/urdu_conversion_service.dart';

void main() {
  const service = UrduConversionService();

  test('translates a supported English phrase', () {
    expect(
      service.convert('I am a boy'),
      'میں ایک لڑکا ہوں',
    );
  });

  test('converts common Roman Urdu words', () {
    expect(
      service.convert('main theek hoon'),
      'میں ٹھیک ہوں',
    );
  });

  test('returns empty output for empty input', () {
    expect(service.convert('   '), '');
  });

  test('English mode leaves unknown phrases unchanged', () {
    expect(
      service.convert('an unsupported sentence', mode: ConversionMode.english),
      'an unsupported sentence',
    );
  });
}
