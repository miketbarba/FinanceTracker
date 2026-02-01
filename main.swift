import Foundation

struct Expense {
    var amount: Double
    var category: String
    var date: Date
}

var expenses: [Expense] = []

func addExpense(amount: Double, category: String) {
    let expense = Expense(amount: amount, category: category, date: Date())
    expenses.append(expense)
    print("Added \(category) expense: $\(amount)")
}

func totalByCategory() {
    var totals: [String: Double] = [:]
    for expense in expenses {
        totals[expense.category, default: 0] += expense.amount
    }
    print("Totals by category:")
    for (category, total) in totals {
        print("\(category): $\(total)")
    }
}

// Test the app logic
addExpense(amount: 20.5, category: "Food")
addExpense(amount: 35.0, category: "Transport")
addExpense(amount: 10.0, category: "Food")

totalByCategory()
