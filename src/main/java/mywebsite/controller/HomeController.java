package mywebsite.controller;

import jakarta.servlet.ServletContext;
import org.springframework.boot.SpringBootVersion;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class HomeController {

    private final ServletContext servletContext;

    public HomeController(ServletContext servletContext) {
        this.servletContext = servletContext;
    }

    @GetMapping("/")
    public String index(Model model) {
        model.addAttribute("serverInfo", servletContext.getServerInfo());
        model.addAttribute("contextPath", servletContext.getContextPath());
        model.addAttribute("javaVersion", System.getProperty("java.version"));
        model.addAttribute("springBootVersion", SpringBootVersion.getVersion());
        return "index";
    }
}
