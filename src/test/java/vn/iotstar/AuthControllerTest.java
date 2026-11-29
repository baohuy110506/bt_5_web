package vn.iotstar;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.mock.web.MockHttpSession;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.MvcResult;
import org.springframework.test.web.servlet.setup.MockMvcBuilders;
import org.springframework.web.context.WebApplicationContext;

import static org.junit.jupiter.api.Assertions.*;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

@SpringBootTest
class AuthControllerTest {

    @Autowired
    private WebApplicationContext webApplicationContext;

    private MockMvc mockMvc;

    @BeforeEach
    void setUp() {
        this.mockMvc = MockMvcBuilders.webAppContextSetup(webApplicationContext).build();
    }

    @Test
    void registerLoginLogoutFlowWorks() throws Exception {
        // 1. Register new user
        mockMvc.perform(post("/register")
                        .param("fullName", "Trần Văn B")
                        .param("username", "tranvanb")
                        .param("email", "tranvanb@example.com")
                        .param("password", "secret123")
                        .param("confirmPassword", "secret123"))
                .andExpect(status().is3xxRedirection())
                .andExpect(redirectedUrl("/login"));

        // 2. Duplicate username fails
        mockMvc.perform(post("/register")
                        .param("fullName", "Trần Văn B2")
                        .param("username", "tranvanb")
                        .param("email", "other@example.com")
                        .param("password", "secret123")
                        .param("confirmPassword", "secret123"))
                .andExpect(status().isOk())
                .andExpect(view().name("auth/register"))
                .andExpect(model().attributeExists("error"));

        // 3. Login with wrong password fails
        mockMvc.perform(post("/login")
                        .param("username", "tranvanb")
                        .param("password", "wrongpass"))
                .andExpect(status().isOk())
                .andExpect(view().name("auth/login"))
                .andExpect(model().attributeExists("error"));

        // 4. Login with valid credentials succeeds
        MvcResult loginResult = mockMvc.perform(post("/login")
                        .param("username", "tranvanb")
                        .param("password", "secret123"))
                .andExpect(status().is3xxRedirection())
                .andExpect(redirectedUrl("/"))
                .andReturn();

        MockHttpSession session = (MockHttpSession) loginResult.getRequest().getSession(false);
        assertNotNull(session);
        assertNotNull(session.getAttribute("currentUser"));

        // 5. Normal user cannot access /admin/**
        mockMvc.perform(get("/admin/categories/searchpaginated").session(session))
                .andExpect(status().is3xxRedirection())
                .andExpect(redirectedUrl("/?error=access_denied"));

        // 6. Logout invalidates session
        mockMvc.perform(post("/logout").session(session))
                .andExpect(status().is3xxRedirection())
                .andExpect(redirectedUrl("/login?logout=true"));
        assertTrue(session.isInvalid());
    }

    @Test
    void adminCanAccessAdminCategoriesAndUnauthenticatedRedirectsToLogin() throws Exception {
        mockMvc.perform(get("/admin/categories/searchpaginated"))
                .andExpect(status().is3xxRedirection())
                .andExpect(redirectedUrl("/login"));

        MvcResult adminLogin = mockMvc.perform(post("/login")
                        .param("username", "admin")
                        .param("password", "admin123"))
                .andExpect(status().is3xxRedirection())
                .andExpect(redirectedUrl("/admin/categories/searchpaginated"))
                .andReturn();

        MockHttpSession adminSession = (MockHttpSession) adminLogin.getRequest().getSession(false);
        assertNotNull(adminSession);

        mockMvc.perform(get("/admin/categories/searchpaginated").session(adminSession))
                .andExpect(status().isOk())
                .andExpect(view().name("admin/category/list"));
    }
}
