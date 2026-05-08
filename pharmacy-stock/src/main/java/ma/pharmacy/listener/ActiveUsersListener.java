package ma.pharmacy.listener;

import jakarta.servlet.annotation.WebListener;
import jakarta.servlet.http.HttpSessionEvent;
import jakarta.servlet.http.HttpSessionListener;

@WebListener
public class ActiveUsersListener implements HttpSessionListener {
    private static int activeUsers = 0;

    @Override
    public void sessionCreated(HttpSessionEvent e) {
        activeUsers++;
        e.getSession().getServletContext().setAttribute("activeUsers", activeUsers);
    }

    @Override
    public void sessionDestroyed(HttpSessionEvent e) {
        activeUsers--;
        e.getSession().getServletContext().setAttribute("activeUsers", activeUsers);
    }

    public static int getActiveUsers() {
        return activeUsers;
    }
}
