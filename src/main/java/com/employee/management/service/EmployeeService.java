
package com.employee.management.service;

import com.employee.management.dto.EmployeeForm;
import com.employee.management.entity.Employee;

import java.util.List;

public interface EmployeeService {

    Employee saveEmployee(EmployeeForm form);

    List<Employee> getAllEmployees();

    Employee getEmployeeById(Long id);

    List<Employee> getManagerList();

    EmployeeForm getEmployeeForm(Long id);
}
