
package com.repository;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.jspecify.annotations.Nullable;

import com.entity.Exam;

public interface ExamRepository extends JpaRepository<Exam, Long> {

    // Find exams by date
    List<Exam> findByExamDateGreaterThanEqualOrderByExamDateAsc(
            LocalDate examDate);

    // Count exams by date
    long countByExamDateGreaterThanEqual(LocalDate examDate);

    // Find active exam
    @Nullable
    Object findByStatusAndStartDateTimeLessThanEqualAndEndDateTimeGreaterThan(
            String status,
            LocalDateTime now,
            LocalDateTime now2);

    // Count by status
    long countByStatus(String status);

    // Find by status
    List<Exam> findByStatus(String status);

    // Find scheduled exams by date
    List<Exam> findByStatusAndExamDateGreaterThanEqualOrderByExamDateAsc(
            String status,
            LocalDate examDate);
}
