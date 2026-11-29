// BeXpert Week One Project: My Daily Expense Tracker
// A console-based Dart program that tracks a student's weekly expenses.

void main() {
  // 1. Variables and Null Safety
  const String studentName = 'Abel';
  const double initialBudget = 1000;

  // Each expense is a Map. The 'note' value is optional, so it can be null.
  final List<Map<String, Object?>> expenses = [
    {'category': 'Food', 'amount': 120.0, 'note': 'Lunch at the cafeteria'},
    {'category': 'Transport', 'amount': 50.0, 'note': 'Minibus to campus'},
    {'category': 'Coffee', 'amount': 80.0, 'note': null},
    {'category': 'Mobile Data', 'amount': 100.0, 'note': 'Weekly data package'},
    {
      'category': 'Entertainment',
      'amount': 150.0,
      'note': 'Movie with friends',
    },
    {'category': 'Food', 'amount': 90.0, 'note': null},
    {'category': 'Transport', 'amount': 40.0, 'note': 'Ride home'},
  ];

  // 5. Set: stores only unique categories.
  final Set<String> categories = getUniqueCategories(expenses);

  printReport(studentName, initialBudget, expenses, categories);
}

// ---------------------------------------------------------------------------
// Calculation functions
// ---------------------------------------------------------------------------

double getAmount(Map<String, Object?> expense) {
  return expense['amount'] as double;
}

// Uses a loop and addition to calculate total expenses.
double calculateTotal(List<Map<String, Object?>> expenses) {
  double total = 0;
  for (final expense in expenses) {
    total += getAmount(expense);
  }
  return total;
}

// Uses subtraction to calculate the remaining budget.
double calculateRemaining(double budget, double totalSpent) {
  return budget - totalSpent;
}

// Uses division to calculate the average expense.
double calculateAverage(double total, int count) {
  if (count == 0) {
    return 0; // avoid dividing by zero
  }
  return total / count;
}

// Returns null when the list is empty (null safety).
Map<String, Object?>? findMostExpensive(List<Map<String, Object?>> expenses) {
  Map<String, Object?>? highest;
  for (final expense in expenses) {
    if (highest == null || getAmount(expense) > getAmount(highest)) {
      highest = expense;
    }
  }
  return highest;
}

// Extra challenge: cheapest expense.
Map<String, Object?>? findCheapest(List<Map<String, Object?>> expenses) {
  Map<String, Object?>? lowest;
  for (final expense in expenses) {
    if (lowest == null || getAmount(expense) < getAmount(lowest)) {
      lowest = expense;
    }
  }
  return lowest;
}

// Extra challenge: count expenses above a limit.
int countAbove(List<Map<String, Object?>> expenses, double limit) {
  int count = 0;
  for (final expense in expenses) {
    if (getAmount(expense) > limit) {
      count++;
    }
  }
  return count;
}

// Extra challenge: unique categories using a Set.
Set<String> getUniqueCategories(List<Map<String, Object?>> expenses) {
  final Set<String> categories = {};
  for (final expense in expenses) {
    categories.add(expense['category'] as String);
  }
  return categories;
}

// 3. Conditions: decide the budget status.
String getBudgetStatus(double remaining) {
  if (remaining > 0) {
    return 'Within Budget';
  } else if (remaining == 0) {
    return 'Budget Fully Used';
  } else {
    return 'Over Budget';
  }
}

// ---------------------------------------------------------------------------
// Formatting helpers
// ---------------------------------------------------------------------------

// Formats a number like 1000 -> "1,000" (and 12.5 -> "12.50").
String formatMoney(double value) {
  final bool isNegative = value < 0;
  final double absolute = value.abs();
  final String fixed = absolute == absolute.truncateToDouble()
      ? absolute.toStringAsFixed(0)
      : absolute.toStringAsFixed(2);

  final List<String> parts = fixed.split('.');
  final String digits = parts[0];
  final StringBuffer buffer = StringBuffer();

  for (int i = 0; i < digits.length; i++) {
    buffer.write(digits[i]);
    final int digitsLeft = digits.length - i - 1;
    if (digitsLeft > 0 && digitsLeft % 3 == 0) {
      buffer.write(',');
    }
  }

  String result = buffer.toString();
  if (parts.length > 1) {
    result += '.${parts[1]}';
  }
  return isNegative ? '-$result' : result;
}

String formatLine(String label, double amount) {
  return '${label.padRight(20)}${formatMoney(amount).padLeft(10)} ETB';
}

// ---------------------------------------------------------------------------
// Report
// ---------------------------------------------------------------------------

void printReport(
  String studentName,
  double budget,
  List<Map<String, Object?>> expenses,
  Set<String> categories,
) {
  const String doubleLine = '====================================';
  const String singleLine = '------------------------------------';

  final double total = calculateTotal(expenses);
  final double remaining = calculateRemaining(budget, total);
  final double average = calculateAverage(total, expenses.length);
  final Map<String, Object?>? mostExpensive = findMostExpensive(expenses);
  final Map<String, Object?>? cheapest = findCheapest(expenses);
  final int above100 = countAbove(expenses, 100);

  print('BeXpert Week One Project: My Daily Expense Tracker');
  print('');
  print(doubleLine);
  print('        DAILY EXPENSE TRACKER');
  print(doubleLine);
  print('');
  print('Student: $studentName');
  print('Initial Budget: ${formatMoney(budget)} ETB');
  print('');
  print('MY EXPENSES');
  print(singleLine);

  // Loop through every expense record and display it.
  for (final expense in expenses) {
    final String category = expense['category'] as String;
    final double amount = getAmount(expense);
    final String? note = expense['note'] as String?;

    print(formatLine(category, amount));
    // Null safety: only show the note when one exists.
    if (note != null) {
      print('   Note: $note');
    }
  }

  print(singleLine);
  print(formatLine('Total Expenses:', total));
  print(formatLine('Remaining Budget:', remaining));
  print(formatLine('Average Expense:', average));
  print('');

  print('Most Expensive:');
  if (mostExpensive != null) {
    print(
      '${mostExpensive['category']} - '
      '${formatMoney(getAmount(mostExpensive))} ETB',
    );
  } else {
    print('No expenses recorded.');
  }
  print('');

  print('Cheapest:');
  if (cheapest != null) {
    print(
      '${cheapest['category']} - '
      '${formatMoney(getAmount(cheapest))} ETB',
    );
  } else {
    print('No expenses recorded.');
  }
  print('');

  print('Expenses above 100 ETB: $above100');
  print('Unique Categories: ${categories.join(', ')}');
  print('');

  print('Budget Status: ${getBudgetStatus(remaining)}');
  if (remaining < 0) {
    print('Additional money needed: ${formatMoney(remaining.abs())} ETB');
  }

  print('');
  print(doubleLine);
  print('           END OF REPORT');
  print(doubleLine);
}
