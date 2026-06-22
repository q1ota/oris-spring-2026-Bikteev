package org.example;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class JokeController {
    @GetMapping("/")
    public String getJoke(Model model) {
        model.addAttribute("name", "Тимур");
        model.addAttribute("joke", "Заходит улитка в бар...");
        return "index";
    }
}