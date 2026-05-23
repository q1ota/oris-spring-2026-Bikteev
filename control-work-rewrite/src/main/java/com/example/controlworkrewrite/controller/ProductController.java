package com.example.controlworkrewrite.controller;

import com.example.controlworkrewrite.service.ProductService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
@RequestMapping("/product")
public class ProductController {

    private final ProductService productService;

    public ProductController(ProductService productService) {
        this.productService = productService;
    }

    @GetMapping("/{id}")
    public String product(@PathVariable Long id, Model model) {
        model.addAttribute("product", productService.findByIdWithDetails(id));
        return "product";
    }
}
