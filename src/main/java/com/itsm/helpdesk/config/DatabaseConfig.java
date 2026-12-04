package com.itsm.helpdesk.config;

import java.io.IOException;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Properties;

/**
 * Gestión centralizada de conexiones JDBC hacia Microsoft SQL Server.
 * Lee los parámetros desde db.properties sin credenciales hardcodeadas.
 */
public class DatabaseConfig {
    private static final Properties props = new Properties();
    private static String jdbcUrl;

    static {
        try (InputStream in = java.nio.file.Files.newInputStream(java.nio.file.Path.of(System.getProperty("nexus.config", System.getProperty("user.home") + "/nexus-db.properties")))) {
            if (in == null) {
                throw new RuntimeException("No se encontró el archivo db.properties en el classpath.");
            }
            props.load(in);
            Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");

            String host = props.getProperty("db.host", "localhost").trim();
            String port = props.getProperty("db.port", "1433").trim();
            String dbName = props.getProperty("db.name", "itsm_helpdesk").trim();
            String encrypt = props.getProperty("db.encrypt", "true").trim();
            String trust = props.getProperty("db.trustServerCertificate", "false").trim();

            jdbcUrl = String.format(
                "jdbc:sqlserver://%s:%s;databaseName=%s;encrypt=%s;trustServerCertificate=%s;",
                host, port, dbName, encrypt, trust
            );
        } catch (IOException | ClassNotFoundException e) {
            throw new ExceptionInInitializerError("Error inicializando DatabaseConfig para SQL Server: " + e.getMessage());
        }
    }

    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(
            jdbcUrl,
            props.getProperty("db.user").trim(),
            props.getProperty("db.password").trim()
        );
    }

    public static String getDatabaseName() {
        return props.getProperty("db.name", "itsm_helpdesk");
    }
}
