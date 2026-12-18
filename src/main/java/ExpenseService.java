


import com.entity.Expense;
import com.repository.ExpenseRepository;

import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.util.List;

@Service
public class ExpenseService {

    private final ExpenseRepository repository;

    public ExpenseService(ExpenseRepository repository) {
        this.repository = repository;
    }

    public List<Expense> getAllExpenses() {
        return repository.findAll();
    }

    public Expense getExpenseById(Long id) {
        return repository.findById(id)
            .orElseThrow(() -> new IllegalArgumentException("Expense not found"));
    }

    public Expense saveExpense(Expense expense) {

        if (expense.getExpenseTitle() == null ||
            expense.getExpenseTitle().isBlank()) {
            throw new IllegalArgumentException("Expense title is required");
        }

        if (expense.getCategory() == null ||
            expense.getCategory().isBlank()) {
            throw new IllegalArgumentException("Please select an expense category");
        }

        if (expense.getExpenseDate() == null) {
            throw new IllegalArgumentException("Expense date is required");
        }

        if (expense.getAmount() == null ||
            expense.getAmount().compareTo(BigDecimal.ZERO) <= 0) {
            throw new IllegalArgumentException("Amount must be greater than zero");
        }

        if (expense.getPaymentStatus() == null ||
            expense.getPaymentStatus().isBlank()) {
            expense.setPaymentStatus("PAID");
        }

        return repository.save(expense);
    }

    public void deleteExpense(Long id) {
        repository.deleteById(id);
    }

    public List<Expense> searchExpenses(String keyword) {
        return repository
            .findByExpenseTitleContainingIgnoreCaseOrCategoryContainingIgnoreCaseOrVendorNameContainingIgnoreCase(
                keyword, keyword, keyword
            );
    }

    public long getTotalExpenses() {
        return repository.count();
    }

    public long getPaidCount() {
        return repository.findByPaymentStatus("PAID").size();
    }

    public long getPendingCount() {
        return repository.findByPaymentStatus("PENDING").size();
    }

    public BigDecimal getTotalAmount() {
        return getAllExpenses().stream()
            .filter(e -> "PAID".equals(e.getPaymentStatus()))
            .map(Expense::getAmount)
            .reduce(BigDecimal.ZERO, BigDecimal::add);
    }

    public BigDecimal getPendingAmount() {
        return getAllExpenses().stream()
            .filter(e -> "PENDING".equals(e.getPaymentStatus()))
            .map(Expense::getAmount)
            .reduce(BigDecimal.ZERO, BigDecimal::add);
    }
}
