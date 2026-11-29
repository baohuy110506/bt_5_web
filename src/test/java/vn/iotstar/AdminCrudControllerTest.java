package vn.iotstar;

import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.data.domain.PageImpl;
import org.springframework.data.domain.Pageable;
import org.springframework.mock.web.MockHttpSession;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.setup.MockMvcBuilders;
import vn.iotstar.controller.AdminUserController;
import vn.iotstar.controller.CategoryController;
import vn.iotstar.entity.Category;
import vn.iotstar.entity.Role;
import vn.iotstar.entity.User;
import vn.iotstar.repository.RoleRepository;
import vn.iotstar.service.CategoryService;
import vn.iotstar.service.UserService;

import java.util.List;
import java.util.Optional;

import static org.mockito.ArgumentMatchers.*;
import static org.mockito.Mockito.*;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

@ExtendWith(MockitoExtension.class)
class AdminCrudControllerTest {

    @Mock
    private CategoryService categoryService;

    @Mock
    private UserService userService;

    @Mock
    private RoleRepository roleRepository;

    @Test
    void categoryCrudSearchPaginationWorks() throws Exception {
        MockMvc mockMvc = MockMvcBuilders.standaloneSetup(new CategoryController(categoryService)).build();

        Category cat = new Category("Laptop", "laptop.png", 1);
        cat.setId(1L);
        when(categoryService.findByNameContaining(eq("Lap"), any(Pageable.class)))
                .thenReturn(new PageImpl<>(List.of(cat)));
        when(categoryService.findById(1L)).thenReturn(Optional.of(cat));

        mockMvc.perform(get("/admin/categories/searchpaginated").param("name", "Lap").param("page", "1").param("size", "5"))
                .andExpect(status().isOk())
                .andExpect(view().name("admin/category/list"))
                .andExpect(model().attributeExists("categoryPage", "pageNumbers", "name"));

        mockMvc.perform(get("/admin/categories/add"))
                .andExpect(status().isOk())
                .andExpect(view().name("admin/category/addOrEdit"));

        mockMvc.perform(get("/admin/categories/edit/1"))
                .andExpect(status().isOk())
                .andExpect(view().name("admin/category/addOrEdit"))
                .andExpect(model().attributeExists("category"));

        mockMvc.perform(post("/admin/categories/saveOrUpdate").param("name", "Phone").param("images", "p.png").param("status", "1"))
                .andExpect(status().is3xxRedirection())
                .andExpect(redirectedUrl("/admin/categories/searchpaginated"));
        verify(categoryService).save(any(Category.class));

        mockMvc.perform(get("/admin/categories/delete/1"))
                .andExpect(status().is3xxRedirection())
                .andExpect(redirectedUrl("/admin/categories/searchpaginated"));
        verify(categoryService).deleteById(1L);
    }

    @Test
    void userCrudSearchPaginationWorks() throws Exception {
        MockMvc mockMvc = MockMvcBuilders.standaloneSetup(new AdminUserController(userService, roleRepository)).build();

        Role adminRole = new Role("ADMIN", "Admin");
        adminRole.setId(1L);
        Role userRole = new Role("USER", "User");
        userRole.setId(2L);

        User u = new User("user1", "hash", "Nguyen Van A", "a@test.com", userRole);
        u.setId(2L);

        when(userService.search(eq("user1"), any(Pageable.class)))
                .thenReturn(new PageImpl<>(List.of(u)));
        when(userService.findById(2L)).thenReturn(Optional.of(u));
        when(roleRepository.findAll()).thenReturn(List.of(adminRole, userRole));

        mockMvc.perform(get("/admin/users/searchpaginated").param("keyword", "user1").param("page", "1").param("size", "5"))
                .andExpect(status().isOk())
                .andExpect(view().name("admin/user/list"))
                .andExpect(model().attributeExists("userPage", "pageNumbers", "keyword"));

        mockMvc.perform(get("/admin/users/add"))
                .andExpect(status().isOk())
                .andExpect(view().name("admin/user/addOrEdit"))
                .andExpect(model().attributeExists("user", "roles"));

        mockMvc.perform(get("/admin/users/edit/2"))
                .andExpect(status().isOk())
                .andExpect(view().name("admin/user/addOrEdit"))
                .andExpect(model().attributeExists("user", "roles"));

        mockMvc.perform(post("/admin/users/saveOrUpdate")
                        .param("username", "newuser")
                        .param("password", "secret123")
                        .param("fullName", "New User")
                        .param("email", "new@test.com")
                        .param("roleId", "2")
                        .param("active", "true"))
                .andExpect(status().is3xxRedirection())
                .andExpect(redirectedUrl("/admin/users/searchpaginated"));
        verify(userService).createByAdmin("newuser", "secret123", "New User", "new@test.com", 2L, true);

        User currentAdmin = new User("admin", "hash", "Admin", "admin@test.com", adminRole);
        currentAdmin.setId(1L);
        MockHttpSession session = new MockHttpSession();
        session.setAttribute("currentUser", currentAdmin);

        mockMvc.perform(get("/admin/users/delete/2").session(session))
                .andExpect(status().is3xxRedirection())
                .andExpect(redirectedUrl("/admin/users/searchpaginated"));
        verify(userService).deleteById(2L, 1L);
    }
}
