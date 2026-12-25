
package com.controller;

import com.entity.User;
import com.entity.Student;
import com.repository.UserRepository;
import com.repository.StudentRepository;

import jakarta.servlet.http.HttpSession;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import org.springframework.security.crypto.password.PasswordEncoder;

@Controller
public class LoginController {

    private final UserRepository userRepository;
    private final StudentRepository studentRepository;
    private final PasswordEncoder passwordEncoder;

    public LoginController(
            UserRepository userRepository,
            StudentRepository studentRepository,
            PasswordEncoder passwordEncoder) {

        this.userRepository = userRepository;
        this.studentRepository = studentRepository;
        this.passwordEncoder = passwordEncoder;
    }

    // LOGIN PAGE
    @GetMapping({"/", "/login"})
    public String login() {
        return "login";
    }

    // GENERAL REGISTER PAGE
    @GetMapping("/register")
    public String register() {
        return "register";
    }

    // GENERAL REGISTRATION: STUDENT OR FACULTY
    @PostMapping("/register")
    public String saveRegister(
            @RequestParam(value = "name", required = false) String name,
            @RequestParam(value = "fullName", required = false) String fullName,
            @RequestParam(required = false) String username,
            @RequestParam(required = false) String email,
            @RequestParam(required = false) String password,
            @RequestParam(required = false) String phone,
            @RequestParam(required = false) String role,
            Model model) {

        if (name == null || name.trim().isEmpty()) {
            name = fullName;
        }

        if (name == null || name.trim().isEmpty()
                || username == null || username.trim().isEmpty()
                || email == null || email.trim().isEmpty()
                || password == null || password.trim().isEmpty()
                || role == null || role.trim().isEmpty()) {

            model.addAttribute("error", "Please fill all required fields.");
            return "register";
        }

        name = name.trim();
        username = username.trim();
        email = email.trim().toLowerCase();
        role = role.trim().toUpperCase();

        if (!role.equals("STUDENT") && !role.equals("FACULTY")) {
            model.addAttribute("error", "Invalid registration role.");
            return "register";
        }

        if (userRepository.existsByUsername(username)) {
            model.addAttribute("error", "Username already exists.");
            return "register";
        }

        if (userRepository.findByEmailIgnoreCase(email).isPresent()) {
            model.addAttribute("error", "Email already registered.");
            return "register";
        }

        User user = new User();
        user.setName(name);
        user.setUsername(username);
        user.setEmail(email);
        user.setPassword(passwordEncoder.encode(password));
        user.setRole(role);

        userRepository.save(user);

        if ("STUDENT".equals(role)) {
            Student student = studentRepository
                    .findByEmailIgnoreCase(email)
                    .orElse(null);

            if (student == null) {
                student = new Student();
                student.setStudentName(name);
                student.setEmail(email);
                student.setPhone(getPhoneValue(phone));
                student.setGender("Not Specified");
                student.setCourse("Not Assigned");
                student.setStatus("Active");

                studentRepository.save(student);
            }
        }

        return "redirect:/login?registered=true";
    }

    // STUDENT REGISTRATION PAGE
    @GetMapping("/student/register")
    public String studentRegisterPage() {
        return "student-register";
    }

    // STUDENT REGISTRATION
    @PostMapping("/student/register")
    public String saveStudentRegister(
            @RequestParam(value = "fullName", required = false) String fullName,
            @RequestParam(value = "name", required = false) String name,
            @RequestParam String username,
            @RequestParam String email,
            @RequestParam String password,
            @RequestParam(value = "confirmPassword", required = false)
                    String confirmPassword,
            @RequestParam(value = "phone", required = false) String phone,
            Model model) {

        if (fullName == null || fullName.trim().isEmpty()) {
            fullName = name;
        }

        if (fullName == null || fullName.trim().isEmpty()
                || username.trim().isEmpty()
                || email.trim().isEmpty()
                || password.trim().isEmpty()) {

            model.addAttribute("error", "Please fill all required fields.");
            return "student-register";
        }

        if (confirmPassword != null && !password.equals(confirmPassword)) {
            model.addAttribute("error", "Passwords do not match.");
            return "student-register";
        }

        if (password.length() < 6) {
            model.addAttribute("error",
                    "Password must contain at least 6 characters.");
            return "student-register";
        }

        String normalizedUsername = username.trim();
        String normalizedEmail = email.trim().toLowerCase();

        if (userRepository.existsByUsername(normalizedUsername)) {
            model.addAttribute("error", "Username already exists.");
            return "student-register";
        }

        if (userRepository.findByEmailIgnoreCase(normalizedEmail).isPresent()) {
            model.addAttribute("error", "Email already registered.");
            return "student-register";
        }

        // Create login account
        User user = new User();
        user.setName(fullName.trim());
        user.setUsername(normalizedUsername);
        user.setEmail(normalizedEmail);
        user.setPassword(passwordEncoder.encode(password));
        user.setRole("STUDENT");

        userRepository.save(user);

        // Create corresponding student record
        Student student = new Student();
        student.setStudentName(fullName.trim());
        student.setEmail(normalizedEmail);
        student.setPhone(getPhoneValue(phone));
        student.setGender("Not Specified");
        student.setCourse("Not Assigned");
        student.setStatus("Active");

        studentRepository.save(student);

        return "redirect:/login?registered=true";
    }

    // LOGIN AUTHENTICATION
    @PostMapping("/login")
    public String authenticate(
            @RequestParam String username,
            @RequestParam String password,
            @RequestParam String role,
            HttpSession session) {

        username = username.trim();
        role = role.trim().toUpperCase();

        User user = userRepository
                .findByUsernameAndRole(username, role)
                .orElse(null);

        if (user == null ||
                !passwordEncoder.matches(password, user.getPassword())) {
            return "redirect:/login?error=true";
        }

        session.setAttribute("userId", user.getId());
        session.setAttribute("username", user.getUsername());
        session.setAttribute("role", user.getRole());

        // STUDENT LOGIN
        if ("STUDENT".equals(role)) {

            Student student = studentRepository
                    .findByEmailIgnoreCase(user.getEmail())
                    .orElse(null);

            if (student == null) {
                session.invalidate();
                return "redirect:/login?error=student";
            }

            session.setAttribute("studentId", student.getId());
            session.setAttribute("studentName", student.getStudentName());
            session.setAttribute("studentEmail", student.getEmail());
            session.setAttribute("studentRole", "STUDENT");

            return "redirect:/student/dashboard";
        }

        // FACULTY LOGIN
        if ("FACULTY".equals(role)) {
            return "redirect:/dashboard";
        }

        // ADMIN LOGIN
        if ("ADMIN".equals(role)) {
            return "redirect:/dashboard";
        }

        session.invalidate();
        return "redirect:/login?error=true";
    }

    // LOGOUT
    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login?logout=true";
    }

    // PHONE VALUE
    private String getPhoneValue(String phone) {
        if (phone == null || phone.trim().isEmpty()) {
            return "Not Provided";
        }
        return phone.trim();
    }
}
