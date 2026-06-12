extension StringExtensions on String {
  bool get isEmail => RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(this);
  bool get isPhone => RegExp(r'^\+?[0-9]{10,15}$').hasMatch(this);
  String get capitalize => isEmpty ? this : '${this[0].toUpperCase()}${substring(1)}';
}

extension ContextExtensions on Object? {
  bool get isNull => this == null;
  bool get isNotNull => this != null;
}
