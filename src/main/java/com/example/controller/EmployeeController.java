package com.example.controller;

import com.example.model.Employee;
import com.example.service.EmployeeService;
import jakarta.validation.Valid;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.validation.FieldError;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Controller
public class EmployeeController {

    @Autowired
    private EmployeeService employeeService;

    @GetMapping("/employee")
    public String showRegistrationForm() {
        return "employeeForm";
    }

    @PostMapping("/employee")
    public String registerEmployee(
            @RequestParam("name") String name,
            @RequestParam("email") String email,
            @RequestParam("contactNumber") String contactNumber,
            @RequestParam("position") String position,
            Model model) {
        Employee employee = employeeService.registerEmployee(name, email, contactNumber, position);
        model.addAttribute("employee", employee);
        return "employeeSummary";
    }

    @GetMapping("/register/summary")
    public String showSummary(
            @RequestParam("name") String name,
            @RequestParam("email") String email,
            @RequestParam("contactNumber") String contactNumber,
            @RequestParam("position") String position,
            Model model) {
        Employee employee = new Employee(name, email, contactNumber, position);
        model.addAttribute("employee", employee);
        return "employeeSummary";
    }

    @PostMapping("/api/employees")
    @ResponseBody
    public ResponseEntity<?> createEmployee(
            @Valid @RequestBody Employee employee,
            BindingResult bindingResult) {
        if (bindingResult.hasErrors()) return buildErrorResponse(bindingResult);
        Employee registered = employeeService.registerEmployee(
                employee.getName(), employee.getEmail(),
                employee.getContactNumber(), employee.getPosition());
        Map<String, Object> response = new HashMap<>();
        response.put("status", "success");
        response.put("message", "Employee registered successfully");
        response.put("employee", registered);
        return ResponseEntity.ok(response);
    }

    @GetMapping("/api/employees")
    @ResponseBody
    public ResponseEntity<?> getAllEmployees() {
        List<Employee> employees = employeeService.getAllEmployees();
        Map<String, Object> response = new HashMap<>();
        response.put("status", "success");
        response.put("count", employees.size());
        response.put("employees", employees);
        return ResponseEntity.ok(response);
    }

    @GetMapping("/api/employees/{id}")
    @ResponseBody
    public ResponseEntity<?> getEmployeeById(@PathVariable("id") Long id) {
        Employee employee = employeeService.getEmployeeById(id);
        if (employee == null) {
            Map<String, Object> response = new HashMap<>();
            response.put("status", "error");
            response.put("message", "Employee not found with id: " + id);
            return ResponseEntity.status(404).body(response);
        }
        Map<String, Object> response = new HashMap<>();
        response.put("status", "success");
        response.put("employee", employee);
        return ResponseEntity.ok(response);
    }

    @PutMapping("/api/employees/{id}")
    @ResponseBody
    public ResponseEntity<?> updateEmployee(
            @PathVariable("id") Long id,
            @Valid @RequestBody Employee employee,
            BindingResult bindingResult) {
        if (bindingResult.hasErrors()) return buildErrorResponse(bindingResult);
        Employee updated = employeeService.updateEmployee(id, employee);
        if (updated == null) {
            Map<String, Object> response = new HashMap<>();
            response.put("status", "error");
            response.put("message", "Employee not found with id: " + id);
            return ResponseEntity.status(404).body(response);
        }
        Map<String, Object> response = new HashMap<>();
        response.put("status", "success");
        response.put("message", "Employee updated successfully");
        response.put("employee", updated);
        return ResponseEntity.ok(response);
    }

    @DeleteMapping("/api/employees/{id}")
    @ResponseBody
    public ResponseEntity<?> deleteEmployee(@PathVariable("id") Long id) {
        boolean deleted = employeeService.deleteEmployee(id);
        if (!deleted) {
            Map<String, Object> response = new HashMap<>();
            response.put("status", "error");
            response.put("message", "Employee not found with id: " + id);
            return ResponseEntity.status(404).body(response);
        }
        Map<String, Object> response = new HashMap<>();
        response.put("status", "success");
        response.put("message", "Employee deleted successfully");
        return ResponseEntity.ok(response);
    }

    @PostMapping("/api/register")
    @ResponseBody
    public ResponseEntity<?> registerEmployeeApi(
            @Valid @RequestBody Employee employee,
            BindingResult bindingResult) {
        return createEmployee(employee, bindingResult);
    }

    private ResponseEntity<?> buildErrorResponse(BindingResult bindingResult) {
        Map<String, String> errors = new HashMap<>();
        for (FieldError error : bindingResult.getFieldErrors()) {
            errors.put(error.getField(), error.getDefaultMessage());
        }
        Map<String, Object> response = new HashMap<>();
        response.put("status", "error");
        response.put("errors", errors);
        return ResponseEntity.badRequest().body(response);
    }
}
