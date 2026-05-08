package ma.pharmacy.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import ma.pharmacy.model.Sale;
import ma.pharmacy.model.User;
import ma.pharmacy.service.MedicineService;
import ma.pharmacy.service.SaleService;

import java.io.IOException;

@WebServlet("/pos")
public class PosServlet extends HttpServlet {
    private final MedicineService medicineService = new MedicineService();
    private final SaleService saleService = new SaleService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        try {
            if ("receipt".equals(action)) {
                int saleId = Integer.parseInt(req.getParameter("saleId"));
                Sale sale = saleService.getSaleById(saleId);
                req.setAttribute("sale", sale);
                req.getRequestDispatcher("/WEB-INF/views/pos/receipt.jsp").forward(req, resp);
            } else if ("history".equals(action)) {
                req.setAttribute("sales", saleService.getAllSales());
                req.getRequestDispatcher("/WEB-INF/views/pos/history.jsp").forward(req, resp);
            } else {
                req.setAttribute("medicines", medicineService.getAllMedicines());
                req.getRequestDispatcher("/WEB-INF/views/pos/index.jsp").forward(req, resp);
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        User loggedUser = (User) req.getSession().getAttribute("loggedUser");
        int cashierId = loggedUser != null ? loggedUser.getId() : 0;

        String[] medicineIdParams = req.getParameterValues("medicineId");
        String[] quantityParams = req.getParameterValues("quantity");

        try {
            if (medicineIdParams == null || medicineIdParams.length == 0) {
                req.setAttribute("error", "Cart is empty. Please add items before checking out.");
                req.setAttribute("medicines", medicineService.getAllMedicines());
                req.getRequestDispatcher("/WEB-INF/views/pos/index.jsp").forward(req, resp);
                return;
            }

            int[] medicineIds = new int[medicineIdParams.length];
            int[] quantities = new int[quantityParams.length];
            for (int i = 0; i < medicineIdParams.length; i++) {
                medicineIds[i] = Integer.parseInt(medicineIdParams[i]);
                quantities[i] = Integer.parseInt(quantityParams[i]);
            }

            Sale sale = saleService.processSale(medicineIds, quantities, cashierId);
            resp.sendRedirect(req.getContextPath() + "/pos?action=receipt&saleId=" + sale.getId());

        } catch (IllegalArgumentException e) {
            req.setAttribute("error", e.getMessage());
            try {
                req.setAttribute("medicines", medicineService.getAllMedicines());
            } catch (Exception ignored) {
            }
            req.getRequestDispatcher("/WEB-INF/views/pos/index.jsp").forward(req, resp);
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
