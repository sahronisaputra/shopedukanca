package id.edukanca.store;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.http.ResponseEntity;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;

import java.util.*;

@SpringBootApplication
public class EdukancaApiApplication {
    public static void main(String[] args) {
        SpringApplication.run(EdukancaApiApplication.class, args);
    }
}

@RestController
@RequestMapping("/api")
@CrossOrigin(origins = "*")
class EdukancaController {

    private final JdbcTemplate jdbc;

    public EdukancaController(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }

    @GetMapping("/store")
    public Map<String, Object> getStoreProfile() {
        return jdbc.queryForMap(
            "SELECT store_name, whatsapp, address, city FROM store_settings WHERE id = 1"
        );
    }

    @PostMapping("/admin/login")
    public ResponseEntity<?> adminLogin(@RequestBody Map<String, String> body) {
        String u = body.getOrDefault("username", "");
        String p = body.getOrDefault("password", "");
        Integer count = jdbc.queryForObject(
            "SELECT COUNT(*) FROM store_settings WHERE id = 1 AND admin_username = ? AND admin_password = ?",
            Integer.class, u, p
        );
        if (count != null && count > 0) {
            return ResponseEntity.ok(Map.of("ok", true, "message", "Login admin berhasil"));
        }
        return ResponseEntity.status(401).body(Map.of("ok", false, "message", "Username atau kata sandi salah"));
    }

    @GetMapping("/products")
    public List<Map<String, Object>> getProducts() {
        return jdbc.queryForList("SELECT * FROM products ORDER BY sold DESC");
    }

    @PostMapping("/products")
    public ResponseEntity<?> saveProduct(@RequestBody Map<String, Object> p) {
        String id = String.valueOf(p.getOrDefault("id", "chem-" + System.currentTimeMillis()));
        jdbc.update(
            "INSERT INTO products (id, name, category, grade, packaging, hazard, price, stock, image_url, description) " +
            "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?) " +
            "ON CONFLICT (id) DO UPDATE SET name=EXCLUDED.name, category=EXCLUDED.category, grade=EXCLUDED.grade, " +
            "packaging=EXCLUDED.packaging, hazard=EXCLUDED.hazard, price=EXCLUDED.price, stock=EXCLUDED.stock, " +
            "image_url=EXCLUDED.image_url, description=EXCLUDED.description",
            id, p.get("name"), p.get("category"), p.get("grade"), p.get("packaging"),
            p.get("hazard"), p.get("price"), p.get("stock"),
            p.getOrDefault("image", ""), p.getOrDefault("description", "")
        );
        return ResponseEntity.ok(Map.of("ok", true, "id", id));
    }

    @DeleteMapping("/products/{id}")
    public ResponseEntity<?> deleteProduct(@PathVariable String id) {
        jdbc.update("DELETE FROM products WHERE id = ?", id);
        return ResponseEntity.ok(Map.of("ok", true));
    }

    @PostMapping("/orders")
    @Transactional
    public ResponseEntity<?> createOrder(@RequestBody Map<String, Object> req) {
        String orderId = "EDU-" + (100000 + new Random().nextInt(900000));
        long total = Long.parseLong(String.valueOf(req.get("total")));
        long shippingCost = Long.parseLong(String.valueOf(req.getOrDefault("shippingCost", 0)));

        jdbc.update(
            "INSERT INTO orders (id, customer_name, customer_phone, customer_address, shipping_name, shipping_cost, payment_method, total_amount, status) " +
            "VALUES (?, ?, ?, ?, ?, ?, ?, ?, 'Menunggu Konfirmasi')",
            orderId, req.get("customerName"), req.get("customerPhone"), req.get("customerAddress"),
            req.get("shippingName"), shippingCost, req.get("paymentMethod"), total
        );

        List<Map<String, Object>> items = (List<Map<String, Object>>) req.get("items");
        if (items != null) {
            for (Map<String, Object> item : items) {
                int qty = Integer.parseInt(String.valueOf(item.get("qty")));
                String prodId = String.valueOf(item.get("id"));
                jdbc.update(
                    "INSERT INTO order_items (order_id, product_id, product_name, packaging, price, qty) VALUES (?, ?, ?, ?, ?, ?)",
                    orderId, prodId, item.get("name"), item.get("packaging"), item.get("price"), qty
                );
                jdbc.update(
                    "UPDATE products SET stock = GREATEST(0, stock - ?), sold = sold + ? WHERE id = ?",
                    qty, qty, prodId
                );
            }
        }

        jdbc.update(
            "INSERT INTO order_timeline (order_id, status, note) VALUES (?, 'Menunggu Konfirmasi', 'Pesanan berhasil dibuat oleh pembeli.')",
            orderId
        );

        return ResponseEntity.ok(Map.of("ok", true, "orderId", orderId));
    }

    @GetMapping("/orders")
    public List<Map<String, Object>> getOrders(@RequestParam(required = false) String query) {
        List<Map<String, Object>> orders = (query == null || query.isBlank())
            ? jdbc.queryForList("SELECT * FROM orders ORDER BY created_at DESC")
            : jdbc.queryForList(
                "SELECT * FROM orders WHERE LOWER(id) LIKE ? OR customer_phone LIKE ? ORDER BY created_at DESC",
                "%" + query.toLowerCase() + "%", "%" + query + "%"
              );

        for (Map<String, Object> ord : orders) {
            String oid = String.valueOf(ord.get("id"));
            ord.put("items", jdbc.queryForList("SELECT * FROM order_items WHERE order_id = ?", oid));
            ord.put("timeline", jdbc.queryForList("SELECT status, note, created_at FROM order_timeline WHERE order_id = ? ORDER BY created_at DESC", oid));
        }
        return orders;
    }

    @PutMapping("/orders/{id}/fulfillment")
    @Transactional
    public ResponseEntity<?> updateFulfillment(@PathVariable String id, @RequestBody Map<String, Object> body) {
        String status = String.valueOf(body.getOrDefault("status", "Menunggu Konfirmasi"));
        String resi = String.valueOf(body.getOrDefault("trackingNumber", ""));
        String driver = String.valueOf(body.getOrDefault("courierDriver", ""));
        boolean safety = Boolean.parseBoolean(String.valueOf(body.getOrDefault("safetyChecked", false)));
        String note = String.valueOf(body.getOrDefault("note", "Status pesanan diperbarui menjadi: " + status));

        jdbc.update(
            "UPDATE orders SET status = ?, tracking_number = ?, courier_driver = ?, safety_checked = ? WHERE id = ?",
            status, resi, driver, safety, id
        );
        jdbc.update(
            "INSERT INTO order_timeline (order_id, status, note) VALUES (?, ?, ?)",
            id, status, note
        );
        return ResponseEntity.ok(Map.of("ok", true, "id", id, "status", status));
    }
}
