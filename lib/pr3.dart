String formatName(String firstName, String lastName, [String? patronymic]) {
  if (patronymic != null && patronymic.isNotEmpty) {
    return '$lastName $firstName $patronymic';
  }
  return '$lastName $firstName';
}

num? calculate(num a, num b, String op) {
  switch (op) {
    case '+':
      return a + b;
    case '-':
      return a - b;
    case '*':
      return a * b;
    case '/':
      if (b == 0) return null;
      return a / b;
    default:
      return null;
  }
}

void countSigns(List<int> numbers) {
  var positive = 0;
  var negative = 0;
  var zero = 0;
  for (final n in numbers) {
    if (n > 0) {
      positive++;
    } else if (n < 0) {
      negative++;
    } else {
      zero++;
    }
  }
  print('Положительных: $positive, отрицательных: $negative, нулей: $zero');
}

List<int> transformList(List<int> numbers, int Function(int) transform) {
  return [for (final n in numbers) transform(n)];
}

int? sumDigits(int n) {
  if (n < 0) {
    return null;
  }
  if (n < 10) return n;
  return n % 10 + (sumDigits(n ~/ 10) ?? 0);
}
