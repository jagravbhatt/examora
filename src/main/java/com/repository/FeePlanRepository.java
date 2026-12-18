
package com.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.entity.FeePlan;

@Repository
public interface FeePlanRepository
        extends JpaRepository<FeePlan, Long> {

    List<FeePlan> findByPlanNameContainingIgnoreCase(String name);

    List<FeePlan> findByCourseContainingIgnoreCase(String course);

    List<FeePlan> findByBatchType(String batchType);

    List<FeePlan> findByStatus(String status);
}
