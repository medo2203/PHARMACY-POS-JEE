package ma.pharmacy.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import ma.pharmacy.model.Supplier;
import ma.pharmacy.service.SupplierService;

import java.io.IOException;

@WebServlet("/suppliers")
public class SupplierServlet extends HttpServlet {
    private final SupplierService service = new SupplierService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        try {
            if ("new".equals(action)) {
                req.getRequestDispatcher("/WEB-INF/views/supplier/form.jsp").forward(req, resp);
            } else if ("edit".equals(action)) {
                int id = Integer.parseInt(req.getParameter("id"));
                req.setAttribute("supplier", service.getSupplierById(id));
                req.getRequestDispatcher("/WEB-INF/views/supplier/form.jsp").forward(req, resp);
            } else if ("delete".equals(action)) {
                int id = Integer.parseInt(req.getParameter("id"));
                service.deleteSupplier(id);
                resp.sendRedirect(req.getContextPath() + "/suppliers");
            } else {
                String q = req.getParameter("q");
                if (q != null && !q.isBlank()) {
                    req.setAttribute("suppliers", service.searchSuppliers(q));
                    req.setAttribute("q", q);
                } else {
                    req.setAttribute("suppliers", service.getAllSuppliers());
                }
                req.getRequestDispatcher("/WEB-INF/views/supplier/list.jsp").forward(req, resp);
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        try {
            Supplier s = new Supplier();
            s.setName(req.getParameter("name"));
            s.setPhone(req.getParameter("phone"));
            s.setEmail(req.getParameter("email"));
            s.setAddress(req.getParameter("address"));

            if ("update".equals(action)) {
                s.setId(Integer.parseInt(req.getParameter("id")));
                service.updateSupplier(s);
            } else {
                service.addSupplier(s);
            }
            resp.sendRedirect(req.getContextPath() + "/suppliers");
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
