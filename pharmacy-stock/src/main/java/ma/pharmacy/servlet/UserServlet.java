package ma.pharmacy.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import ma.pharmacy.model.User;
import ma.pharmacy.service.UserService;

import java.io.IOException;

@WebServlet("/users")
public class UserServlet extends HttpServlet {
    private final UserService service = new UserService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        User loggedUser = (User) req.getSession().getAttribute("loggedUser");
        if (loggedUser == null || !"ADMIN".equals(loggedUser.getRole())) {
            resp.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }
        String action = req.getParameter("action");
        try {
            if ("new".equals(action)) {
                req.getRequestDispatcher("/WEB-INF/views/user/form.jsp").forward(req, resp);
            } else if ("delete".equals(action)) {
                int id = Integer.parseInt(req.getParameter("id"));
                if (id != loggedUser.getId()) {
                    service.deleteUser(id);
                }
                resp.sendRedirect(req.getContextPath() + "/users");
            } else {
                req.setAttribute("users", service.getAllUsers());
                req.getRequestDispatcher("/WEB-INF/views/user/list.jsp").forward(req, resp);
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        User loggedUser = (User) req.getSession().getAttribute("loggedUser");
        if (loggedUser == null || !"ADMIN".equals(loggedUser.getRole())) {
            resp.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }
        String action = req.getParameter("action");
        try {
            if ("changePassword".equals(action)) {
                int id = Integer.parseInt(req.getParameter("id"));
                String newPassword = req.getParameter("newPassword");
                service.changePassword(id, newPassword);
            } else {
                User u = new User();
                u.setUsername(req.getParameter("username"));
                u.setPassword(req.getParameter("password"));
                u.setRole(req.getParameter("role"));
                service.addUser(u);
            }
            resp.sendRedirect(req.getContextPath() + "/users");
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
