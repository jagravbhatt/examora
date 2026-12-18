
package com.repository;

import com.entity.Payroll;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface PayrollRepository extends JpaRepository<Payroll, Long> {

    List<Payroll> findByEmployeeNameContainingIgnoreCaseOrEmployeeCodeContainingIgnoreCaseOrPayrollMonthContainingIgnoreCase(
        String employeeName,
        String employeeCode,
        String payrollMonth
    );

    List<Payroll> findByStatus(String status);
}
