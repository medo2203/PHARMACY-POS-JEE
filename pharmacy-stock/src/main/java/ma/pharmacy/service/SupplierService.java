package ma.pharmacy.service;

import ma.pharmacy.dao.SupplierDAO;
import ma.pharmacy.model.Supplier;

import java.sql.SQLException;
import java.util.List;

public class SupplierService {
    private final SupplierDAO dao = new SupplierDAO();

    public List<Supplier> getAllSuppliers() throws SQLException {
        return dao.findAll();
    }

    public List<Supplier> searchSuppliers(String keyword) throws SQLException {
        return dao.searchByKeyword(keyword);
    }

    public Supplier getSupplierById(int id) throws SQLException {
        return dao.findById(id);
    }

    public void addSupplier(Supplier s) throws SQLException {
        dao.save(s);
    }

    public void updateSupplier(Supplier s) throws SQLException {
        dao.update(s);
    }

    public void deleteSupplier(int id) throws SQLException {
        dao.delete(id);
    }

    public int countSuppliers() throws SQLException {
        return dao.count();
    }
}
