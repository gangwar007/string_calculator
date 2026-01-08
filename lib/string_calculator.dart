/// A String Calculator that sums numbers from a string input.
class StringCalculator {
  /// Adds numbers from a string and returns their sum.
    int add(String numbers) {
      // Step 1: Handle empty string
      if (numbers.isEmpty) {
        return 0;
      }

      // Split by comma and sum all numbers
      final parts = numbers.split(',');
      int sum = 0;
      for (final part in parts) {
        sum += int.parse(part);
      }
      return sum;
  }
}