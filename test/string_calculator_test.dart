import 'package:string_calculator/string_calculator.dart';
import 'package:test/test.dart';

void main() {
  late StringCalculator calculator;

  setUp(() {
    calculator = StringCalculator();
  });

  group('Step 1: Basic functionality', () {
    test('empty string returns 0', () {
      expect(calculator.add(''), 0);
    });

    test('single number returns that number', () {
      expect(calculator.add('1'), 1);
    });

    test('two comma-separated numbers return their sum', () {
      expect(calculator.add('1,5'), 6);
    });
    test('handles zero as input', () {
      expect(calculator.add('0'), 0);
    });
  });

  group('Step 2: Handle any amount of numbers', () {
    test('five numbers return their sum', () {
      expect(calculator.add('1,2,3,4,5'), 15);
    });
    test('ten numbers return their sum', () {
      expect(calculator.add('1,2,3,4,5,6,7,8,9,10'), 55);
    });
  });

  group('Step 3: Handle newlines', () {
    test('newline between numbers works', () {
      expect(calculator.add('1\n2,3'), 6);
    });
    test('mixed commas and newlines work', () {
      expect(calculator.add('1\n2,3\n4,5'), 15);
    });
  });

  group('Step 4: Custom delimiters', () {
    test('semicolon delimiter works', () {
      expect(calculator.add('//;\n1;2'), 3);
    });
    test('pipe delimiter works', () {
      expect(calculator.add('//|\n1|2|3'), 6);
    });

    test('asterisk delimiter works', () {
      expect(calculator.add('//*\n1*2*3*4'), 10);
    });

    test('custom delimiter with multiple numbers', () {
      expect(calculator.add('//;\n1;2;3;4;5'), 15);
    });

    test('custom delimiter with newlines', () {
      expect(calculator.add('//;\n1;2\n3'), 6);
    });
  });

  group('Step 5: Negative numbers', () {
    test('single negative throws exception', () {
      expect(
            () => calculator.add('1,-2,3'),
        throwsA(predicate((e) =>
        e is Exception &&
            e.toString().contains('negative numbers not allowed -2'))),
      );
    });

    test('multiple negatives show all in exception', () {
      expect(
            () => calculator.add('1,-2,-3,4'),
        throwsA(predicate((e) =>
        e is Exception &&
            e.toString().contains('-2') &&
            e.toString().contains('-3'))),
      );
    });

    test('all negative numbers throw exception', () {
      expect(
            () => calculator.add('-1,-2,-3'),
        throwsA(predicate((e) =>
        e is Exception &&
            e.toString().contains('negative numbers not allowed'))),
      );
    });

    test('negative with custom delimiter throws exception', () {
      expect(
            () => calculator.add('//;\n1;-2;3'),
        throwsA(predicate((e) =>
        e is Exception &&
            e.toString().contains('negative numbers not allowed -2'))),
      );
    });

  });

  group('Step 6: Ignore numbers greater than 1000', () {
    test('number equal to 1000 is included', () {
      expect(calculator.add('2,1000'), 1002);
    });

    test('number equal to 1001 is ignored', () {
      expect(calculator.add('2,1001'), 2);
    });

    test('multiple numbers over 1000 are ignored', () {
      expect(calculator.add('1,2,1001,3,1500'), 6);
    });

    test('all numbers over 1000 returns 0', () {
      expect(calculator.add('1001,1500,2000'), 0);
    });

    test('works with custom delimiter', () {
      expect(calculator.add('//;\n1;1001;2'), 3);
    });
  });

  group('Step 7: Multi-character delimiters', () {
    test('three-character delimiter works', () {
      expect(calculator.add('//[***]\n1***2***3'), 6);
    });
    test('multi-character delimiter with more numbers', () {
      expect(calculator.add('//[::]\n1::2::3::4'), 10);
    });

    test('long delimiter works', () {
      expect(calculator.add('//[----]\n1----2----3'), 6);
    });

    test('multi-char delimiter ignores numbers over 1000', () {
      expect(calculator.add('//[***]\n1***1001***2'), 3);
    });

  });

  group('Step 8: Multiple delimiters', () {
    test('two single-character delimiters work', () {
      expect(calculator.add('//[*][%]\n1*2%3'), 6);
    });

    test('multiple multi-character delimiters work', () {
      expect(calculator.add('//[**][%%]\n1**2%%3'), 6);
    });

    test('three delimiters work', () {
      expect(calculator.add('//[*][%][;]\n1*2%3;4'), 10);
    });

    test('mixed length delimiters work', () {
      expect(calculator.add('//[*][:::]\n1*2:::3'), 6);
    });

    test('multiple delimiters with newlines work', () {
      expect(calculator.add('//[*][%]\n1*2%3\n4'), 10);
    });

    test('multiple delimiters ignore numbers over 1000', () {
      expect(calculator.add('//[*][%]\n1*1001%2'), 3);
    });

  });


  group('Edge cases', () {
    test('numbers with spaces are handled', () {
      expect(calculator.add('1, 2, 3'), 6);
    });

    test('multiple zeros return 0', () {
      expect(calculator.add('0,0,0'), 0);
    });

    test('large numbers under 1000 work', () {
      expect(calculator.add('100,200,300,400'), 1000);
    });

    test('single number over 1000 returns 0', () {
      expect(calculator.add('1001'), 0);
    });
  });


}