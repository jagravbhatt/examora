package com.repository;

import java.time.LocalDateTime;
import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.entity.Student;

public interface StudentRepository
        extends JpaRepository<Student, Long> {

	long countByStatus(String string);

	long countByCreatedAtBetween(LocalDateTime atStartOfDay, LocalDateTime atStartOfDay2);

	List<Student> findByStudentNameContainingIgnoreCase(String name);

	boolean existsByEmail(String email);

	
	boolean existsByEmailAndIdNot(String email, Long id);
}