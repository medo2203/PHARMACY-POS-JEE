package ma.pharmacy.service;

import ma.pharmacy.dao.UserDAO;
import ma.pharmacy.model.User;

import java.sql.SQLException;
import java.util.List;

public class UserService {
    private final UserDAO dao = new UserDAO();

    public List<User> getAllUsers() throws SQLException {
        return dao.findAll();
    }

    public User getUserById(int id) throws SQLException {
        return dao.findById(id);
    }

    public void addUser(User u) throws SQLException {
        dao.save(u);
    }

    public void deleteUser(int id) throws SQLException {
        dao.delete(id);
    }

    public User authenticate(String username, String password) throws SQLException {
        User user = dao.findByUsername(username);
        if (user != null && user.getPassword().equals(UserDAO.sha256(password))) {
            return user;
        }
        return null;
    }

    public void changePassword(int userId, String newPassword) throws SQLException {
        dao.updatePassword(userId, newPassword);
    }
}
