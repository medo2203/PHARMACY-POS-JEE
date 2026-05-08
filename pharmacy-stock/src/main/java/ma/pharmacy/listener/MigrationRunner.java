package ma.pharmacy.listener;

import jakarta.servlet.ServletContext;
import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;
import jakarta.servlet.annotation.WebListener;
import ma.pharmacy.dao.DBConnection;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.Enumeration;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 * Runs SQL migration files from /db/migrations/ on the classpath at startup.
 * Files must follow the naming convention: V{n}__{description}.sql
 * Migrations already applied are tracked in the schema_migrations table.
 */
@WebListener
public class MigrationRunner implements ServletContextListener {

    private static final Logger LOG = Logger.getLogger(MigrationRunner.class.getName());
    private static final String MIGRATIONS_PATH = "db/migrations/";
    private static final String MIGRATIONS_TABLE = "schema_migrations";

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        ServletContext ctx = sce.getServletContext();
        try (Connection con = DBConnection.getConnection()) {
            ensureMigrationsTable(con);
            List<String> pending = findPendingMigrations(con, ctx);
            if (pending.isEmpty()) {
                LOG.info("[MigrationRunner] Database is up to date.");
                return;
            }
            for (String fileName : pending) {
                runMigration(con, ctx, fileName);
            }
            LOG.info("[MigrationRunner] All migrations applied successfully.");
        } catch (Exception e) {
            LOG.log(Level.SEVERE, "[MigrationRunner] Migration failed", e);
            throw new RuntimeException("Database migration failed — application cannot start", e);
        }
    }

    // -------------------------------------------------------------------------

    private void ensureMigrationsTable(Connection con) throws SQLException {
        String sql = "CREATE TABLE IF NOT EXISTS " + MIGRATIONS_TABLE + " (" +
                "  version     VARCHAR(50) PRIMARY KEY," +
                "  filename    VARCHAR(255) NOT NULL," +
                "  applied_at  TIMESTAMPTZ NOT NULL DEFAULT NOW()" +
                ")";
        try (Statement st = con.createStatement()) {
            st.execute(sql);
        }
    }

    private List<String> findPendingMigrations(Connection con, ServletContext ctx) throws SQLException, IOException {
        // Collect applied versions from DB
        List<String> applied = new ArrayList<>();
        String query = "SELECT version FROM " + MIGRATIONS_TABLE;
        try (Statement st = con.createStatement(); ResultSet rs = st.executeQuery(query)) {
            while (rs.next())
                applied.add(rs.getString("version"));
        }

        // Collect all migration files from classpath
        List<String> allFiles = new ArrayList<>();
        Enumeration<URL> resources = Thread.currentThread().getContextClassLoader()
                .getResources(MIGRATIONS_PATH);
        while (resources.hasMoreElements()) {
            URL url = resources.nextElement();
            // list files in the directory
            try (InputStream dirStream = url.openStream();
                    BufferedReader reader = new BufferedReader(
                            new InputStreamReader(dirStream, StandardCharsets.UTF_8))) {
                String line;
                while ((line = reader.readLine()) != null) {
                    if (line.endsWith(".sql"))
                        allFiles.add(line.trim());
                }
            } catch (IOException ignored) {
                // directory listing not supported (e.g. inside a WAR); fall back to ctx
            }
        }

        // Fallback: scan via ServletContext for WAR deployment
        if (allFiles.isEmpty()) {
            java.util.Set<String> resourcePaths = ctx.getResourcePaths("/WEB-INF/classes/" + MIGRATIONS_PATH);
            if (resourcePaths != null) {
                for (String p : resourcePaths) {
                    if (p.endsWith(".sql")) {
                        allFiles.add(p.substring(p.lastIndexOf('/') + 1));
                    }
                }
            }
        }

        allFiles.sort(Comparator.naturalOrder());

        List<String> pending = new ArrayList<>();
        for (String f : allFiles) {
            String version = extractVersion(f);
            if (!applied.contains(version))
                pending.add(f);
        }
        return pending;
    }

    private void runMigration(Connection con, ServletContext ctx, String fileName) throws SQLException, IOException {
        LOG.info("[MigrationRunner] Applying migration: " + fileName);
        String sql = readSql(fileName);
        con.setAutoCommit(false);
        try (Statement st = con.createStatement()) {
            // Execute each statement separated by semicolons
            for (String stmt : sql.split(";")) {
                String trimmed = stmt.trim();
                if (!trimmed.isEmpty())
                    st.execute(trimmed);
            }
            String version = extractVersion(fileName);
            st.execute("INSERT INTO " + MIGRATIONS_TABLE + " (version, filename) VALUES ('" +
                    version.replace("'", "''") + "', '" + fileName.replace("'", "''") + "')");
            con.commit();
            LOG.info("[MigrationRunner] Applied: " + fileName);
        } catch (SQLException e) {
            con.rollback();
            throw e;
        } finally {
            con.setAutoCommit(true);
        }
    }

    private String readSql(String fileName) throws IOException {
        String path = MIGRATIONS_PATH + fileName;
        try (InputStream is = Thread.currentThread().getContextClassLoader().getResourceAsStream(path)) {
            if (is == null)
                throw new IOException("Migration file not found on classpath: " + path);
            return new String(is.readAllBytes(), StandardCharsets.UTF_8);
        }
    }

    /** Extracts the version prefix, e.g. "V1" from "V1__create_schema.sql" */
    private String extractVersion(String fileName) {
        int idx = fileName.indexOf("__");
        return idx > 0 ? fileName.substring(0, idx) : fileName.replace(".sql", "");
    }
}
