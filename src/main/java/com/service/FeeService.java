package com.service;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.List;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.entity.Fee;
import com.repository.FeeRepository;

@Service
@Transactional
public class FeeService {

    private final FeeRepository feeRepository;

    public FeeService(FeeRepository feeRepository) {
        this.feeRepository = feeRepository;
    }

    public Fee saveFee(Fee fee) {

        if (fee.getStudentName() == null ||
                fee.getStudentName().trim().isEmpty()) {
            throw new IllegalArgumentException("Student name is required.");
        }

        if (fee.getCourse() == null ||
                fee.getCourse().trim().isEmpty()) {
            throw new IllegalArgumentException("Course is required.");
        }

        if (fee.getTotalFees() == null ||
                fee.getTotalFees().compareTo(BigDecimal.ZERO) <= 0) {
            throw new IllegalArgumentException("Total fees must be greater than zero.");
        }

        if (fee.getPaidAmount() == null ||
                fee.getPaidAmount().compareTo(BigDecimal.ZERO) < 0) {
            throw new IllegalArgumentException("Paid amount cannot be negative.");
        }

        if (fee.getPaidAmount().compareTo(fee.getTotalFees()) > 0) {
            throw new IllegalArgumentException(
                    "Paid amount cannot be greater than total fees.");
        }

        fee.setStudentName(fee.getStudentName().trim());
        fee.setCourse(fee.getCourse().trim());

        fee.setTotalFees(
                fee.getTotalFees().setScale(2, RoundingMode.HALF_UP));

        fee.setPaidAmount(
                fee.getPaidAmount().setScale(2, RoundingMode.HALF_UP));

        fee.calculateStatus();

        return feeRepository.save(fee);
    }

    @Transactional(readOnly = true)
    public List<Fee> getAllFees() {
        return feeRepository.findAll();
    }

    @Transactional(readOnly = true)
    public BigDecimal getTotalFees() {
        return feeRepository.findAll().stream()
                .map(Fee::getTotalFees)
                .filter(v -> v != null)
                .reduce(BigDecimal.ZERO, BigDecimal::add);
    }

    @Transactional(readOnly = true)
    public BigDecimal getTotalCollection() {
        return feeRepository.findAll().stream()
                .map(Fee::getPaidAmount)
                .filter(v -> v != null)
                .reduce(BigDecimal.ZERO, BigDecimal::add);
    }

    @Transactional(readOnly = true)
    public BigDecimal getPendingCollection() {
        return feeRepository.findAll().stream()
                .map(Fee::getPendingAmount)
                .reduce(BigDecimal.ZERO, BigDecimal::add);
    }

    @Transactional(readOnly = true)
    public long getTotalRecords() {
        return feeRepository.count();
    }

    @Transactional(readOnly = true)
    public long getPaidRecords() {
        return feeRepository.findAll().stream()
                .filter(f -> "PAID".equals(f.getStatus()))
                .count();
    }

    @Transactional(readOnly = true)
    public long getPendingRecords() {
        return feeRepository.findAll().stream()
                .filter(f -> !"PAID".equals(f.getStatus()))
                .count();
    }

    @Transactional(readOnly = true)
    public List<Fee> searchFees(String keyword) {

        if (keyword == null || keyword.trim().isEmpty()) {
            return getAllFees();
        }

        String value = keyword.trim();

        return feeRepository
                .findByStudentNameContainingIgnoreCaseOrCourseContainingIgnoreCase(
                        value, value);
    }

    @Transactional(readOnly = true)
    public Fee getFeeById(Long id) {
        return feeRepository.findById(id)
                .orElseThrow(() ->
                        new IllegalArgumentException("Fee record not found."));
    }

    public void deleteFee(Long id) {

        if (!feeRepository.existsById(id)) {
            throw new IllegalArgumentException("Fee record not found.");
        }

        feeRepository.deleteById(id);
    }
}