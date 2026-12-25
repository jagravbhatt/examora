
package com.repository;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;

import com.entity.Student;

public interface StudentRepository extends JpaRepository<Student, Long> {

    long countByStatus(String status);

    long countByCreatedAtBetween(
            LocalDateTime start,
            LocalDateTime end);

    List<Student> findByStudentNameContainingIgnoreCase(String name);

    boolean existsByEmail(String email);

    boolean existsByEmailAndIdNot(String email, Long id);

    Optional<Student> findByEmail(String email);

    // Find student using email without case sensitivity
    Optional<Student> findByEmailIgnoreCase(String email);
}
