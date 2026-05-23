package com.example.controlworkrewrite.repository;

import com.example.controlworkrewrite.model.ProductSpec;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface ProductSpecRepository extends JpaRepository<ProductSpec, Long> {

    List<ProductSpec> findByProductId(Long productId);
}
