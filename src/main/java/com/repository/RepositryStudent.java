
package com.repository;

import java.time.LocalDateTime;
import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.entity.Student;

@Repository
public interface RepositryStudent
        extends JpaRepository<Student, Long> {

    boolean existsByEmail(String email);

    boolean existsByEmailAndIdNot(String email, Long id);

    long countByStatus(String status);

    long countByCreatedAtBetween(
            LocalDateTime start,
            LocalDateTime end
    );

    List<Student> findByStudentNameContainingIgnoreCase(
            String studentName
    );
}
