
package com.service;

import java.time.LocalDate;
import java.util.List;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.entity.Student;
import com.repository.StudentRepository;

@Service
@Transactional
public class StudentService {

    private final StudentRepository studentRepository;

    public StudentService(StudentRepository studentRepository) {
        this.studentRepository = studentRepository;
    }

    // ADD STUDENT
    public Student saveStudent(Student student) {

        if (studentRepository.existsByEmail(student.getEmail())) {
            throw new IllegalArgumentException("Email already registered!");
        }

        student.setId(null);
        return studentRepository.save(student);
    }

    // GET ALL STUDENTS
    @Transactional(readOnly = true)
    public List<Student> getAllStudents() {
        return studentRepository.findAll();
    }

    // GET STUDENT BY ID
    @Transactional(readOnly = true)
    public Student getStudentById(Long id) {
        return studentRepository.findById(id)
                .orElseThrow(() ->
                    new IllegalArgumentException(
                        "Student not found with ID: " + id
                    )
                );
    }

    // UPDATE STUDENT
    public Student updateStudent(Long id, Student updatedStudent) {

        Student student = getStudentById(id);

        if (studentRepository.existsByEmailAndIdNot(
                updatedStudent.getEmail(), id)) {
            throw new IllegalArgumentException(
                "Email already registered with another student!"
            );
        }

        student.setStudentName(updatedStudent.getStudentName());
        student.setEmail(updatedStudent.getEmail());
        student.setPhone(updatedStudent.getPhone());
        student.setGender(updatedStudent.getGender());
        student.setCourse(updatedStudent.getCourse());
        student.setStatus(updatedStudent.getStatus());

        return studentRepository.save(student);
    }

    // DELETE STUDENT
    public void deleteStudent(Long id) {
        Student student = getStudentById(id);
        studentRepository.delete(student);
    }

    // TOTAL STUDENTS
    @Transactional(readOnly = true)
    public long getTotalStudents() {
        return studentRepository.count();
    }

    // ACTIVE STUDENTS
    @Transactional(readOnly = true)
    public long getActiveStudents() {
        return studentRepository.countByStatus("Active");
    }

    // NEW ADMISSIONS TODAY
    @Transactional(readOnly = true)
    public long getNewStudents() {

        LocalDate today = LocalDate.now();

        return studentRepository.countByCreatedAtBetween(
            today.atStartOfDay(),
            today.plusDays(1).atStartOfDay()
        );
    }

    // SEARCH STUDENTS
    @Transactional(readOnly = true)
    public List<Student> searchStudents(String name) {
        return studentRepository
                .findByStudentNameContainingIgnoreCase(name);
    }
}
