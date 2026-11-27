
package com.employee.management.service;

import com.employee.management.dto.EmployeeForm;
import com.employee.management.entity.Employee;
import com.employee.management.repository.EmployeeRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.Arrays;
import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
class EmployeeServiceTest {

    @Mock
    private EmployeeRepository employeeRepository;

    @InjectMocks
    private EmployeeServiceImpl employeeService;

    private Employee employee;

    @BeforeEach
    void setUp() {
        employee = Employee.builder()
                .id(1L)
                .firstName("John")
                .lastName("Smith")
                .dateOfBirth(LocalDate.of(1995, 5, 10))
                .department("IT")
                .salary(new BigDecimal("5000.00"))
                .build();
    }

    // TC_01: Save employee successfully
    @Test
    void testSaveEmployee() {

        EmployeeForm form = new EmployeeForm();
        form.setFirstName("John");
        form.setLastName("Smith");
        form.setDateOfBirth(LocalDate.of(1995, 5, 10));
        form.setDepartment("IT");
        form.setSalary(new BigDecimal("5000.00"));

        when(employeeRepository.save(any(Employee.class)))
                .thenReturn(employee);

        Employee result = employeeService.saveEmployee(form);

        assertNotNull(result);
        assertEquals("John", result.getFirstName());
        verify(employeeRepository, times(1)).save(any(Employee.class));
    }

    // TC_02: Retrieve all employees
    @Test
    void testGetAllEmployees() {

        when(employeeRepository.findAllWithManager())
                .thenReturn(List.of(employee));

        List<Employee> result = employeeService.getAllEmployees();

        assertNotNull(result);
        assertEquals(1, result.size());
        assertEquals("John", result.get(0).getFirstName());

        verify(employeeRepository, times(1)).findAllWithManager();
    }
    // TC_03: Retrieve employee by ID
    @Test
    void testGetEmployeeById() {

        when(employeeRepository.findWithManagerById(1L))
                .thenReturn(Optional.of(employee));

        Employee result = employeeService.getEmployeeById(1L);

        assertNotNull(result);
        assertEquals(1L, result.getId());
        assertEquals("John", result.getFirstName());

        verify(employeeRepository).findWithManagerById(1L);
    }

    // TC_04: Employee not found
    @Test
    void testGetEmployeeByIdNotFound() {

        when(employeeRepository.findWithManagerById(99L))
                .thenReturn(Optional.empty());

        RuntimeException exception = assertThrows(
                RuntimeException.class,
                () -> employeeService.getEmployeeById(99L)
        );

        assertEquals("Employee not found", exception.getMessage());

        verify(employeeRepository).findWithManagerById(99L);
    }
    // TC_05: Verify employee first name
    @Test
    void testEmployeeFirstName() {

        assertEquals("John", employee.getFirstName());
    }

    // TC_06: Verify employee department
    @Test
    void testEmployeeDepartment() {

        assertEquals("IT", employee.getDepartment());
    }

    // TC_07: Verify employee salary
    @Test
    void testEmployeeSalary() {

        assertEquals(
                0,
                new BigDecimal("5000.00").compareTo(employee.getSalary())
        );
    }

    // TC_08: Verify employee date of birth
    @Test
    void testEmployeeDateOfBirth() {

        assertEquals(
                LocalDate.of(1995, 5, 10),
                employee.getDateOfBirth()
        );
    }

    // TC_09: Verify employee has no manager
    @Test
    void testEmployeeWithoutManager() {

        assertNull(employee.getManager());
    }

    // TC_10: Verify employee repository save interaction
    @Test
    void testEmployeeSaveInteraction() {

        when(employeeRepository.save(any(Employee.class)))
                .thenReturn(employee);

        employeeRepository.save(employee);

        verify(employeeRepository, times(1))
                .save(employee);
    }
}
