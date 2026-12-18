
package com.repository;

import com.entity.Expense;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface ExpenseRepository extends JpaRepository<Expense, Long> {

    List<Expense>
    findByExpenseTitleContainingIgnoreCaseOrCategoryContainingIgnoreCaseOrVendorNameContainingIgnoreCaseOrInvoiceNumberContainingIgnoreCase(
        String title,
        String category,
        String vendor,
        String invoice
    );

    List<Expense> findByPaymentStatus(String status);

    List<Expense> findByApprovalStatus(String status);

    List<Expense> findByRecurringTrue();

	List<Expense> findByExpenseTitleContainingIgnoreCaseOrCategoryContainingIgnoreCaseOrVendorNameContainingIgnoreCase(
			String keyword, String keyword2, String keyword3);
}
