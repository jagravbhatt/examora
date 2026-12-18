
package com.service;

import com.entity.Payroll;
import com.repository.PayrollRepository;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.util.List;

@Service
public class PayrollService {

    private final PayrollRepository repository;

    public PayrollService(PayrollRepository repository) {
        this.repository = repository;
    }

    public List<Payroll> getAllPayroll() {
        return repository.findAll();
    }

    public Payroll getPayrollById(Long id) {
        return repository.findById(id)
            .orElseThrow(() -> new IllegalArgumentException("Payroll record not found"));
    }

    public Payroll savePayroll(Payroll payroll) {

        if (payroll.getEmployeeName() == null ||
            payroll.getEmployeeName().isBlank()) {
            throw new IllegalArgumentException("Employee name is required");
        }

        if (payroll.getEmployeeCode() == null ||
            payroll.getEmployeeCode().isBlank()) {
            throw new IllegalArgumentException("Employee code is required");
        }

        if (payroll.getPayrollMonth() == null ||
            payroll.getPayrollMonth().isBlank()) {
            throw new IllegalArgumentException("Payroll month is required");
        }

        if (payroll.getPayrollYear() == null ||
            payroll.getPayrollYear() < 2000) {
            throw new IllegalArgumentException("Enter a valid payroll year");
        }

        payroll.setBasicSalary(value(payroll.getBasicSalary()));
        payroll.setHra(value(payroll.getHra()));
        payroll.setDa(value(payroll.getDa()));
        payroll.setBonus(value(payroll.getBonus()));
        payroll.setOtherAllowance(value(payroll.getOtherAllowance()));
        payroll.setPf(value(payroll.getPf()));
        payroll.setTax(value(payroll.getTax()));
        payroll.setOtherDeduction(value(payroll.getOtherDeduction()));

        BigDecimal gross = payroll.getGrossSalary();
        BigDecimal deductions = payroll.getTotalDeduction();

        if (gross.compareTo(BigDecimal.ZERO) <= 0) {
            throw new IllegalArgumentException("Gross salary must be greater than zero");
        }

        if (deductions.compareTo(gross) > 0) {
            throw new IllegalArgumentException("Deductions cannot exceed gross salary");
        }

        if (payroll.getStatus() == null || payroll.getStatus().isBlank()) {
            payroll.setStatus("PENDING");
        }

        return repository.save(payroll);
    }

    private BigDecimal value(BigDecimal amount) {
        if (amount == null) return BigDecimal.ZERO;

        if (amount.compareTo(BigDecimal.ZERO) < 0) {
            throw new IllegalArgumentException("Salary amounts cannot be negative");
        }

        return amount;
    }

    public void deletePayroll(Long id) {
        repository.deleteById(id);
    }

    public List<Payroll> searchPayroll(String keyword) {
        return repository
            .findByEmployeeNameContainingIgnoreCaseOrEmployeeCodeContainingIgnoreCaseOrPayrollMonthContainingIgnoreCase(
                keyword, keyword, keyword
            );
    }

    public long getTotalPayroll() {
        return repository.count();
    }

    public long getPaidCount() {
        return repository.findByStatus("PAID").size();
    }

    public long getPendingCount() {
        return repository.findByStatus("PENDING").size();
    }
}
