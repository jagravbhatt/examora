
package com.repository;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;

import org.jspecify.annotations.Nullable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.entity.Exam;

@Repository
public interface ExamRepository extends JpaRepository<Exam, Long> {

    // Find exams by status
    List<Exam> findByStatus(String status);

    // Count exams by status
    long countByStatus(String status);

    // Find exams by exam name
    List<Exam> findByExamNameContainingIgnoreCase(String examName);

	@Nullable
	Object findByStatusAndStartDateTimeLessThanEqualAndEndDateTimeGreaterThan(String string, LocalDateTime now,
			LocalDateTime now2);

	List<Exam> findByStatusAndExamDateGreaterThanEqualOrderByExamDateAsc(String string, LocalDate now);

;

}
