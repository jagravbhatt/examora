package com.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.entity.Fee;

@Repository
public interface FeeRepository extends JpaRepository<Fee, Long> {

    List<Fee> findByStudentNameContainingIgnoreCaseOrCourseContainingIgnoreCase(
            String studentName, String course);

	List<Fee> findByStudentNameIgnoreCase(String studentName);
}