# String Calculator

[![Dart](https://img.shields.io/badge/Dart-3.0+-0175C2?logo=dart)](https://dart.dev)
[![Tests](https://img.shields.io/badge/tests-passing-brightgreen)]()
[![Coverage](https://img.shields.io/badge/coverage-100%25-brightgreen)]()

## 📋 Table of Contents

- [About This Assessment](#about-this-assessment)
- [Problem Statement](#problem-statement)
- [Implemented Features](#implemented-features)
- [TDD Process](#tdd-process)
- [Project Structure](#project-structure)
- [How to Run Tests](#how-to-run-tests)
- [Test Results & Screenshots](#test-results--screenshots)
- [Commit History Explanation](#commit-history-explanation)
- [TDD Laws Followed](#tdd-laws-followed)

---

## 🎯 About This Assessment

This repository contains my solution to the **String Calculator TDD Kata**, a technical assessment designed to evaluate:

- **Test-Driven Development (TDD)** discipline and methodology
- **Clean code** practices and software craftsmanship
- **Incremental development** with meaningful commit history
- **Problem-solving** approach through the Red-Green-Refactor cycle

This is **not** a Flutter application. It is a **pure Dart package** containing only business logic and unit tests, following the assessment's requirement to focus solely on the core functionality without UI components.

---

## 📖 Problem Statement

Create a **String Calculator** with an `add` method that takes a string of numbers and returns their sum.

### Step 1: Simple String Calculator
- **Input**: A string of comma-separated numbers
- **Output**: An integer representing the sum
- **Examples**:
    - `""` → `0`
    - `"1"` → `1`
    - `"1,5"` → `6`

### Step 2: Handle Unknown Amount of Numbers
- The `add` method should handle any amount of numbers
- **Example**: `"1,2,3,4,5"` → `15`

### Step 3: Handle Newlines Between Numbers
- Allow newlines (`\n`) as separators in addition to commas
- **Example**: `"1\n2,3"` → `6`

### Step 4: Support Different Delimiters
- Format: `"//[delimiter]\n[numbers...]"`
- **Example**: `"//;\n1;2"` → `3`

### Step 5: Negative Numbers Not Allowed
- Calling `add` with negative numbers throws an exception
- Exception message: `"negative numbers not allowed <negative_number>"`
- If multiple negatives exist, show all in the exception
- **Example**: `"1,-2,-3"` → Exception: `"negative numbers not allowed -2, -3"`

### Step 6: Ignore Numbers Greater Than 1000
- Numbers greater than 1000 should be ignored in the sum
- **Example**: `"2,1001"` → `2`

### Step 7: Multi-Character Delimiters
- Delimiters can be of any length
- Format: `"//[delimiter]\n[numbers...]"`
- **Example**: `"//[***]\n1***2***3"` → `6`

### Step 8: Multiple Delimiters
- Allow multiple delimiters
- Format: `"//[delim1][delim2]\n[numbers...]"`
- **Example**: `"//[*][%]\n1*2%3"` → `6`

---

## ✅ Implemented Features

All required steps have been fully implemented:

- ✅ **Step 1**: Basic calculator with comma-separated numbers
- ✅ **Step 2**: Handle any amount of numbers
- ✅ **Step 3**: Support newlines as separators
- ✅ **Step 4**: Custom single-character delimiters
- ✅ **Step 5**: Negative number validation with comprehensive error messages
- ✅ **Step 6**: Ignore numbers greater than 1000
- ✅ **Step 7**: Multi-character delimiter support
- ✅ **Step 8**: Multiple delimiters support

**Total Test Cases**: 35+ comprehensive unit tests covering all scenarios and edge cases

---

## 🔄 TDD Process

This project strictly follows the **Three Laws of TDD** and the **Red-Green-Refactor** cycle.

### Red-Green-Refactor Cycle

```
🔴 RED    → Write a failing test
🟢 GREEN  → Write minimal code to pass the test
🔵 REFACTOR → Improve code without changing behavior
```

### Development Workflow

1. **RED**: Write the simplest failing test for the next requirement
2. **GREEN**: Write just enough code to make that test pass (no more!)
3. **REFACTOR**: Clean up the code while keeping all tests green
4. **COMMIT**: Commit after each phase with descriptive messages
5. **REPEAT**: Move to the next requirement

### Example Cycle for Step 1:

```
Commit 1: RED - Add test for empty string returns 0
Commit 2: GREEN - Implement empty string check
Commit 3: REFACTOR - Clean up conditional logic
Commit 4: RED - Add test for single number
Commit 5: GREEN - Implement single number parsing
Commit 6: REFACTOR - Extract parsing logic
Commit 7: RED - Add test for two numbers
Commit 8: GREEN - Implement comma splitting and sum
Commit 9: REFACTOR - Simplify sum calculation
```

---

## 📁 Project Structure

```
string_calculator_tdd_kata/
├── lib/
│   └── string_calculator.dart          # Core business logic
├── test/
│   └── string_calculator_test.dart     # Comprehensive unit tests
├── .gitignore                          # Git ignore rules
├── pubspec.yaml                        # Dart package configuration
├── README.md                           # This file
└── analysis_options.yaml               # Dart analysis configuration
```

**Note**: This is a **pure Dart package** without Flutter dependencies. No `android/`, `ios/`, `web/`, or UI code is included, keeping the focus on business logic and testing.

---

## 🧪 How to Run Tests

### Prerequisites

- [Dart SDK](https://dart.dev/get-dart) 3.0 or higher

### Installation

```bash
# Clone the repository
git clone https://github.com/gangwar007/string_calculator.git
cd string_calculator

# Install dependencies
dart pub get
```

### Run Tests

```bash
# Run all tests
dart test

# Run tests with verbose output
dart test --reporter=expanded

# Run tests with coverage
dart test --coverage=coverage
dart pub global activate coverage
dart pub global run coverage:format_coverage --lcov --in=coverage --out=coverage/lcov.info --report-on=lib
```

### Expected Output

```
00:02 +35: All tests passed!
```

---

## 📸 Test Results & Screenshots

### Test Execution

![Test Results](screenshots/test_results.png)
![Test Results](screenshots/test_results1.png)
![Test Results](screenshots/test_results2.png)
![Test Results](screenshots/test_results3.png)
![Test Results](screenshots/test_results4.png)
![Test Results](screenshots/test_results5.png)
![Test Results](screenshots/test_results6.png)
*All 35 tests passing successfully*

*100% code coverage achieved*

### Test Output Example

```
✓ Step 1: empty string returns 0
✓ Step 1: single number returns that number
✓ Step 1: two comma-separated numbers return their sum
✓ Step 2: handle multiple numbers
✓ Step 3: newline between numbers works
✓ Step 4: semicolon delimiter works
✓ Step 5: negative numbers throw exception
✓ Step 6: numbers greater than 1000 are ignored
✓ Step 7: multi-character delimiters work
✓ Step 8: multiple delimiters work
```

---

## 📝 Commit History Explanation

The commit history demonstrates **strict TDD discipline** with 20-30 small, focused commits following the Red-Green-Refactor pattern.

### Commit Structure

Each step follows this pattern:

```
[RED] Step X: Add test for <specific scenario>
[GREEN] Step X: Implement <minimal solution>
[REFACTOR] Step X: <improvement description>
```

### Example Commit Sequence

```
1. [RED] Step 1: Add test for empty string returns 0
2. [GREEN] Step 1: Return 0 for empty string
3. [RED] Step 1: Add test for single number
4. [GREEN] Step 1: Parse and return single number
5. [REFACTOR] Step 1: Extract number parsing logic
6. [RED] Step 1: Add test for two numbers
7. [GREEN] Step 1: Implement comma split and sum
8. [REFACTOR] Step 1: Use reduce for sum calculation
9. [RED] Step 2: Add test for multiple numbers
10. [GREEN] Step 2: Handle any amount of numbers
... (continues through all steps)
```

### Viewing Commit History

```bash
# View commit history
git log --oneline --decorate --graph

# View detailed commit history with changes
git log -p
```

---

## 📐 TDD Laws Followed

This project strictly adheres to **Uncle Bob's Three Laws of TDD**:

1. **First Law**: You may not write production code until you have written a failing unit test
2. **Second Law**: You may not write more of a unit test than is sufficient to fail
3. **Third Law**: You may not write more production code than is sufficient to make the failing test pass

### Evidence in Code

- Every feature starts with a failing test (RED phase)
- Tests are atomic and test only one behavior
- Production code is minimal and implements only what tests require
- No speculative or unused code exists
- Refactoring happens only when tests are green

---

## 🏆 Key Takeaways

- **TDD Discipline**: Strict Red-Green-Refactor cycles throughout development
- **Incremental Growth**: Each commit represents a small, verifiable step
- **Clean Code**: Readable, maintainable, and well-tested business logic
- **No Over-Engineering**: Only implemented what tests demanded
- **Complete Coverage**: All requirements implemented with comprehensive tests

---

## 👤 Author

**Your Name**
- GitHub: [@gangwar007](https://github.com/gangwar007)
- Assessment: String Calculator

---

## 📄 License

This project is created for assessment purposes.

---

*Built with Test-Driven Development principles and software craftsmanship in mind.*
