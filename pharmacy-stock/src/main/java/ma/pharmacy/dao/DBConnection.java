package ma.pharmacy.dao;

import io.github.cdimascio.dotenv.Dotenv;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    private static final Dotenv dotenv = Dotenv.configure()
            .directory(System.getProperty("app.env.dir", System.getProperty("user.dir")))
            .ignoreIfMissing()
            .load();

    private static String env(String key, String fallback) {
        String val = dotenv.get(key, null);
        return val != null ? val : System.getenv().getOrDefault(key, fallback);
    }

    private static String buildUrl() {
        String host = env("DB_HOST", "localhost");
        String port = env("DB_PORT", "5432");
        String name = env("DB_NAME", "pharmacy_db");
        return "jdbc:postgresql://" + host + ":" + port + "/" + name;
    }

    private static Connection connection;

    private DBConnection() {
    }

    public static Connection getConnection() throws SQLException {
        if (connection == null || connection.isClosed()) {
            try {
                Class.forName("org.postgresql.Driver");
            } catch (ClassNotFoundException e) {
                throw new SQLException("PostgreSQL JDBC driver not found", e);
            }
            connection = DriverManager.getConnection(
                    buildUrl(),
                    env("DB_USER", "postgres"),
                    env("DB_PASSWORD", ""));
        }
        return connection;
    }
}
