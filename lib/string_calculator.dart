/// A String Calculator that sums numbers from a string input.
class StringCalculator {
  /// Adds numbers from a string and returns their sum.
    int add(String numbers) {
      // Step 1: Handle empty string
      if (numbers.isEmpty) {
        return 0;
      }

      // Parse the input as a number
      final number = int.parse(numbers);
      return number;
  }
}