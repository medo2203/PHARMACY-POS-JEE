package ma.pharmacy.model;

import java.sql.Timestamp;

public class StockMovement {
    private int id;
    private int medicineId;
    private String medicineName;
    private String type;
    private int quantity;
    private String note;
    private Timestamp movedAt;
    private int userId;
    private String username;

    public StockMovement() {
    }

    public StockMovement(int id, int medicineId, String medicineName, String type,
            int quantity, String note, Timestamp movedAt, int userId, String username) {
        this.id = id;
        this.medicineId = medicineId;
        this.medicineName = medicineName;
        this.type = type;
        this.quantity = quantity;
        this.note = note;
        this.movedAt = movedAt;
        this.userId = userId;
        this.username = username;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getMedicineId() {
        return medicineId;
    }

    public void setMedicineId(int medicineId) {
        this.medicineId = medicineId;
    }

    public String getMedicineName() {
        return medicineName;
    }

    public void setMedicineName(String medicineName) {
        this.medicineName = medicineName;
    }

    public String getType() {
        return type;
    }

    public void setType(String type) {
        this.type = type;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    public String getNote() {
        return note;
    }

    public void setNote(String note) {
        this.note = note;
    }

    public Timestamp getMovedAt() {
        return movedAt;
    }

    public void setMovedAt(Timestamp movedAt) {
        this.movedAt = movedAt;
    }

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }
}
