
package com.repository;

import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.entity.Student;
import com.entity.User;

@Repository
public interface UserRepository extends JpaRepository<User, Long> {

    // Find user by username
    Optional<User> findByUsername(String username);

    // Find user by email
    Optional<User> findByEmail(String email);

    // Find user by username and role
    Optional<User> findByUsernameAndRole(String username, String role);

	boolean existsByUsername(String username);

	Optional<Student> findByEmailIgnoreCase(String normalizedEmail);

}
