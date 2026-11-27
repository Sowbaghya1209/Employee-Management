
package com.employee.management.service;

import com.employee.management.dto.EmployeeForm;
import com.employee.management.entity.Employee;
import com.employee.management.repository.EmployeeRepository;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Set;
import java.util.HashSet;

@Service
public class EmployeeServiceImpl implements EmployeeService  {

    private final EmployeeRepository employeeRepository;

    public EmployeeServiceImpl(EmployeeRepository employeeRepository) {
        this.employeeRepository = employeeRepository;
    }

    private static final List<String> DEPARTMENTS =
            List.of("IT", "HR", "Finance",
                    "Sales", "Operations");

    @Transactional
    public Employee saveEmployee(EmployeeForm form) {

        Employee employee;

        if (form.getId() != null) {
            employee = employeeRepository.findById(form.getId())
                    .orElseThrow(() ->
                            new RuntimeException("Employee not found"));
        } else {
            employee = new Employee();
        }

        // Validate department
        if (!DEPARTMENTS.contains(form.getDepartment())) {
            throw new IllegalArgumentException("Invalid department");
        }

        employee.setFirstName(form.getFirstName().trim());
        employee.setLastName(form.getLastName().trim());
        employee.setDateOfBirth(form.getDateOfBirth());
        employee.setDepartment(form.getDepartment());
        employee.setSalary(form.getSalary());

        // Assign manager
        if (form.getManagerId() != null) {

            if (form.getManagerId().equals(employee.getId())) {
                throw new IllegalArgumentException(
                        "Employee cannot be their own manager");
            }

            validateManagerChain(employee.getId(), form.getManagerId());

            Employee manager = employeeRepository
                    .findById(form.getManagerId())
                    .orElseThrow(() ->
                            new IllegalArgumentException(
                                    "Selected manager does not exist"));

            employee.setManager(manager);

        } else {
            employee.setManager(null);
        }

        return employeeRepository.save(employee);
    }

    // Prevent circular manager relationships
    private void validateManagerChain(Long employeeId, Long managerId) {

        Set<Long> visited = new HashSet<>();

        Long currentManagerId = managerId;

        while (currentManagerId != null) {

            if (employeeId != null &&
                    employeeId.equals(currentManagerId)) {

                throw new IllegalArgumentException(
                        "Circular manager relationship is not allowed");
            }

            if (!visited.add(currentManagerId)) {
                throw new IllegalArgumentException(
                        "Existing circular manager relationship detected");
            }

            Employee currentManager = employeeRepository
                    .findById(currentManagerId)
                    .orElseThrow(() ->
                            new IllegalArgumentException(
                                    "Manager not found"));

            currentManagerId = currentManager.getManager() != null
                    ? currentManager.getManager().getId()
                    : null;
        }
    }

    @Transactional(readOnly = true)
    public List<Employee> getAllEmployees() {
        return employeeRepository.findAllWithManager();
    }

    @Transactional(readOnly = true)
    public Employee getEmployeeById(Long id) {
        return employeeRepository.findWithManagerById(id)
                .orElseThrow(() ->
                        new RuntimeException("Employee not found"));
    }

    @Transactional(readOnly = true)
    public List<Employee> getManagerList() {
        return employeeRepository.findAll();
    }

    @Transactional(readOnly = true)
    public EmployeeForm getEmployeeForm(Long id) {

        Employee employee = employeeRepository.findById(id)
                .orElseThrow(() ->
                        new RuntimeException("Employee not found"));

        EmployeeForm form = new EmployeeForm();

        form.setId(employee.getId());
        form.setFirstName(employee.getFirstName());
        form.setLastName(employee.getLastName());
        form.setDateOfBirth(employee.getDateOfBirth());
        form.setDepartment(employee.getDepartment());
        form.setSalary(employee.getSalary());

        if (employee.getManager() != null) {
            form.setManagerId(employee.getManager().getId());
        }

        return form;
    }
}
