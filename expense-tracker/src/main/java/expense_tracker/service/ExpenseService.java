package expense_tracker.service;

import expense_tracker.model.Expense;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;

@Service
public class ExpenseService {

    private final List<Expense> expenses = new ArrayList<>();

    public List<Expense> getAllExpenses() {
        return expenses;
    }

    public Expense addExpense(Expense expense) {
        expense.setId((long) (expenses.size() + 1));
        expenses.add(expense);
        return expense;
    }
}