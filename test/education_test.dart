import 'package:flutter_test/flutter_test.dart';
import 'package:myportofolio_mobile/models/education.dart';

void main() {
  const requiredFields = <String, Object?>{
    'institution': 'Universitas Indonesia',
    'level': 'S1',
    'major': 'Ilmu Komputer',
    'start_year': 2022,
  };

  test('Education reads snake_case and leaves server UUID out of writes', () {
    final fields = {
      ...requiredFields,
      'graduation_year': 2025,
      'is_ongoing': false,
      'description': 'Pencapaian akademik',
    };
    final entry = Education.fromJson({
      'id': 'server-generated-uuid',
      ...fields,
    });

    expect(entry.id, 'server-generated-uuid');
    expect(entry.institution, 'Universitas Indonesia');
    expect(entry.startYear, 2022);
    expect(entry.graduationYear, 2025);
    expect(entry.description, 'Pencapaian akademik');
    expect(entry.toJson(), fields);
  });

  test(
    'Education defaults missing optional fields and can explicitly clear them',
    () {
      final minimal = Education.fromJson(requiredFields);
      expect(minimal.id, isNull);
      expect(minimal.isOngoing, isFalse);
      expect(minimal.graduationYear, isNull);
      expect(minimal.description, isNull);

      final ongoing = Education.fromJson({
        ...requiredFields,
        'graduation_year': null,
        'description': null,
        'is_ongoing': true,
      });
      expect(ongoing.isOngoing, isTrue);
      expect(ongoing.toJson(), {
        ...requiredFields,
        'graduation_year': null,
        'is_ongoing': true,
        'description': null,
      });
    },
  );
}
