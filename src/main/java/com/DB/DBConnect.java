package com.DB;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnect {

	private  static Connection conn;
	public static Connection getConn() {
		 try{
	   		 Class.forName("com.mysql.jdbc.Driver");
	   		 conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/E_book_App","root","suneel");
			 }
			 catch(Exception e){
	   		 e.printStackTrace();
	   	     }
		return conn;
		
	}
}
