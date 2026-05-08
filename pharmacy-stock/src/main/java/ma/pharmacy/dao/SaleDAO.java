package ma.pharmacy.dao;

import ma.pharmacy.model.Sale;
import ma.pharmacy.model.SaleItem;

import java.math.BigDecimal;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class SaleDAO {

    /**
     * Persists a sale and its items inside a single transaction.
     * Also decrements stock for each item.
     * Returns the generated sale ID.
     */
    public int createSale(Sale sale) throws SQLException {
        Connection con = DBConnection.getConnection();
        try {
            con.setAutoCommit(false);

            // 1. Insert sale header
            String saleSql = "INSERT INTO sales (total_amount, cashier_id) VALUES (?, ?) RETURNING id";
            int saleId;
            try (PreparedStatement ps = con.prepareStatement(saleSql)) {
                ps.setBigDecimal(1, sale.getTotalAmount());
                ps.setInt(2, sale.getCashierId());
                try (ResultSet rs = ps.executeQuery()) {
                    rs.next();
                    saleId = rs.getInt(1);
                }
            }

            // 2. Insert each line item + deduct stock
            String itemSql = "INSERT INTO sale_items (sale_id, medicine_id, medicine_name, quantity, unit_price, line_total) VALUES (?, ?, ?, ?, ?, ?)";
            String stockSql = "UPDATE medicines SET quantity = quantity - ? WHERE id = ? AND quantity >= ?";
            try (PreparedStatement itemPs = con.prepareStatement(itemSql);
                    PreparedStatement stockPs = con.prepareStatement(stockSql)) {
                for (SaleItem item : sale.getItems()) {
                    // deduct stock (fail if insufficient)
                    stockPs.setInt(1, item.getQuantity());
                    stockPs.setInt(2, item.getMedicineId());
                    stockPs.setInt(3, item.getQuantity());
                    int updated = stockPs.executeUpdate();
                    if (updated == 0) {
                        throw new SQLException("Insufficient stock for: " + item.getMedicineName());
                    }
                    stockPs.clearParameters();

                    // insert movement record
                    itemPs.setInt(1, saleId);
                    itemPs.setInt(2, item.getMedicineId());
                    itemPs.setString(3, item.getMedicineName());
                    itemPs.setInt(4, item.getQuantity());
                    itemPs.setBigDecimal(5, item.getUnitPrice());
                    itemPs.setBigDecimal(6, item.getLineTotal());
                    itemPs.addBatch();
                    itemPs.clearParameters();
                }
                itemPs.executeBatch();
            }

            // 3. Record OUT movements
            String movSql = "INSERT INTO stock_movements (medicine_id, type, quantity, note, user_id) VALUES (?, 'OUT', ?, ?, ?)";
            try (PreparedStatement ps = con.prepareStatement(movSql)) {
                for (SaleItem item : sale.getItems()) {
                    ps.setInt(1, item.getMedicineId());
                    ps.setInt(2, item.getQuantity());
                    ps.setString(3, "POS Sale #" + saleId);
                    ps.setInt(4, sale.getCashierId());
                    ps.addBatch();
                    ps.clearParameters();
                }
                ps.executeBatch();
            }

            con.commit();
            return saleId;
        } catch (SQLException e) {
            con.rollback();
            throw e;
        } finally {
            con.setAutoCommit(true);
        }
    }

    public Sale findById(int id) throws SQLException {
        String sql = "SELECT s.*, u.username AS cashier_name FROM sales s " +
                "LEFT JOIN users u ON s.cashier_id = u.id WHERE s.id = ?";
        try (Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Sale sale = mapSale(rs);
                    sale.setItems(findItemsBySaleId(con, id));
                    return sale;
                }
            }
        }
        return null;
    }

    public List<Sale> findAll() throws SQLException {
        List<Sale> list = new ArrayList<>();
        String sql = "SELECT s.*, u.username AS cashier_name FROM sales s " +
                "LEFT JOIN users u ON s.cashier_id = u.id ORDER BY s.sold_at DESC";
        try (Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql);
                ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(mapSale(rs));
            }
        }
        return list;
    }

    private List<SaleItem> findItemsBySaleId(Connection con, int saleId) throws SQLException {
        List<SaleItem> items = new ArrayList<>();
        String sql = "SELECT * FROM sale_items WHERE sale_id = ?";
        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, saleId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    SaleItem item = new SaleItem();
                    item.setId(rs.getInt("id"));
                    item.setSaleId(rs.getInt("sale_id"));
                    item.setMedicineId(rs.getInt("medicine_id"));
                    item.setMedicineName(rs.getString("medicine_name"));
                    item.setQuantity(rs.getInt("quantity"));
                    item.setUnitPrice(rs.getBigDecimal("unit_price"));
                    item.setLineTotal(rs.getBigDecimal("line_total"));
                    items.add(item);
                }
            }
        }
        return items;
    }

    private Sale mapSale(ResultSet rs) throws SQLException {
        Sale sale = new Sale();
        sale.setId(rs.getInt("id"));
        sale.setTotalAmount(rs.getBigDecimal("total_amount"));
        sale.setCashierId(rs.getInt("cashier_id"));
        sale.setCashierName(rs.getString("cashier_name"));
        sale.setSoldAt(rs.getTimestamp("sold_at"));
        return sale;
    }
}
