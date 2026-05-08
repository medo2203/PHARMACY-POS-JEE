package ma.pharmacy.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import ma.pharmacy.service.MedicineService;
import ma.pharmacy.service.StockService;
import ma.pharmacy.service.SupplierService;

import java.io.IOException;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {
    private final MedicineService medicineService = new MedicineService();
    private final SupplierService supplierService = new SupplierService();
    private final StockService stockService = new StockService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            req.setAttribute("totalMedicines", medicineService.countMedicines());
            req.setAttribute("totalSuppliers", supplierService.countSuppliers());
            req.setAttribute("lowStockList", stockService.getLowStockAlerts());
            req.setAttribute("expiringList", stockService.getExpiringMedicines(30));
            req.getRequestDispatcher("/WEB-INF/views/dashboard/index.jsp").forward(req, resp);
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
