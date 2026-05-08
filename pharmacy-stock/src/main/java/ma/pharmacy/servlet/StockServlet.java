package ma.pharmacy.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import ma.pharmacy.model.User;
import ma.pharmacy.service.MedicineService;
import ma.pharmacy.service.StockService;

import java.io.IOException;

@WebServlet("/stock")
public class StockServlet extends HttpServlet {
    private final StockService stockService = new StockService();
    private final MedicineService medicineService = new MedicineService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        try {
            if ("history".equals(action)) {
                String midStr = req.getParameter("medicineId");
                if (midStr != null && !midStr.isBlank()) {
                    int mid = Integer.parseInt(midStr);
                    req.setAttribute("movements", stockService.getMovementsByMedicine(mid));
                    req.setAttribute("selectedMedicineId", mid);
                } else {
                    req.setAttribute("movements", stockService.getAllMovements());
                }
                req.setAttribute("medicines", medicineService.getAllMedicines());
                req.getRequestDispatcher("/WEB-INF/views/stock/movement.jsp").forward(req, resp);
            } else {
                req.setAttribute("medicines", medicineService.getAllMedicines());
                req.getRequestDispatcher("/WEB-INF/views/stock/list.jsp").forward(req, resp);
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        User loggedUser = (User) req.getSession().getAttribute("loggedUser");
        int userId = loggedUser != null ? loggedUser.getId() : 0;
        try {
            int medicineId = Integer.parseInt(req.getParameter("medicineId"));
            int quantity = Integer.parseInt(req.getParameter("quantity"));
            String note = req.getParameter("note");

            if ("in".equals(action)) {
                stockService.addStockIn(medicineId, quantity, note, userId);
            } else if ("out".equals(action)) {
                stockService.addStockOut(medicineId, quantity, note, userId);
            }
            resp.sendRedirect(req.getContextPath() + "/stock?action=history");
        } catch (IllegalArgumentException e) {
            try {
                req.setAttribute("error", e.getMessage());
                req.setAttribute("medicines", medicineService.getAllMedicines());
                req.setAttribute("movements", stockService.getAllMovements());
                req.getRequestDispatcher("/WEB-INF/views/stock/movement.jsp").forward(req, resp);
            } catch (Exception inner) {
                throw new ServletException(inner);
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
