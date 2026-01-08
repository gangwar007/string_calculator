/// A String Calculator that sums numbers from a string input.
class StringCalculator {
  /// Adds numbers from a string and returns their sum.
    int add(String numbers) {
      // Step 1: Handle empty string
      if (numbers.isEmpty) {
        return 0;
      }

      String delimiter = ',';
      String numbersToProcess = numbers;

      if (numbers.startsWith('//')) {
        final delimiterEndIndex = numbers.indexOf('\n');
        delimiter = numbers.substring(2, delimiterEndIndex);
        numbersToProcess = numbers.substring(delimiterEndIndex + 1);
      }

      numbersToProcess = numbersToProcess.replaceAll('\n', delimiter);
      final numberList = numbersToProcess
          .split(delimiter)
          .map((s) => int.parse(s))
          .toList();

      return numberList.fold(0, (sum, num) => sum + num);
  }
}