package ma.pharmacy.dao;

import ma.pharmacy.model.Medicine;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class MedicineDAO {

    public List<Medicine> findAll() throws SQLException {
        List<Medicine> list = new ArrayList<>();
        String sql = "SELECT m.*, c.name AS category_name, s.name AS supplier_name " +
                "FROM medicines m " +
                "LEFT JOIN categories c ON m.category_id = c.id " +
                "LEFT JOIN suppliers s ON m.supplier_id = s.id";
        try (Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql);
                ResultSet rs = ps.executeQuery()) {
            while (rs.next())
                list.add(map(rs));
        }
        return list;
    }

    public List<Medicine> searchByKeyword(String keyword) throws SQLException {
        List<Medicine> list = new ArrayList<>();
        String sql = "SELECT m.*, c.name AS category_name, s.name AS supplier_name " +
                "FROM medicines m " +
                "LEFT JOIN categories c ON m.category_id = c.id " +
                "LEFT JOIN suppliers s ON m.supplier_id = s.id " +
                "WHERE m.name ILIKE ? OR m.description ILIKE ? OR c.name ILIKE ?";
        String like = "%" + keyword + "%";
        try (Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, like);
            ps.setString(2, like);
            ps.setString(3, like);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next())
                    list.add(map(rs));
            }
        }
        return list;
    }

    public List<Medicine> findLowStock() throws SQLException {
        List<Medicine> list = new ArrayList<>();
        String sql = "SELECT m.*, c.name AS category_name, s.name AS supplier_name " +
                "FROM medicines m " +
                "LEFT JOIN categories c ON m.category_id = c.id " +
                "LEFT JOIN suppliers s ON m.supplier_id = s.id " +
                "WHERE m.quantity <= m.min_stock";
        try (Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql);
                ResultSet rs = ps.executeQuery()) {
            while (rs.next())
                list.add(map(rs));
        }
        return list;
    }

    public Medicine findById(int id) throws SQLException {
        String sql = "SELECT m.*, c.name AS category_name, s.name AS supplier_name " +
                "FROM medicines m " +
                "LEFT JOIN categories c ON m.category_id = c.id " +
                "LEFT JOIN suppliers s ON m.supplier_id = s.id " +
                "WHERE m.id = ?";
        try (Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next())
                    return map(rs);
            }
        }
        return null;
    }

    public void save(Medicine m) throws SQLException {
        String sql = "INSERT INTO medicines (name, description, price, quantity, min_stock, expiry_date, category_id, supplier_id) "
                +
                "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, m.getName());
            ps.setString(2, m.getDescription());
            ps.setDouble(3, m.getPrice());
            ps.setInt(4, m.getQuantity());
            ps.setInt(5, m.getMinStock());
            ps.setDate(6, m.getExpiryDate() != null ? Date.valueOf(m.getExpiryDate()) : null);
            ps.setInt(7, m.getCategoryId());
            ps.setInt(8, m.getSupplierId());
            ps.executeUpdate();
        }
    }

    public void update(Medicine m) throws SQLException {
        String sql = "UPDATE medicines SET name=?, description=?, price=?, quantity=?, min_stock=?, expiry_date=?, category_id=?, supplier_id=? WHERE id=?";
        try (Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, m.getName());
            ps.setString(2, m.getDescription());
            ps.setDouble(3, m.getPrice());
            ps.setInt(4, m.getQuantity());
            ps.setInt(5, m.getMinStock());
            ps.setDate(6, m.getExpiryDate() != null ? Date.valueOf(m.getExpiryDate()) : null);
            ps.setInt(7, m.getCategoryId());
            ps.setInt(8, m.getSupplierId());
            ps.setInt(9, m.getId());
            ps.executeUpdate();
        }
    }

    public void delete(int id) throws SQLException {
        String sql = "DELETE FROM medicines WHERE id=?";
        try (Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }

    public int count() throws SQLException {
        String sql = "SELECT COUNT(*) FROM medicines";
        try (Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql);
                ResultSet rs = ps.executeQuery()) {
            if (rs.next())
                return rs.getInt(1);
        }
        return 0;
    }

    private Medicine map(ResultSet rs) throws SQLException {
        Medicine m = new Medicine();
        m.setId(rs.getInt("id"));
        m.setName(rs.getString("name"));
        m.setDescription(rs.getString("description"));
        m.setPrice(rs.getDouble("price"));
        m.setQuantity(rs.getInt("quantity"));
        m.setMinStock(rs.getInt("min_stock"));
        Date d = rs.getDate("expiry_date");
        m.setExpiryDate(d != null ? d.toLocalDate() : null);
        m.setCategoryId(rs.getInt("category_id"));
        m.setCategoryName(rs.getString("category_name"));
        m.setSupplierId(rs.getInt("supplier_id"));
        m.setSupplierName(rs.getString("supplier_name"));
        return m;
    }
}
