package com.example.controller;

import com.example.dao.ProductDAO;
import com.example.model.Product;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.Map;

@Controller
public class ProductController {

    @Autowired
    private ProductDAO productDAO;

    // Show dashboard - requires login session
    @GetMapping("/dashboard")
    public String showDashboard(HttpSession session, Model model) {
        if (session.getAttribute("loggedInUser") == null) {
            return "redirect:/login";
        }
        model.addAttribute("products", productDAO.findAll());
        model.addAttribute("username", session.getAttribute("loggedInUser"));
        return "dashboard";
    }

    // Handle add product form from dashboard (POST from HTML form)
    @PostMapping("/dashboard/add")
    public String addProduct(
            @RequestParam("name") String name,
            @RequestParam("subtitle") String subtitle,
            @RequestParam("price") double price,
            @RequestParam("imageUrl") String imageUrl,
            @RequestParam("link") String link,
            HttpSession session) {
        if (session.getAttribute("loggedInUser") == null) {
            return "redirect:/login";
        }
        productDAO.save(new Product(name, subtitle, price, imageUrl, link));
        return "redirect:/dashboard";
    }

    // REST API endpoint - add product via Postman (POST JSON)
    @PostMapping("/api/products")
    @ResponseBody
    public ResponseEntity<?> addProductApi(@RequestBody Map<String, String> body) {
        String name = body.get("name");
        String subtitle = body.get("subtitle");
        String imageUrl = body.get("imageUrl");
        String link = body.get("link");
        double price = 0;
        try { price = Double.parseDouble(body.get("price")); } catch (Exception e) {}

        if (name == null || name.isBlank()) {
            Map<String, String> err = new HashMap<>();
            err.put("status", "error");
            err.put("message", "Product name is required");
            return ResponseEntity.badRequest().body(err);
        }

        productDAO.save(new Product(name, subtitle, price, imageUrl, link));
        Map<String, String> res = new HashMap<>();
        res.put("status", "success");
        res.put("message", "Product added successfully");
        return ResponseEntity.ok(res);
    }

    // REST API endpoint - get all products as JSON (for Postman)
    @GetMapping("/api/products")
    @ResponseBody
    public ResponseEntity<?> getAllProductsApi() {
        return ResponseEntity.ok(productDAO.findAll());
    }
}
