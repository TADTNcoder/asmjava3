package dao;

import java.util.List;

import model.Employee;

public interface EmployeeDAO {
    List<Employee> findAll();
    Employee findById(String id);
    void create(Employee e);
    void update(Employee e);
    void deleteById(String id);
}