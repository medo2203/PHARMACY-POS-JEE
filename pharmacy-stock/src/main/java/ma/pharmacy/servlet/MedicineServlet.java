package ma.pharmacy.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import ma.pharmacy.dao.CategoryDAO;
import ma.pharmacy.dao.SupplierDAO;
import ma.pharmacy.model.Medicine;
import ma.pharmacy.service.MedicineService;

import java.io.IOException;
import java.time.LocalDate;

@WebServlet("/medicines")
public class MedicineServlet extends HttpServlet {
    private final MedicineService service = new MedicineService();
    private final CategoryDAO categoryDAO = new CategoryDAO();
    private final SupplierDAO supplierDAO = new SupplierDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        try {
            if ("new".equals(action)) {
                req.setAttribute("categories", categoryDAO.findAll());
                req.setAttribute("suppliers", supplierDAO.findAll());
                req.getRequestDispatcher("/WEB-INF/views/medicine/form.jsp").forward(req, resp);
            } else if ("edit".equals(action)) {
                int id = Integer.parseInt(req.getParameter("id"));
                req.setAttribute("medicine", service.getMedicineById(id));
                req.setAttribute("categories", categoryDAO.findAll());
                req.setAttribute("suppliers", supplierDAO.findAll());
                req.getRequestDispatcher("/WEB-INF/views/medicine/form.jsp").forward(req, resp);
            } else if ("delete".equals(action)) {
                int id = Integer.parseInt(req.getParameter("id"));
                service.deleteMedicine(id);
                resp.sendRedirect(req.getContextPath() + "/medicines");
            } else {
                String q = req.getParameter("q");
                if (q != null && !q.isBlank()) {
                    req.setAttribute("medicines", service.searchMedicines(q));
                    req.setAttribute("q", q);
                } else {
                    req.setAttribute("medicines", service.getAllMedicines());
                }
                req.getRequestDispatcher("/WEB-INF/views/medicine/list.jsp").forward(req, resp);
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
            Medicine m = new Medicine();
            m.setName(req.getParameter("name"));
            m.setDescription(req.getParameter("description"));
            m.setPrice(Double.parseDouble(req.getParameter("price")));
            m.setQuantity(Integer.parseInt(req.getParameter("quantity")));
            m.setMinStock(Integer.parseInt(req.getParameter("minStock")));
            String expiry = req.getParameter("expiryDate");
            m.setExpiryDate(expiry != null && !expiry.isBlank() ? LocalDate.parse(expiry) : null);
            m.setCategoryId(Integer.parseInt(req.getParameter("categoryId")));
            m.setSupplierId(Integer.parseInt(req.getParameter("supplierId")));

            if ("update".equals(action)) {
                m.setId(Integer.parseInt(req.getParameter("id")));
                service.updateMedicine(m);
            } else {
                service.addMedicine(m);
            }
            resp.sendRedirect(req.getContextPath() + "/medicines");
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
