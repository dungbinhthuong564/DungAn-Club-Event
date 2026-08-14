/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package utils;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/**
 *
 * @author Computing Fundamental - HCM Campus
 */
public class DbUtils {
//    Do not change this code
    private static final String DB_NAME = "ClubEventDB";
    private static final String DB_USER_NAME = "SA";
    private static final String DB_PASSWORD = "12345";

    public static Connection getConnection() 
            throws ClassNotFoundException, SQLException {
        Connection conn = null;
        Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
        
        // Đọc cấu hình từ biến môi trường, nếu không có sẽ dùng cấu hình mặc định (localhost)
        String host = System.getenv("DB_HOST");
        if (host == null || host.trim().isEmpty()) {
            host = "localhost";
        }
        
        String username = System.getenv("DB_USER");
        if (username == null || username.trim().isEmpty()) {
            username = DB_USER_NAME;
        }
        
        String password = System.getenv("DB_PASSWORD");
        if (password == null || password.trim().isEmpty()) {
            password = DB_PASSWORD;
        }
        
        String url = "jdbc:sqlserver://" + host + ":1433;databaseName=" + DB_NAME;
        conn = DriverManager.getConnection(url, username, password);
        return conn;
    }
}

