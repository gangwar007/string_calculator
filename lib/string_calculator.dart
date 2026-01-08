/// A String Calculator that sums numbers from a string input.
class StringCalculator {
  /// Adds numbers from a string and returns their sum.
    int add(String numbers) {
      // Step 1: Handle empty string
      if (numbers.isEmpty) {
        return 0;
      }

      // Split by comma, parse numbers, and sum them
      final numberList = numbers
          .split(',')
          .map((s) => int.parse(s))
          .toList();

      return numberList.fold(0, (sum, num) => sum + num);
  }
}