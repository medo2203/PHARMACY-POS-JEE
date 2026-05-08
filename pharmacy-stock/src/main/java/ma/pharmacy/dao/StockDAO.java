package ma.pharmacy.dao;

import ma.pharmacy.model.StockMovement;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class StockDAO {

    public List<StockMovement> findAll() throws SQLException {
        List<StockMovement> list = new ArrayList<>();
        String sql = "SELECT sm.*, m.name AS medicine_name, u.username " +
                "FROM stock_movements sm " +
                "LEFT JOIN medicines m ON sm.medicine_id = m.id " +
                "LEFT JOIN users u ON sm.user_id = u.id " +
                "ORDER BY sm.moved_at DESC";
        try (Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql);
                ResultSet rs = ps.executeQuery()) {
            while (rs.next())
                list.add(map(rs));
        }
        return list;
    }

    public List<StockMovement> findByMedicine(int medicineId) throws SQLException {
        List<StockMovement> list = new ArrayList<>();
        String sql = "SELECT sm.*, m.name AS medicine_name, u.username " +
                "FROM stock_movements sm " +
                "LEFT JOIN medicines m ON sm.medicine_id = m.id " +
                "LEFT JOIN users u ON sm.user_id = u.id " +
                "WHERE sm.medicine_id = ? ORDER BY sm.moved_at DESC";
        try (Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, medicineId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next())
                    list.add(map(rs));
            }
        }
        return list;
    }

    public void addMovement(StockMovement sm) throws SQLException {
        Connection con = DBConnection.getConnection();
        try {
            con.setAutoCommit(false);
            String insertSql = "INSERT INTO stock_movements (medicine_id, type, quantity, note, user_id) VALUES (?, ?, ?, ?, ?)";
            try (PreparedStatement ps = con.prepareStatement(insertSql)) {
                ps.setInt(1, sm.getMedicineId());
                ps.setString(2, sm.getType());
                ps.setInt(3, sm.getQuantity());
                ps.setString(4, sm.getNote());
                ps.setInt(5, sm.getUserId());
                ps.executeUpdate();
            }
            String updateSql;
            if ("IN".equals(sm.getType())) {
                updateSql = "UPDATE medicines SET quantity = quantity + ? WHERE id = ?";
            } else {
                updateSql = "UPDATE medicines SET quantity = quantity - ? WHERE id = ?";
            }
            try (PreparedStatement ps = con.prepareStatement(updateSql)) {
                ps.setInt(1, sm.getQuantity());
                ps.setInt(2, sm.getMedicineId());
                ps.executeUpdate();
            }
            con.commit();
        } catch (SQLException e) {
            con.rollback();
            throw e;
        } finally {
            con.setAutoCommit(true);
        }
    }

    public int getTotalIn(int medicineId) throws SQLException {
        String sql = "SELECT COALESCE(SUM(quantity), 0) FROM stock_movements WHERE medicine_id = ? AND type = 'IN'";
        try (Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, medicineId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next())
                    return rs.getInt(1);
            }
        }
        return 0;
    }

    public int getTotalOut(int medicineId) throws SQLException {
        String sql = "SELECT COALESCE(SUM(quantity), 0) FROM stock_movements WHERE medicine_id = ? AND type = 'OUT'";
        try (Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, medicineId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next())
                    return rs.getInt(1);
            }
        }
        return 0;
    }

    private StockMovement map(ResultSet rs) throws SQLException {
        StockMovement sm = new StockMovement();
        sm.setId(rs.getInt("id"));
        sm.setMedicineId(rs.getInt("medicine_id"));
        sm.setMedicineName(rs.getString("medicine_name"));
        sm.setType(rs.getString("type"));
        sm.setQuantity(rs.getInt("quantity"));
        sm.setNote(rs.getString("note"));
        sm.setMovedAt(rs.getTimestamp("moved_at"));
        sm.setUserId(rs.getInt("user_id"));
        sm.setUsername(rs.getString("username"));
        return sm;
    }
}
