package vn.iotstar.service;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import vn.iotstar.entity.User;

import java.util.Optional;

public interface UserService {
    User register(String username, String password, String confirmPassword, String fullName, String email);
    Optional<User> login(String username, String password);

    Page<User> findAll(Pageable pageable);
    Page<User> search(String keyword, Pageable pageable);
    Optional<User> findById(Long id);
    User createByAdmin(String username, String password, String fullName, String email, Long roleId, boolean active);
    User updateByAdmin(Long id, String username, String password, String fullName, String email, Long roleId, boolean active);
    void deleteById(Long id, Long currentAdminId);
}
