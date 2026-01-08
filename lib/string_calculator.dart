/// A String Calculator that sums numbers from a string input.
class StringCalculator {
  /// Adds numbers from a string and returns their sum.
    int add(String numbers) {
      // Step 1: Handle empty string
      if (numbers.isEmpty) {
        return 0;
      }

      final delimiter = _extractDelimiter(numbers);
      final numbersToProcess = _extractNumbers(numbers);
      final normalized = numbersToProcess.replaceAll('\n', delimiter);
      final numberList = normalized.split(delimiter).map((s) => int.parse(s)).toList();

      _validateNoNegatives(numberList);

      return numberList.fold(0, (sum, num) => sum + num);
    }

    String _extractDelimiter(String numbers) {
      if (!numbers.startsWith('//')) {
        return ',';
      }
      final delimiterEndIndex = numbers.indexOf('\n');
      return numbers.substring(2, delimiterEndIndex);
    }

    String _extractNumbers(String numbers) {
      if (!numbers.startsWith('//')) {
        return numbers;
      }
      final delimiterEndIndex = numbers.indexOf('\n');
      return numbers.substring(delimiterEndIndex + 1);
    }

    void _validateNoNegatives(List<int> numbers) {
      final negatives = numbers.where((n) => n < 0).toList();
      if (negatives.isNotEmpty) {
        throw Exception('negative numbers not allowed ${negatives.join(', ')}');
      }
  }
}