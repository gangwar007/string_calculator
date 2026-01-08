import 'package:string_calculator/string_calculator.dart';
import 'package:test/test.dart';

void main() {
  late StringCalculator calculator;

  setUp(() {
    calculator = StringCalculator();
  });

  test('empty string returns 0', () {
    expect(calculator.add(''), 0);
  });

  test('single number returns that number', () {
    expect(calculator.add('1'), 1);
  });

  test('two comma-separated numbers return their sum', () {
    expect(calculator.add('1,5'), 6);
  });
}