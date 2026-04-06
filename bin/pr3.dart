import 'package:pr3/pr3.dart' as pr3;

void main(List<String> arguments) {
  print(pr3.formatName('Иван', 'Петров'));
  print(pr3.formatName('Иван', 'Петров', 'Сергеевич'));
  print(pr3.calculate(10, 3, '+'));
  print(pr3.calculate(10, 0, '/'));
  pr3.countSigns([1, -2, 0, 5, -1, 0]);
  print(pr3.transformList([1, 2, 3], (x) => x * 2));
  print(pr3.sumDigits(12345));
}
