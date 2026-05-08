package ma.pharmacy.filter;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import ma.pharmacy.model.User;

import java.io.IOException;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.logging.FileHandler;
import java.util.logging.Formatter;
import java.util.logging.LogRecord;
import java.util.logging.Logger;

@WebFilter("/*")
public class LoggerFilter implements Filter {
    private static final Logger LOGGER = Logger.getLogger("PharmacyApp");
    private static final DateTimeFormatter FORMATTER = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");

    @Override
    public void init(FilterConfig config) throws ServletException {
        try {
            String appDir = System.getProperty("app.env.dir", System.getProperty("java.io.tmpdir"));
            java.io.File logsDir = new java.io.File(appDir, "logs");
            logsDir.mkdirs();
            FileHandler handler = new FileHandler(logsDir.getAbsolutePath() + "/pharmacy_app.log", true);
            handler.setFormatter(new Formatter() {
                @Override
                public String format(LogRecord record) {
                    return record.getMessage() + System.lineSeparator();
                }
            });
            LOGGER.addHandler(handler);
            LOGGER.setUseParentHandlers(false);
        } catch (IOException e) {
            throw new ServletException("Failed to initialize LoggerFilter", e);
        }
    }

    @Override
    public void doFilter(ServletRequest req, ServletResponse res, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest request = (HttpServletRequest) req;
        User user = null;
        if (request.getSession(false) != null) {
            user = (User) request.getSession(false).getAttribute("loggedUser");
        }
        String username = user != null ? user.getUsername() : "anonymous";
        String method = request.getMethod();
        String uri = request.getRequestURI();
        String ip = request.getRemoteAddr();
        String timestamp = LocalDateTime.now().format(FORMATTER);
        LOGGER.info("[" + timestamp + "] USER=" + username + " | ACTION=" + method + " | URL=" + uri + " | IP=" + ip);
        chain.doFilter(req, res);
    }
}
