
package com.service;

import java.time.LocalDate;
import java.util.List;

import org.springframework.stereotype.Service;

import com.entity.Attendance;
import com.entity.Student;
import com.entity.Batch;
import com.repository.AttendanceRepository;
import com.repository.StudentRepository;
import com.repository.BatchRepository;

@Service
public class AttendanceService {

    private final AttendanceRepository attendanceRepository;
    private final StudentRepository studentRepository;
    private final BatchRepository batchRepository;

    public AttendanceService(
            AttendanceRepository attendanceRepository,
            StudentRepository studentRepository,
            BatchRepository batchRepository) {

        this.attendanceRepository = attendanceRepository;
        this.studentRepository = studentRepository;
        this.batchRepository = batchRepository;
    }

    public List<Attendance> getAllAttendance() {
        return attendanceRepository.findAllByOrderByAttendanceDateDesc();
    }

    public Attendance getById(Long id) {
        return attendanceRepository.findById(id).orElse(null);
    }

    public Attendance saveAttendance(
            Attendance attendance, Long studentId, Long batchId) {

        Student student = studentRepository.findById(studentId)
                .orElseThrow(() -> new IllegalArgumentException("Student not found"));

        Batch batch = batchRepository.findById(batchId)
                .orElseThrow(() -> new IllegalArgumentException("Batch not found"));

        attendance.setId(null);
        attendance.setStudent(student);
        attendance.setBatch(batch);

        return attendanceRepository.save(attendance);
    }

    public Attendance updateAttendance(
            Long id, Attendance form, Long studentId, Long batchId) {

        Attendance existing = attendanceRepository.findById(id)
                .orElseThrow(() -> new IllegalArgumentException("Attendance not found"));

        Student student = studentRepository.findById(studentId)
                .orElseThrow(() -> new IllegalArgumentException("Student not found"));

        Batch batch = batchRepository.findById(batchId)
                .orElseThrow(() -> new IllegalArgumentException("Batch not found"));

        existing.setStudent(student);
        existing.setBatch(batch);
        existing.setAttendanceDate(form.getAttendanceDate());
        existing.setStatus(form.getStatus());
        existing.setRemarks(form.getRemarks());

        return attendanceRepository.save(existing);
    }

    public void deleteAttendance(Long id) {
        attendanceRepository.deleteById(id);
    }

    public List<Attendance> searchAttendance(String date, String status) {

        LocalDate selectedDate = null;

        if (date != null && !date.isBlank()) {
            selectedDate = LocalDate.parse(date);
        }

        final LocalDate filterDate = selectedDate;

        return getAllAttendance().stream()
                .filter(a -> filterDate == null ||
                        filterDate.equals(a.getAttendanceDate()))
                .filter(a -> status == null || status.isBlank() ||
                        status.equalsIgnoreCase(a.getStatus()))
                .toList();
    }
}
