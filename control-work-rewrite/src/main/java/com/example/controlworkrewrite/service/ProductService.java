package com.example.controlworkrewrite.service;

import com.example.controlworkrewrite.model.Product;
import com.example.controlworkrewrite.model.ProductSpec;
import com.example.controlworkrewrite.repository.ProductRepository;
import com.example.controlworkrewrite.repository.ProductSpecRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.util.Comparator;
import java.util.List;
import java.util.NoSuchElementException;
import java.util.stream.Stream;

@Service
@Transactional
public class ProductService {

    private final ProductRepository productRepository;
    private final ProductSpecRepository productSpecRepository;

    public ProductService(ProductRepository productRepository, ProductSpecRepository productSpecRepository) {
        this.productRepository = productRepository;
        this.productSpecRepository = productSpecRepository;
    }

    public List<Product> findAll() {
        return productRepository.findAll();
    }

    public Product findById(Long id) {
        return productRepository.findById(id)
                .orElseThrow(() -> new NoSuchElementException("Продукт не найден: " + id));
    }

    public Product findByIdWithDetails(Long id) {
        return productRepository.findByIdWithDetails(id)
                .orElseThrow(() -> new NoSuchElementException("Продукт не найден: " + id));
    }

    public List<Product> findByCategory(Long categoryId, String brand, BigDecimal minPrice, BigDecimal maxPrice, String sort) {
        Stream<Product> stream = productRepository.findByCategoryId(categoryId).stream();

        if (brand != null && !brand.isBlank())
            stream = stream.filter(p -> p.getBrand().equalsIgnoreCase(brand));
        if (minPrice != null)
            stream = stream.filter(p -> p.getPrice().compareTo(minPrice) >= 0);
        if (maxPrice != null)
            stream = stream.filter(p -> p.getPrice().compareTo(maxPrice) <= 0);

        if ("price_asc".equals(sort))
            return stream.sorted(Comparator.comparing(Product::getPrice)).toList();
        if ("price_desc".equals(sort))
            return stream.sorted(Comparator.comparing(Product::getPrice).reversed()).toList();
        if ("name".equals(sort))
            return stream.sorted(Comparator.comparing(Product::getName)).toList();

        return stream.toList();
    }

    public List<String> findBrandsByCategory(Long categoryId) {
        return productRepository.findDistinctBrandsByCategoryId(categoryId);
    }

    public Product save(Product product) {
        return productRepository.save(product);
    }

    public Product update(Long id, Product updated) {
        Product existing = findById(id);
        existing.setName(updated.getName());
        existing.setDescription(updated.getDescription());
        existing.setPrice(updated.getPrice());
        existing.setBrand(updated.getBrand());
        existing.setImageUrl(updated.getImageUrl());
        existing.setAvailable(updated.isAvailable());
        return productRepository.save(existing);
    }

    public Product updatePrice(Long id, BigDecimal price) {
        Product product = findById(id);
        product.setPrice(price);
        return productRepository.save(product);
    }

    public void delete(Long id) {
        productRepository.deleteById(id);
    }

    public List<ProductSpec> findSpecsByProduct(Long productId) {
        return productSpecRepository.findByProductId(productId);
    }

    public ProductSpec addSpec(Long productId, ProductSpec spec) {
        spec.setProduct(findById(productId));
        return productSpecRepository.save(spec);
    }

    public ProductSpec updateSpec(Long specId, ProductSpec updated) {
        ProductSpec spec = productSpecRepository.findById(specId)
                .orElseThrow(() -> new NoSuchElementException("Характеристики товара не найдены: " + specId));
        spec.setSpecKey(updated.getSpecKey());
        spec.setSpecValue(updated.getSpecValue());
        return productSpecRepository.save(spec);
    }

    public void deleteSpec(Long specId) {
        productSpecRepository.deleteById(specId);
    }
}
