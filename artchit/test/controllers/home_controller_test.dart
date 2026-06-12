import 'package:flutter_test/flutter_test.dart';
import 'package:artchit/controllers/home_controller.dart';

void main() {
  group('HomeController', () {
    late HomeController controller;

    setUp(() {
      controller = HomeController();
    });

    tearDown(() => controller.dispose());

    test('initial state is not loading', () {
      expect(controller.isLoading, false);
      expect(controller.error, null);
      expect(controller.users, isEmpty);
    });
  });
}
