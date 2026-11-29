package vn.iotstar.controller;

import jakarta.servlet.http.HttpSession;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.util.StringUtils;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import vn.iotstar.entity.Role;
import vn.iotstar.entity.User;
import vn.iotstar.repository.RoleRepository;
import vn.iotstar.service.UserService;

import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;
import java.util.stream.IntStream;

@Controller
@RequestMapping("/admin/users")
public class AdminUserController {

    private final UserService userService;
    private final RoleRepository roleRepository;

    public AdminUserController(UserService userService, RoleRepository roleRepository) {
        this.userService = userService;
        this.roleRepository = roleRepository;
    }

    @RequestMapping({"", "/searchpaginated"})
    public String search(ModelMap model,
                         @RequestParam(name = "keyword", required = false) String keyword,
                         @RequestParam("page") Optional<Integer> page,
                         @RequestParam("size") Optional<Integer> size) {
        int currentPage = Math.max(1, page.orElse(1));
        int pageSize = Math.max(1, size.orElse(5));

        Pageable pageable = PageRequest.of(currentPage - 1, pageSize, Sort.by("id").ascending());
        Page<User> resultPage;

        if (StringUtils.hasText(keyword)) {
            resultPage = userService.search(keyword, pageable);
            model.addAttribute("keyword", keyword.trim());
        } else {
            resultPage = userService.findAll(pageable);
        }

        int totalPages = resultPage.getTotalPages();
        if (totalPages > 0) {
            int start = Math.max(1, currentPage - 2);
            int end = Math.min(currentPage + 2, totalPages);
            List<Integer> pageNumbers = IntStream.rangeClosed(start, end)
                    .boxed()
                    .collect(Collectors.toList());
            model.addAttribute("pageNumbers", pageNumbers);
        }

        model.addAttribute("userPage", resultPage);
        return "admin/user/list";
    }

    @GetMapping("/add")
    public String add(ModelMap model) {
        model.addAttribute("user", new User());
        model.addAttribute("roles", roleRepository.findAll());
        return "admin/user/addOrEdit";
    }

    @GetMapping("/edit/{id}")
    public String edit(@PathVariable("id") Long id, ModelMap model, RedirectAttributes redirectAttributes) {
        Optional<User> opt = userService.findById(id);
        if (opt.isPresent()) {
            model.addAttribute("user", opt.get());
            model.addAttribute("roles", roleRepository.findAll());
            return "admin/user/addOrEdit";
        }
        redirectAttributes.addFlashAttribute("error", "Không tìm thấy người dùng!");
        return "redirect:/admin/users/searchpaginated";
    }

    @PostMapping("/saveOrUpdate")
    public String saveOrUpdate(@RequestParam(name = "id", required = false) Long id,
                               @RequestParam("username") String username,
                               @RequestParam(name = "password", required = false) String password,
                               @RequestParam("fullName") String fullName,
                               @RequestParam("email") String email,
                               @RequestParam("roleId") Long roleId,
                               @RequestParam(name = "active", defaultValue = "true") boolean active,
                               ModelMap model,
                               RedirectAttributes redirectAttributes) {
        try {
            if (id == null) {
                userService.createByAdmin(username, password, fullName, email, roleId, active);
                redirectAttributes.addFlashAttribute("message", "Thêm người dùng thành công!");
            } else {
                userService.updateByAdmin(id, username, password, fullName, email, roleId, active);
                redirectAttributes.addFlashAttribute("message", "Cập nhật người dùng thành công!");
            }
            return "redirect:/admin/users/searchpaginated";
        } catch (IllegalArgumentException ex) {
            User formUser = new User();
            formUser.setId(id);
            formUser.setUsername(username);
            formUser.setFullName(fullName);
            formUser.setEmail(email);
            formUser.setActive(active);
            Role selectedRole = roleRepository.findById(roleId).orElse(null);
            formUser.setRole(selectedRole);

            model.addAttribute("error", ex.getMessage());
            model.addAttribute("user", formUser);
            model.addAttribute("roles", roleRepository.findAll());
            return "admin/user/addOrEdit";
        }
    }

    @GetMapping("/delete/{id}")
    public String delete(@PathVariable("id") Long id, HttpSession session, RedirectAttributes redirectAttributes) {
        User currentUser = (User) session.getAttribute("currentUser");
        Long currentAdminId = (currentUser != null) ? currentUser.getId() : null;
        try {
            userService.deleteById(id, currentAdminId);
            redirectAttributes.addFlashAttribute("message", "Xóa người dùng thành công!");
        } catch (IllegalArgumentException ex) {
            redirectAttributes.addFlashAttribute("error", ex.getMessage());
        }
        return "redirect:/admin/users/searchpaginated";
    }
}
