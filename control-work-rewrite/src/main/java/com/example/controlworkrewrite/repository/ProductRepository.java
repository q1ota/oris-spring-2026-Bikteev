package com.example.controlworkrewrite.repository;

import com.example.controlworkrewrite.model.Product;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;
import java.util.Optional;

public interface ProductRepository extends JpaRepository<Product, Long> {

    List<Product> findByCategoryId(Long categoryId);

    @Query("SELECT DISTINCT p.brand FROM Product p WHERE p.category.id = :categoryId ORDER BY p.brand")
    List<String> findDistinctBrandsByCategoryId(@Param("categoryId") Long categoryId);

    // для страницы товара - подгружаем category и specs сразу одним запросом
    @Query("SELECT p FROM Product p JOIN FETCH p.category LEFT JOIN FETCH p.specs WHERE p.id = :id")
    Optional<Product> findByIdWithDetails(@Param("id") Long id);
}
