import 'package:flutter_test/flutter_test.dart';
import 'package:anbiy_supplications/models/supplication.dart';

void main() {
  test('Supplication serialization to and from JSON works correctly', () {
    final sup = Supplication(
      id: 'test_1',
      prophetId: 'adam',
      prophetName: 'آدم عليه السلام',
      text: 'رَبَّنَا ظَلَمْنَا أَنفُسَنَا',
      source: 'سورة الأعراف',
      explanation: 'توبة واعتراف بالذنب',
      isFavorite: true,
    );

    final json = sup.toJson();
    final reconstructed = Supplication.fromJson(json);

    expect(reconstructed.id, sup.id);
    expect(reconstructed.prophetName, sup.prophetName);
    expect(reconstructed.text, sup.text);
    expect(reconstructed.isFavorite, true);
  });
}
