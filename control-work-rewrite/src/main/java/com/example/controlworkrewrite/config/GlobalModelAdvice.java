package com.example.controlworkrewrite.config;

import com.example.controlworkrewrite.service.CategoryService;
import jakarta.servlet.http.HttpServletRequest;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.servlet.support.RequestContextUtils;

@ControllerAdvice
public class GlobalModelAdvice {

    private final CategoryService categoryService;

    public GlobalModelAdvice(CategoryService categoryService) {
        this.categoryService = categoryService;
    }

    // добавляет categories и текущий язык в модель для всех MVC-контроллеров
    @ModelAttribute
    public void addGlobalAttributes(Model model, HttpServletRequest request) {
        model.addAttribute("categories", categoryService.findAll());
        model.addAttribute("currentLang", RequestContextUtils.getLocale(request).getLanguage());
    }
}
