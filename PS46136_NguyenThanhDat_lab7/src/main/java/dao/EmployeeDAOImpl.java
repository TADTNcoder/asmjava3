package dao;

import java.sql.*;
import java.util.*;
import model.Employee;

public class EmployeeDAOImpl implements EmployeeDAO {

    @Override
    public List<Employee> findAll() {
        // Đổi DepartmentId -> DeptId cho đúng với tên cột trong DB
        String sql = "SELECT e.*, d.Name AS DepartmentName "
                   + "FROM Employees e JOIN Departments d ON e.DeptId = d.Id";
        try {
            List<Employee> list = new ArrayList<>();
            ResultSet rs = JdbcUtil.executeQuery(sql);
            while (rs.next()) {
                Employee e = new Employee();
                e.setId(rs.getString("Id"));
                e.setName(rs.getString("Name"));
                // Nếu bảng Employees chưa có cột Gender hoặc Photo, bạn có thể comment tạm
                try { e.setGender(rs.getBoolean("Gender")); } catch (SQLException ex) {}
                try { e.setPhoto(rs.getString("Photo")); } catch (SQLException ex) {}
                try { e.setEmail(rs.getString("Email")); } catch (SQLException ex) {}
                e.setSalary(rs.getDouble("Salary"));
                e.setDeptId(rs.getString("DeptId")); // ✅ đúng với DB
                e.setDepartmentName(rs.getString("DepartmentName"));
                list.add(e);
            }
            return list;
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }

    @Override
    public Employee findById(String id) {
        String sql = "SELECT e.*, d.Name AS DepartmentName "
                   + "FROM Employees e JOIN Departments d ON e.DeptId = d.Id "
                   + "WHERE e.Id = ?";
        try {
            ResultSet rs = JdbcUtil.executeQuery(sql, id);
            if (rs.next()) {
                Employee e = new Employee();
                e.setId(rs.getString("Id"));
                e.setName(rs.getString("Name"));
                try { e.setGender(rs.getBoolean("Gender")); } catch (SQLException ex) {}
                try { e.setPhoto(rs.getString("Photo")); } catch (SQLException ex) {}
                try { e.setEmail(rs.getString("Email")); } catch (SQLException ex) {}
                e.setSalary(rs.getDouble("Salary"));
                e.setDeptId(rs.getString("DeptId")); // ✅ đúng tên cột
                e.setDepartmentName(rs.getString("DepartmentName"));
                return e;
            }
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
        throw new RuntimeException("Employee not found");
    }

    @Override
    public void create(Employee e) {
        String sql = "INSERT INTO Employees "
                   + "(Id, Name, Gender, Photo, Email, Salary, DeptId) "
                   + "VALUES (?, ?, ?, ?, ?, ?, ?)";
        try {
            JdbcUtil.executeUpdate(sql,
                e.getId(),
                e.getName(),
                e.isGender(),
                e.getPhoto(),
                e.getEmail(),
                e.getSalary(),
                e.getDeptId()  // ✅ đúng tên
            );
        } catch (Exception ex) {
            throw new RuntimeException(ex);
        }
    }

    @Override
    public void update(Employee e) {
        String sql = "UPDATE Employees SET "
                   + "Name = ?, Gender = ?, Photo = ?, Email = ?, Salary = ?, DeptId = ? "
                   + "WHERE Id = ?";
        try {
            JdbcUtil.executeUpdate(sql,
                e.getName(),
                e.isGender(),
                e.getPhoto(),
                e.getEmail(),
                e.getSalary(),
                e.getDeptId(), // ✅ đúng tên
                e.getId()
            );
        } catch (Exception ex) {
            throw new RuntimeException(ex);
        }
    }

    @Override
    public void deleteById(String id) {
        String sql = "DELETE FROM Employees WHERE Id = ?";
        try {
            JdbcUtil.executeUpdate(sql, id);
        } catch (Exception ex) {
            throw new RuntimeException(ex);
        }
    }
}
