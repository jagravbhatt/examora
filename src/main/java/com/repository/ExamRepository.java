
package com.repository;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.entity.Exam;

@Repository
public interface ExamRepository extends JpaRepository<Exam, Long> {

    // Find exams by status
    List<Exam> findByStatus(String status);

    // Find upcoming exams
    List<Exam> findByStatusAndExamDateGreaterThanEqualOrderByExamDateAsc(
            String status, LocalDate examDate);

    // Count exams by status
    long countByStatus(String status);

    // Find currently live exams
    List<Exam> findByStatusAndStartDateTimeLessThanEqualAndEndDateTimeGreaterThan(
            String status, LocalDateTime now, LocalDateTime now2);
}
