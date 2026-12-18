
package com.service;

import java.math.BigDecimal;
import java.util.List;

import org.springframework.stereotype.Service;

import com.entity.Fee;
import com.repository.FeeRepository;

@Service
public class FeeService {

    private final FeeRepository feeRepository;

    public FeeService(FeeRepository feeRepository) {
        this.feeRepository = feeRepository;
    }

    public List<Fee> getAllFees() {
        return feeRepository.findAll();
    }

    public Fee getFeeById(Long id) {
        return feeRepository.findById(id)
                .orElseThrow(() ->
                    new RuntimeException("Fee record not found"));
    }

    public Fee saveFee(Fee fee) {

        if (fee.getTotalFees() == null ||
                fee.getPaidAmount() == null) {
            throw new IllegalArgumentException("Fee amounts are required");
        }

        if (fee.getTotalFees().compareTo(BigDecimal.ZERO) < 0 ||
                fee.getPaidAmount().compareTo(BigDecimal.ZERO) < 0 ||
                fee.getPaidAmount().compareTo(fee.getTotalFees()) > 0) {
            throw new IllegalArgumentException("Invalid fee amount");
        }

        if (fee.getPaidAmount().compareTo(fee.getTotalFees()) == 0) {
            fee.setStatus("PAID");
        } else if (fee.getPaidAmount().compareTo(BigDecimal.ZERO) == 0) {
            fee.setStatus("PENDING");
        } else {
            fee.setStatus("PARTIAL");
        }

        return feeRepository.save(fee);
    }

    public void deleteFee(Long id) {
        feeRepository.deleteById(id);
    }

    public List<Fee> searchFees(String name) {
        return feeRepository
                .findByStudentNameContainingIgnoreCase(name);
    }

    public BigDecimal getTotalCollection() {
        return feeRepository.findAll().stream()
                .map(Fee::getPaidAmount)
                .filter(amount -> amount != null)
                .reduce(BigDecimal.ZERO, BigDecimal::add);
    }

    public BigDecimal getPendingCollection() {
        return feeRepository.findAll().stream()
                .map(Fee::getPendingAmount)
                .reduce(BigDecimal.ZERO, BigDecimal::add);
    }

    public long getTotalRecords() {
        return feeRepository.count();
    }

    public long getPaidRecords() {
        return feeRepository.findByStatus("PAID").size();
    }

    public long getPendingRecords() {
        return feeRepository.findByStatus("PENDING").size();
    }
}
