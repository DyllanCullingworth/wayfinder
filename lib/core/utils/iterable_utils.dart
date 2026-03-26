import 'dart:math';

extension SafeRandomPick<T> on List<T> {
  T? randomOrNull({Random? random}) {
    if (isEmpty) {
      return null;
    }
    final source = random ?? Random();
    return this[source.nextInt(length)];
  }
}
