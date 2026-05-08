package ma.pharmacy.service;

import ma.pharmacy.dao.MedicineDAO;
import ma.pharmacy.dao.StockDAO;
import ma.pharmacy.model.Medicine;
import ma.pharmacy.model.StockMovement;

import java.sql.SQLException;
import java.time.LocalDate;
import java.util.List;
import java.util.stream.Collectors;

public class StockService {
    private final StockDAO stockDAO = new StockDAO();
    private final MedicineDAO medicineDAO = new MedicineDAO();

    public List<StockMovement> getAllMovements() throws SQLException {
        return stockDAO.findAll();
    }

    public List<StockMovement> getMovementsByMedicine(int medicineId) throws SQLException {
        return stockDAO.findByMedicine(medicineId);
    }

    public List<Medicine> getLowStockAlerts() throws SQLException {
        return medicineDAO.findLowStock();
    }

    public List<Medicine> getExpiringMedicines(int daysAhead) throws SQLException {
        LocalDate cutoff = LocalDate.now().plusDays(daysAhead);
        return medicineDAO.findAll().stream()
                .filter(m -> m.getExpiryDate() != null && !m.getExpiryDate().isAfter(cutoff))
                .collect(Collectors.toList());
    }

    public void addStockIn(int medicineId, int qty, String note, int userId) throws SQLException {
        StockMovement sm = new StockMovement();
        sm.setMedicineId(medicineId);
        sm.setType("IN");
        sm.setQuantity(qty);
        sm.setNote(note);
        sm.setUserId(userId);
        stockDAO.addMovement(sm);
    }

    public void addStockOut(int medicineId, int qty, String note, int userId) throws SQLException {
        Medicine medicine = medicineDAO.findById(medicineId);
        if (medicine == null || medicine.getQuantity() < qty) {
            throw new IllegalArgumentException("Insufficient stock for medicine ID " + medicineId);
        }
        StockMovement sm = new StockMovement();
        sm.setMedicineId(medicineId);
        sm.setType("OUT");
        sm.setQuantity(qty);
        sm.setNote(note);
        sm.setUserId(userId);
        stockDAO.addMovement(sm);
    }
}
