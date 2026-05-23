package com.example.controlworkrewrite.controller;

import com.example.controlworkrewrite.model.Category;
import com.example.controlworkrewrite.service.CategoryService;
import com.example.controlworkrewrite.service.ProductService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.math.BigDecimal;

@Controller
@RequestMapping("/catalog")
public class CatalogController {

    private final CategoryService categoryService;
    private final ProductService productService;

    public CatalogController(CategoryService categoryService, ProductService productService) {
        this.categoryService = categoryService;
        this.productService = productService;
    }

    @GetMapping
    public String catalog(Model model) {
        model.addAttribute("categories", categoryService.findAll());
        return "categories";
    }

    @GetMapping("/{slug}")
    public String category(@PathVariable String slug,
                           @RequestParam(required = false) String brand,
                           @RequestParam(required = false) BigDecimal minPrice,
                           @RequestParam(required = false) BigDecimal maxPrice,
                           @RequestParam(required = false) String sort,
                           Model model) {
        Category category = categoryService.findBySlug(slug);
        model.addAttribute("category", category);
        model.addAttribute("products", productService.findByCategory(category.getId(), brand, minPrice, maxPrice, sort));
        model.addAttribute("brands", productService.findBrandsByCategory(category.getId()));
        model.addAttribute("selectedBrand", brand);
        model.addAttribute("minPrice", minPrice);
        model.addAttribute("maxPrice", maxPrice);
        model.addAttribute("sort", sort);
        return "category";
    }
}
