package vn.iotstar.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class HomeController {

    @GetMapping("/")
    public String home(@RequestParam(value = "error", required = false) String error, ModelMap model) {
        if ("access_denied".equals(error)) {
            model.addAttribute("error", "Bạn không có quyền truy cập trang quản trị.");
        }
        return "web/home";
    }

    @GetMapping("/admin/home")
    public String adminHome() {
        return "admin/home";
    }
}
