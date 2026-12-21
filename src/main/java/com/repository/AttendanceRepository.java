
package com.repository;

import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import com.entity.Attendance;
import com.entity.Student;

public interface AttendanceRepository
        extends JpaRepository<Attendance, Long> {

    List<Attendance> findByStudentOrderByAttendanceDateDesc(
            Student student);

    long countByStudentAndStatusIgnoreCase(
            Student student, String status);

	List<Attendance> findAllByOrderByAttendanceDateDesc();
}
