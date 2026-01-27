// DAO thao tác với bảng Departments bằng 3 kiểu JDBC
package dao;

import java.sql.*;
import java.util.*;
import model.Department;


public class DepartmentDAO {

    // Statement
    public List<Department> selectAllUsingStatement() {
        List<Department> list = new ArrayList<>();
        try (ResultSet rs = JdbcUtil.executeQueryStatement("SELECT * FROM Departments")) {
            while (rs.next()) {
                list.add(new Department(
                    rs.getString("Id"),
                    rs.getString("Name"),
                    rs.getString("Description")
                ));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // PreparedStatement
    public Department selectByIdUsingPrepared(String id) {
        try (ResultSet rs = JdbcUtil.executeQueryPrepared("SELECT * FROM Departments WHERE Id=?", id)) {
            if (rs.next()) {
                return new Department(rs.getString("Id"), rs.getString("Name"), rs.getString("Description"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public int insertUsingPrepared(Department d) {
        try {
            return JdbcUtil.executeUpdatePrepared(
                "INSERT INTO Departments VALUES(?,?,?)",
                d.getId(), d.getName(), d.getDescription()
            );
        } catch (SQLException e) {
            e.printStackTrace();
            return -1;
        }
    }


    public int updateUsingPrepared(Department d) {
        try {
            return JdbcUtil.executeUpdatePrepared(
                "UPDATE Departments SET Name=?, Description=? WHERE Id=?",
                d.getName(), d.getDescription(), d.getId()
            );
        } catch (SQLException e) {
            e.printStackTrace();
            return -1;
        }
    }

    public int deleteUsingPrepared(String id) {
        try {
            return JdbcUtil.executeUpdatePrepared(
                "DELETE FROM Departments WHERE Id=?",
                id
            );
        } catch (SQLException e) {
            e.printStackTrace();
            return -1;
        }
    }


    // CallableStatement
    public List<Department> selectAllUsingCallable() {
        List<Department> list = new ArrayList<>();
        try (ResultSet rs = JdbcUtil.executeQueryCallable("{CALL spSelectAll}")) {
            while (rs.next()) {
                list.add(new Department(
                    rs.getString("Id"),
                    rs.getString("Name"),
                    rs.getString("Description")
                ));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public Department selectByIdUsingCallable(String id) {
        try (ResultSet rs = JdbcUtil.executeQueryCallable("{CALL spSelectById(?)}", id)) {
            if (rs.next()) {
                return new Department(rs.getString("Id"), rs.getString("Name"), rs.getString("Description"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public int insertUsingCallable(Department d) {
        try {
            return JdbcUtil.executeUpdateCallable(
                "{CALL spInsert(?,?,?)}",
                d.getId(), d.getName(), d.getDescription()
            );
        } catch (SQLException e) {
            e.printStackTrace();
            return -1;
        }
    }

    public int updateUsingCallable(Department d) {
        try {
            return JdbcUtil.executeUpdateCallable(
                "{CALL spUpdate(?,?,?)}",
                d.getId(), d.getName(), d.getDescription()
            );
        } catch (SQLException e) {
            e.printStackTrace();
            return -1;
        }
    }

    public int deleteUsingCallable(String id) {
        try {
            return JdbcUtil.executeUpdateCallable(
                "{CALL spDeleteById(?)}",
                id
            );
        } catch (SQLException e) {
            e.printStackTrace();
            return -1;
        }
    }

}