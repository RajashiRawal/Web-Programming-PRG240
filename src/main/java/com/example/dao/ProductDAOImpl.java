package com.example.dao;

import com.example.model.Product;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

@Repository
public class ProductDAOImpl implements ProductDAO {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    @Autowired
    public void init() {
        jdbcTemplate.execute(
            "CREATE TABLE IF NOT EXISTS products (" +
            "id BIGINT AUTO_INCREMENT PRIMARY KEY, " +
            "name VARCHAR(255) NOT NULL, " +
            "subtitle VARCHAR(255), " +
            "price DOUBLE NOT NULL, " +
            "image_url VARCHAR(500), " +
            "link VARCHAR(255))"
        );
    }

    @Override
    public void save(Product product) {
        jdbcTemplate.update(
            "INSERT INTO products (name, subtitle, price, image_url, link) VALUES (?, ?, ?, ?, ?)",
            product.getName(), product.getSubtitle(), product.getPrice(),
            product.getImageUrl(), product.getLink()
        );
    }

    @Override
    public List<Product> findAll() {
        return jdbcTemplate.query("SELECT * FROM products", new RowMapper<Product>() {
            public Product mapRow(ResultSet rs, int rowNum) throws SQLException {
                Product p = new Product();
                p.setId(rs.getLong("id"));
                p.setName(rs.getString("name"));
                p.setSubtitle(rs.getString("subtitle"));
                p.setPrice(rs.getDouble("price"));
                p.setImageUrl(rs.getString("image_url"));
                p.setLink(rs.getString("link"));
                return p;
            }
        });
    }
}
