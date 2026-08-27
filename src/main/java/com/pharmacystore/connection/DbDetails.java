package com.pharmacystore.connection;

public interface DbDetails {
	String CONSTR = "jdbc:mysql://localhost:3306/pharmacystoredb?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
	String USERNAME = "root";
	String PASSWORD = "root";
	String DBDRIVER = "com.mysql.cj.jdbc.Driver";
}
