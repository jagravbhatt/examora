
package com.repository;

import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import com.entity.Fee;

public interface FeeRepository extends JpaRepository<Fee, Long> {

    List<Fee> findByStudentNameIgnoreCase(String studentName);

	List<Fee> findByStudentNameContainingIgnoreCase(String name);

	List<Fee> findByStatus(String string);
}
