import 'package:flutter_test/flutter_test.dart';
import 'package:artchit/models/user_model.dart';

void main() {
  group('UserModel', () {
    test('fromJson creates model correctly', () {
      final json = {'id': 1, 'name': 'John', 'email': 'john@example.com'};
      final model = UserModel.fromJson(json);
      expect(model.id, 1);
      expect(model.name, 'John');
      expect(model.email, 'john@example.com');
    });

    test('toJson returns correct map', () {
      const model = UserModel(id: 1, name: 'John', email: 'john@example.com');
      expect(model.toJson(), {'id': 1, 'name': 'John', 'email': 'john@example.com'});
    });

    test('copyWith updates fields', () {
      const model = UserModel(id: 1, name: 'John', email: 'john@example.com');
      final updated = model.copyWith(name: 'Jane');
      expect(updated.name, 'Jane');
      expect(updated.id, 1);
    });
  });
}
