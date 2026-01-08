/// A String Calculator that sums numbers from a string input.
class StringCalculator {
  /// Adds numbers from a string and returns their sum.
  int add(String numbers) {
    // Step 1: Handle empty string
    if (numbers.isEmpty) {
      return 0;
    }

    final delimiters = _extractDelimiters(numbers);
    final numbersToProcess = _extractNumbers(numbers);
    final numberList = _parseNumbers(numbersToProcess, delimiters);

    _validateNoNegatives(numberList);

    return _sumNumbers(numberList);
  }

  /// Extracts custom delimiters from the input string.
  List<String> _extractDelimiters(String numbers) {
    if (!numbers.startsWith('//')) {
      return [',', '\n'];
    }

    final delimiterEndIndex = numbers.indexOf('\n');
    final delimiterSection = numbers.substring(2, delimiterEndIndex);

    // Check for multiple delimiters: //[delim1][delim2]...
    if (delimiterSection.startsWith('[')) {
      return _extractMultipleDelimiters(delimiterSection);
    }

    // Single character delimiter: //;\n
    return [delimiterSection, '\n'];
  }

  /// Extracts multiple delimiters from format: [delim1][delim2]...
  List<String> _extractMultipleDelimiters(String delimiterSection) {
    final delimiters = <String>[];
    final regex = RegExp(r'\[([^\]]+)\]');
    final matches = regex.allMatches(delimiterSection);

    for (final match in matches) {
      delimiters.add(match.group(1)!);
    }

    delimiters.add('\n');
    return delimiters;
  }

  /// Extracts the numbers portion from the input string.
  String _extractNumbers(String numbers) {
    if (!numbers.startsWith('//')) {
      return numbers;
    }

    final delimiterEndIndex = numbers.indexOf('\n');
    return numbers.substring(delimiterEndIndex + 1);
  }

  /// Parses numbers from the string using the provided delimiters.
  List<int> _parseNumbers(String numbersStr, List<String> delimiters) {
    String processedStr = numbersStr;

    // Replace all delimiters with a common separator
    for (final delimiter in delimiters) {
      processedStr = processedStr.replaceAll(delimiter, '|');
    }

    return processedStr
        .split('|')
        .where((s) =>
    s
        .trim()
        .isNotEmpty)
        .map((s) => int.parse(s.trim()))
        .toList();
  }

  /// Validates that no negative numbers are present.
  /// Throws an exception if any negative numbers are found.
  void _validateNoNegatives(List<int> numbers) {
    final negatives = numbers.where((n) => n < 0).toList();

    if (negatives.isNotEmpty) {
      throw Exception(
          'negative numbers not allowed ${negatives.join(', ')}');
    }
  }

  /// Sums the numbers, ignoring any numbers greater than 1000.
  int _sumNumbers(List<int> numbers) {
    return numbers
        .where((n) => n <= 1000)
        .fold(0, (sum, num) => sum + num);
  }
}