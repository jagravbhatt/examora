
package com.service;

import java.math.BigDecimal;
import java.util.List;

import org.springframework.stereotype.Service;

import com.entity.FeePlan;
import com.repository.FeePlanRepository;

@Service
public class FeePlanService {

    private final FeePlanRepository repository;

    public FeePlanService(FeePlanRepository repository) {
        this.repository = repository;
    }

    public List<FeePlan> getAllPlans() {
        return repository.findAll();
    }

    public FeePlan getPlan(Long id) {
        return repository.findById(id)
                .orElseThrow(() ->
                    new RuntimeException("Fee plan not found"));
    }

    public FeePlan savePlan(FeePlan plan) {

        if (plan.getPlanName() == null ||
                plan.getPlanName().isBlank()) {
            throw new IllegalArgumentException("Plan name is required");
        }

        if (plan.getCourse() == null ||
                plan.getCourse().isBlank()) {
            throw new IllegalArgumentException("Course is required");
        }

        if (plan.getAmount() == null ||
                plan.getAmount().compareTo(BigDecimal.ZERO) <= 0) {
            throw new IllegalArgumentException("Enter a valid fee amount");
        }

        if (plan.getDiscount() == null) {
            plan.setDiscount(BigDecimal.ZERO);
        }

        if (plan.getDiscount().compareTo(BigDecimal.ZERO) < 0 ||
                plan.getDiscount().compareTo(plan.getAmount()) > 0) {
            throw new IllegalArgumentException("Invalid discount amount");
        }

        if (plan.getBatchType() == null ||
                plan.getBatchType().isBlank()) {
            throw new IllegalArgumentException("Select batch type");
        }

        if (plan.getFacultyName() == null ||
                plan.getFacultyName().isBlank()) {
            throw new IllegalArgumentException("Main faculty is required");
        }

        if (plan.getMaxStudents() != null &&
                plan.getMaxStudents() < 1) {
            throw new IllegalArgumentException(
                    "Maximum students must be at least 1");
        }

        if (plan.getStatus() == null ||
                plan.getStatus().isBlank()) {
            plan.setStatus("ACTIVE");
        }

        return repository.save(plan);
    }

    public void deletePlan(Long id) {
        repository.deleteById(id);
    }

    public List<FeePlan> searchPlans(String name) {
        return repository.findByPlanNameContainingIgnoreCase(name);
    }

    public long getTotalPlans() {
        return repository.count();
    }

    public long getActivePlans() {
        return repository.findByStatus("ACTIVE").size();
    }

    public long getInactivePlans() {
        return repository.findByStatus("INACTIVE").size();
    }
}
