package model;

public class Employee {
    private String id;
    private String name;
    private boolean gender;
    private String photo;
    private String email;
    private double salary;
    private String deptId;
    private String departmentName; // dùng khi join với bảng Departments

    // Getter và Setter cho id
    public String getId() {
        return id;
    }
    public void setId(String id) {
        this.id = id;
    }

    // Getter và Setter cho name
    public String getName() {
        return name;
    }
    public void setName(String name) {
        this.name = name;
    }

    // Getter và Setter cho gender
    public boolean isGender() {
        return gender;
    }
    public void setGender(boolean gender) {
        this.gender = gender;
    }

    // Getter và Setter cho photo
    public String getPhoto() {
        return photo;
    }
    public void setPhoto(String photo) {
        this.photo = photo;
    }

    // Getter và Setter cho email
    public String getEmail() {
        return email;
    }
    public void setEmail(String email) {
        this.email = email;
    }

    // Getter và Setter cho salary
    public double getSalary() {
        return salary;
    }
    public void setSalary(double salary) {
        this.salary = salary;
    }

    // Getter và Setter cho departmentId
    public String getDeptId() { return deptId; }
    public void setDeptId(String deptId) { this.deptId = deptId; }


    // Getter và Setter cho departmentName
    public String getDepartmentName() {
        return departmentName;
    }
    public void setDepartmentName(String departmentName) {
        this.departmentName = departmentName;
    }
}