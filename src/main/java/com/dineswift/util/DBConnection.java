package com.dineswift.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;


// JDBC section
public class DBConnection {
	private static final String URL = "jdbc:mysql://root:xKkVhpxXDUcipWeNXWpEGlexJuIFcATj@gondola.proxy.rlwy.net:56692/railway"; 
    private static final String USER = "root";     
    private static final String PASSWORD = "1507"; 
    private static final String DRIVER = "com.mysql.cj.jdbc.Driver";

    public static Connection getConnection() throws SQLException {
        try {
            Class.forName(DRIVER); 
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }
        Connection con = DriverManager.getConnection(URL, USER, PASSWORD);
        con.setAutoCommit(true); 
        return con;
    }

}

