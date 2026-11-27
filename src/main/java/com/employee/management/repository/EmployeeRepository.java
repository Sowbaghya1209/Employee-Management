
package com.employee.management.repository;

import com.employee.management.entity.Employee;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;
import java.util.Optional;

public interface EmployeeRepository
        extends JpaRepository<Employee, Long> {

    // Fetch employee and manager together
    @Query("""
        SELECT e FROM Employee e
        LEFT JOIN FETCH e.manager
        ORDER BY e.id
        """)
    List<Employee> findAllWithManager();

    // Fetch one employee with manager
    @Query("""
        SELECT e FROM Employee e
        LEFT JOIN FETCH e.manager
        WHERE e.id = :id
        """)
    Optional<Employee> findWithManagerById(
            @Param("id") Long id);
}
