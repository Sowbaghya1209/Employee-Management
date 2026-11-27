
package com.employee.management.controller;

import com.employee.management.dto.EmployeeForm;
import com.employee.management.entity.Employee;
import com.employee.management.service.EmployeeServiceImpl;

import jakarta.validation.Valid;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
@RequestMapping("/employees")
public class EmployeeController {

    private final EmployeeServiceImpl employeeService;

    private static final List<String> DEPARTMENTS = List.of(
            "IT",
            "HR",
            "Finance",
            "Sales",
            "Operations"
    );

    public EmployeeController(EmployeeServiceImpl employeeService) {
        this.employeeService = employeeService;
    }

    // Employee Listing
    @GetMapping
    public String employeeList(Model model) {

        model.addAttribute(
                "employees",
                employeeService.getAllEmployees()
        );

        return "employee-list";
    }

    // Open Add Employee Form
    @GetMapping("/add")
    public String addEmployee(Model model) {

        model.addAttribute("employeeForm", new EmployeeForm());

        loadFormData(model, false, null);

        return "employee-form";
    }

    // Save Employee
    @PostMapping("/save")
    public String saveEmployee(
            @Valid @ModelAttribute("employeeForm") EmployeeForm employeeForm,
            BindingResult result,
            Model model) {

        if (result.hasErrors()) {
            loadFormData(model, false, null);
            return "employee-form";
        }

        try {
            employeeService.saveEmployee(employeeForm);

            return "redirect:/employees";

        } catch (IllegalArgumentException ex) {

            model.addAttribute("businessError", ex.getMessage());

            loadFormData(model, false, null);

            return "employee-form";
        }
    }

    // View Employee
    @GetMapping("/view/{id}")
    public String viewEmployee(
            @PathVariable Long id,
            Model model) {

        try {
            Employee employee = employeeService.getEmployeeById(id);

            model.addAttribute("employee", employee);

            return "employee-view";

        } catch (IllegalArgumentException ex) {
            return "redirect:/employees";
        }
    }

    // Open Edit Employee Form
    @GetMapping("/edit/{id}")
    public String editEmployee(
            @PathVariable Long id,
            Model model) {

        EmployeeForm employeeForm =
                employeeService.getEmployeeForm(id);

        model.addAttribute("employeeForm", employeeForm);

        loadFormData(model, true, id);

        return "employee-form";
    }
    // Update Employee
    @PostMapping("/update")
    public String updateEmployee(
            @Valid @ModelAttribute("employeeForm") EmployeeForm employeeForm,
            BindingResult result,
            Model model) {

        if (result.hasErrors()) {

            loadFormData(model, true, employeeForm.getId());

            return "employee-form";
        }

        try {
            employeeService.saveEmployee(employeeForm);

            return "redirect:/employees";

        } catch (IllegalArgumentException ex) {

            model.addAttribute("businessError", ex.getMessage());

            loadFormData(model, true, employeeForm.getId());

            return "employee-form";
        }
    }

    // Common dropdown data
    private void loadFormData(
            Model model,
            boolean editMode,
            Long employeeId) {

        model.addAttribute("departments", DEPARTMENTS);

        List<Employee> managers = employeeService.getManagerList();

        // Exclude the current employee from the manager dropdown
        if (employeeId != null) {

            managers = managers.stream()
                    .filter(employee ->
                            !employee.getId().equals(employeeId))
                    .toList();
        }

        model.addAttribute("employees", managers);

        model.addAttribute(
                "formAction",
                editMode ? "update" : "save"
        );

        model.addAttribute("editMode", editMode);
    }


}
