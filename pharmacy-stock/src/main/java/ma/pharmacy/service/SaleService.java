package ma.pharmacy.service;

import ma.pharmacy.dao.MedicineDAO;
import ma.pharmacy.dao.SaleDAO;
import ma.pharmacy.model.Medicine;
import ma.pharmacy.model.Sale;
import ma.pharmacy.model.SaleItem;

import java.math.BigDecimal;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class SaleService {
    private final SaleDAO saleDAO = new SaleDAO();
    private final MedicineDAO medicineDAO = new MedicineDAO();

    /**
     * Process a POS sale from parallel arrays of medicineIds and quantities.
     * Validates stock availability before committing.
     * Returns the completed Sale (with receipt data).
     */
    public Sale processSale(int[] medicineIds, int[] quantities, int cashierId) throws SQLException {
        if (medicineIds == null || medicineIds.length == 0) {
            throw new IllegalArgumentException("Cart is empty.");
        }

        List<SaleItem> items = new ArrayList<>();
        BigDecimal total = BigDecimal.ZERO;

        for (int i = 0; i < medicineIds.length; i++) {
            Medicine m = medicineDAO.findById(medicineIds[i]);
            if (m == null)
                throw new IllegalArgumentException("Medicine not found: ID " + medicineIds[i]);
            int qty = quantities[i];
            if (qty <= 0)
                throw new IllegalArgumentException("Invalid quantity for: " + m.getName());
            if (m.getQuantity() < qty) {
                throw new IllegalArgumentException("Insufficient stock for: " + m.getName() +
                        " (available: " + m.getQuantity() + ")");
            }
            BigDecimal unitPrice = BigDecimal.valueOf(m.getPrice());
            BigDecimal lineTotal = unitPrice.multiply(BigDecimal.valueOf(qty));

            SaleItem item = new SaleItem();
            item.setMedicineId(m.getId());
            item.setMedicineName(m.getName());
            item.setQuantity(qty);
            item.setUnitPrice(unitPrice);
            item.setLineTotal(lineTotal);
            items.add(item);
            total = total.add(lineTotal);
        }

        Sale sale = new Sale();
        sale.setCashierId(cashierId);
        sale.setTotalAmount(total);
        sale.setItems(items);

        int saleId = saleDAO.createSale(sale);
        return saleDAO.findById(saleId);
    }

    public List<Sale> getAllSales() throws SQLException {
        return saleDAO.findAll();
    }

    public Sale getSaleById(int id) throws SQLException {
        return saleDAO.findById(id);
    }
}
