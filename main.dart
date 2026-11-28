// 
double calculateTotal(List<Map<String, dynamic>> expenses) {
  double total = 0;
  for (var item in expenses) {
    total += item['amount'];
  }
  return total;
}


double calculateAverage(double total, int count) {
  if (count == 0) return 0;
  return total / count;
}


Map<String, dynamic> findMostExpensive(List<Map<String, dynamic>> expenses) {
  Map<String, dynamic> highest = expenses[0];
  for (var item in expenses) {
    if (item['amount'] > highest['amount']) {
      highest = item;
    }
  }
  return highest;
}


Map<String, dynamic> findCheapest(List<Map<String, dynamic>> expenses) {
  Map<String, dynamic> lowest = expenses[0];
  for (var item in expenses) {
    if (item['amount'] < lowest['amount']) {
      lowest = item;
    }
  }
  return lowest;
}


void printReport({
  required String studentName,
  required double initialBudget,
  required List<Map<String, dynamic>> expenses,
  required Set<String> categories,
  required double totalSpent,
  required double remainingBudget,
  required double averageExpense,
  required Map<String, dynamic> mostExpensive,
  required Map<String, dynamic> cheapest,
  required int countAbove100,
}) {
  print('BeXpert Week One Project: My Daily Expense Tracker\n');
  print('====================================');
  print('        DAILY EXPENSE TRACKER');
  print('====================================\n');
  print('Student: $studentName');
  print('Initial Budget: ${initialBudget.toStringAsFixed(0)} ETB\n');

  print('MY EXPENSES');
  print('------------------------------------');
  for (var item in expenses) {
   
    String noteText = item['note'] != null ? ' (${item['note']})' : '';
    String name = '${item['name']}$noteText';
    String amount = '${item['amount'].toStringAsFixed(0)} ETB';
    print('${name.padRight(24)} $amount');
  }
  print('------------------------------------');
  print('Total Expenses:          ${totalSpent.toStringAsFixed(0)} ETB');
  print('Remaining Budget:        ${remainingBudget.toStringAsFixed(0)} ETB');
  print('Average Expense:         ${averageExpense.toStringAsFixed(0)} ETB\n');

  print('Most Expensive:');
  print('${mostExpensive['name']} - ${mostExpensive['amount'].toStringAsFixed(0)} ETB\n');

  print('Cheapest Expense:');
  print('${cheapest['name']} - ${cheapest['amount'].toStringAsFixed(0)} ETB\n');

  print('Expenses Above 100 ETB:  $countAbove100');
  print('Unique Categories:       ${categories.join(', ')}\n');

  
  if (remainingBudget >= 0) {
    print('Budget Status: Within Budget');
  } else {
    double extraNeeded = remainingBudget.abs();
    print('Budget Status: Over Budget (Need ${extraNeeded.toStringAsFixed(0)} ETB more)');
  }

  print('\n====================================');
  print('           END OF REPORT');
  print('====================================');
}

void main() {
  // Variables & Data Types
  String studentName = 'Haniya Gebeyehu';
  double initialBudget = 1000.0;

  
  List<Map<String, dynamic>> expenses = [
    {'name': 'Food', 'category': 'Food & Drink', 'amount': 120.0, 'note': 'Lunch'},
    {'name': 'Transport', 'category': 'Transport', 'amount': 50.0, 'note': null},
    {'name': 'Coffee', 'category': 'Food & Drink', 'amount': 80.0, 'note': 'With friends'},
    {'name': 'Mobile Data', 'category': 'Utilities', 'amount': 100.0, 'note': null},
    {'name': 'Entertainment', 'category': 'Leisure', 'amount': 150.0, 'note': 'Cinema'},
    {'name': 'Stationery', 'category': 'Education', 'amount': 65.0, 'note': 'Notebooks'},
    {'name': 'Snacks', 'category': 'Food & Drink', 'amount': 45.0, 'note': null},
  ];

  
  Set<String> uniqueCategories = {};
  int expensesAbove100 = 0;

  for (var item in expenses) {
    uniqueCategories.add(item['category']);
    if (item['amount'] > 100) {
      expensesAbove100++;
    }
  }

  
  double totalSpent = calculateTotal(expenses);
  double remainingBudget = initialBudget - totalSpent;
  double averageExpense = calculateAverage(totalSpent, expenses.length);
  Map<String, dynamic> mostExpensive = findMostExpensive(expenses);
  Map<String, dynamic> cheapest = findCheapest(expenses);

 
  printReport(
    studentName: studentName,
    initialBudget: initialBudget,
    expenses: expenses,
    categories: uniqueCategories,
    totalSpent: totalSpent,
    remainingBudget: remainingBudget,
    averageExpense: averageExpense,
    mostExpensive: mostExpensive,
    cheapest: cheapest,
    countAbove100: expensesAbove100,
  );
}
