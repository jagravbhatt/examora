
package com.service;

import com.entity.Expense;
import com.repository.ExpenseRepository;

import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.time.YearMonth;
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

    public Expense getById(Long id) {
        return repository.findById(id)
            .orElseThrow(() -> new IllegalArgumentException("Expense not found"));
    }

    public Expense save(Expense expense) {

        if (expense.getExpenseTitle() == null ||
            expense.getExpenseTitle().isBlank()) {
            throw new IllegalArgumentException("Expense title is required");
        }

        if (expense.getCategory() == null ||
            expense.getCategory().isBlank()) {
            throw new IllegalArgumentException("Category is required");
        }

        if (expense.getExpenseDate() == null) {
            throw new IllegalArgumentException("Expense date is required");
        }

        if (expense.getAmount() == null ||
            expense.getAmount().compareTo(BigDecimal.ZERO) <= 0) {
            throw new IllegalArgumentException("Amount must be greater than zero");
        }

        if (expense.getPaymentStatus() == null ||
            !List.of("PAID", "PENDING", "CANCELLED")
                .contains(expense.getPaymentStatus())) {
            throw new IllegalArgumentException("Invalid payment status");
        }

        if (expense.getApprovalStatus() == null ||
            !List.of("PENDING", "APPROVED", "REJECTED")
                .contains(expense.getApprovalStatus())) {
            throw new IllegalArgumentException("Invalid approval status");
        }

        if (!expense.isRecurring()) {
            expense.setRecurringFrequency(null);
        } else if (expense.getRecurringFrequency() == null ||
                   !List.of("WEEKLY", "MONTHLY", "QUARTERLY", "YEARLY")
                       .contains(expense.getRecurringFrequency())) {
            throw new IllegalArgumentException("Select recurring frequency");
        }

        return repository.save(expense);
    }

    public void delete(Long id) {
        repository.deleteById(id);
    }

    public List<Expense> search(String keyword) {
        return repository
            .findByExpenseTitleContainingIgnoreCaseOrCategoryContainingIgnoreCaseOrVendorNameContainingIgnoreCaseOrInvoiceNumberContainingIgnoreCase(
                keyword, keyword, keyword, keyword
            );
    }

    public List<Expense> getPendingApprovals() {
        return repository.findByApprovalStatus("PENDING");
    }

    public List<Expense> getRecurringExpenses() {
        return repository.findByRecurringTrue();
    }

    public long getTotalRecords() {
        return repository.count();
    }

    public long getPaidCount() {
        return repository.findByPaymentStatus("PAID").size();
    }

    public long getPendingCount() {
        return repository.findByPaymentStatus("PENDING").size();
    }

    public long getApprovalCount() {
        return repository.findByApprovalStatus("PENDING").size();
    }

    public BigDecimal getPaidAmount(List<Expense> list) {
        return list.stream()
            .filter(e -> "PAID".equals(e.getPaymentStatus()))
            .map(Expense::getAmount)
            .reduce(BigDecimal.ZERO, BigDecimal::add);
    }

    public BigDecimal getPendingAmount(List<Expense> list) {
        return list.stream()
            .filter(e -> "PENDING".equals(e.getPaymentStatus()))
            .map(Expense::getAmount)
            .reduce(BigDecimal.ZERO, BigDecimal::add);
    }

    public List<Expense> getMonthlyExpenses(String month) {
        YearMonth selected = YearMonth.parse(month);

        return getAllExpenses().stream()
            .filter(e -> e.getExpenseDate() != null)
            .filter(e -> YearMonth.from(e.getExpenseDate()).equals(selected))
            .toList();
    }

    public List<Expense> getCategoryExpenses(String category) {
        return getAllExpenses().stream()
            .filter(e -> category == null || category.isBlank()
                || category.equals(e.getCategory()))
            .toList();
    }
}
