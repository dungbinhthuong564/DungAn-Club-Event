package model.category;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import model.IDAO;
import utils.DbUtils;

public class CategoryDAO implements IDAO<CategoryDTO, String> {

    @Override
    public boolean add(CategoryDTO t) {
        if (t == null) return false;
        String sql = "INSERT INTO Category (categoryId, name) VALUES (?, ?)";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, t.getCategoryId());
            ps.setString(2, t.getName());
            return ps.executeUpdate() > 0;
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    @Override
    public boolean remove(CategoryDTO t) {
        if (t == null || t.getCategoryId() == null) return false;
        String sql = "DELETE FROM Category WHERE categoryId = ?";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, t.getCategoryId());
            return ps.executeUpdate() > 0;
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    @Override
    public boolean update(CategoryDTO t) {
        if (t == null || t.getCategoryId() == null) return false;
        String sql = "UPDATE Category SET name = ? WHERE categoryId = ?";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, t.getName());
            ps.setString(2, t.getCategoryId());
            return ps.executeUpdate() > 0;
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    @Override
    public ArrayList<CategoryDTO> listAll() {
        ArrayList<CategoryDTO> list = new ArrayList<>();
        String sql = "SELECT categoryId, name FROM Category";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(new CategoryDTO(
                        rs.getString("categoryId"),
                        rs.getString("name")
                ));
            }
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    @Override
    public CategoryDTO searchByID(String id) {
        if (id == null) return null;
        String sql = "SELECT categoryId, name FROM Category WHERE categoryId = ?";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new CategoryDTO(
                            rs.getString("categoryId"),
                            rs.getString("name")
                    );
                }
            }
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
}
