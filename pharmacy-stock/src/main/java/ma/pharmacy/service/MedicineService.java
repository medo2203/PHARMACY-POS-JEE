package ma.pharmacy.service;

import ma.pharmacy.dao.MedicineDAO;
import ma.pharmacy.model.Medicine;

import java.sql.SQLException;
import java.util.List;

public class MedicineService {
    private final MedicineDAO dao = new MedicineDAO();

    public List<Medicine> getAllMedicines() throws SQLException {
        return dao.findAll();
    }

    public List<Medicine> searchMedicines(String keyword) throws SQLException {
        return dao.searchByKeyword(keyword);
    }

    public Medicine getMedicineById(int id) throws SQLException {
        return dao.findById(id);
    }

    public void addMedicine(Medicine m) throws SQLException {
        dao.save(m);
    }

    public void updateMedicine(Medicine m) throws SQLException {
        dao.update(m);
    }

    public void deleteMedicine(int id) throws SQLException {
        dao.delete(id);
    }

    public int countMedicines() throws SQLException {
        return dao.count();
    }
}
