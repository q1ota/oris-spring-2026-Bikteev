package com.example.controlworkrewrite.api;

import com.example.controlworkrewrite.api.dto.PriceUpdateRequest;
import com.example.controlworkrewrite.api.dto.ProductRequest;
import com.example.controlworkrewrite.model.Category;
import com.example.controlworkrewrite.model.Product;
import com.example.controlworkrewrite.model.ProductSpec;
import com.example.controlworkrewrite.service.CategoryService;
import com.example.controlworkrewrite.service.ProductService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/products")
public class ProductApiController {

    private final ProductService productService;
    private final CategoryService categoryService;

    public ProductApiController(ProductService productService, CategoryService categoryService) {
        this.productService = productService;
        this.categoryService = categoryService;
    }

    @GetMapping
    public List<Product> getAll() {
        return productService.findAll();
    }

    @GetMapping("/{id}")
    public Product getById(@PathVariable Long id) {
        return productService.findById(id);
    }

    @PostMapping
    public ResponseEntity<Product> create(@RequestBody ProductRequest request) {
        Product product = buildProduct(new Product(), request);
        return ResponseEntity.ok(productService.save(product));
    }

    @PutMapping("/{id}")
    public ResponseEntity<Product> update(@PathVariable Long id, @RequestBody ProductRequest request) {
        Product existing = productService.findById(id);
        buildProduct(existing, request);
        return ResponseEntity.ok(productService.save(existing));
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> delete(@PathVariable Long id) {
        productService.delete(id);
        return ResponseEntity.noContent().build();
    }

    @PatchMapping("/{id}/price")
    public ResponseEntity<Product> updatePrice(@PathVariable Long id, @RequestBody PriceUpdateRequest request) {
        return ResponseEntity.ok(productService.updatePrice(id, request.getPrice()));
    }

    @GetMapping("/{id}/specs")
    public List<ProductSpec> getSpecs(@PathVariable Long id) {
        return productService.findSpecsByProduct(id);
    }

    @PostMapping("/{id}/specs")
    public ResponseEntity<ProductSpec> addSpec(@PathVariable Long id, @RequestBody ProductSpec spec) {
        return ResponseEntity.ok(productService.addSpec(id, spec));
    }

    @PutMapping("/{id}/specs/{specId}")
    public ResponseEntity<ProductSpec> updateSpec(@PathVariable Long id,
                                                  @PathVariable Long specId,
                                                  @RequestBody ProductSpec spec) {
        return ResponseEntity.ok(productService.updateSpec(specId, spec));
    }

    @DeleteMapping("/{id}/specs/{specId}")
    public ResponseEntity<Void> deleteSpec(@PathVariable Long id, @PathVariable Long specId) {
        productService.deleteSpec(specId);
        return ResponseEntity.noContent().build();
    }

    private Product buildProduct(Product product, ProductRequest req) {
        product.setName(req.getName());
        product.setDescription(req.getDescription());
        product.setPrice(req.getPrice());
        product.setBrand(req.getBrand());
        product.setImageUrl(req.getImageUrl());
        product.setAvailable(req.isAvailable());
        if (req.getCategoryId() != null) {
            Category category = categoryService.findById(req.getCategoryId());
            product.setCategory(category);
        }
        return product;
    }
}
