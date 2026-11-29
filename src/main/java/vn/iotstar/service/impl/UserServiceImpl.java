package vn.iotstar.service.impl;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;
import vn.iotstar.entity.Role;
import vn.iotstar.entity.User;
import vn.iotstar.repository.RoleRepository;
import vn.iotstar.repository.UserRepository;
import vn.iotstar.service.UserService;
import vn.iotstar.util.PasswordUtil;

import java.util.Optional;

@Service
public class UserServiceImpl implements UserService {

    private final UserRepository userRepository;
    private final RoleRepository roleRepository;

    public UserServiceImpl(UserRepository userRepository, RoleRepository roleRepository) {
        this.userRepository = userRepository;
        this.roleRepository = roleRepository;
    }

    @Override
    public User register(String username, String password, String confirmPassword, String fullName, String email) {
        if (!StringUtils.hasText(username) || !StringUtils.hasText(password)
                || !StringUtils.hasText(fullName) || !StringUtils.hasText(email)) {
            throw new IllegalArgumentException("Vui lòng điền đầy đủ thông tin.");
        }
        String trimmedUsername = username.trim();
        String trimmedEmail = email.trim();
        String trimmedFullName = fullName.trim();

        if (trimmedUsername.length() < 3) {
            throw new IllegalArgumentException("Tên đăng nhập phải có ít nhất 3 ký tự.");
        }
        if (password.length() < 6) {
            throw new IllegalArgumentException("Mật khẩu phải có ít nhất 6 ký tự.");
        }
        if (!password.equals(confirmPassword)) {
            throw new IllegalArgumentException("Mật khẩu xác nhận không khớp.");
        }
        if (userRepository.existsByUsername(trimmedUsername)) {
            throw new IllegalArgumentException("Tên đăng nhập đã tồn tại.");
        }
        if (userRepository.existsByEmail(trimmedEmail)) {
            throw new IllegalArgumentException("Email đã được sử dụng.");
        }

        Role userRole = roleRepository.findByName("USER")
                .orElseGet(() -> roleRepository.save(new Role("USER", "Người dùng thông thường")));

        User user = new User(
                trimmedUsername,
                PasswordUtil.hashPassword(password),
                trimmedFullName,
                trimmedEmail,
                userRole
        );
        return userRepository.save(user);
    }

    @Override
    public Optional<User> login(String username, String password) {
        if (!StringUtils.hasText(username) || !StringUtils.hasText(password)) {
            return Optional.empty();
        }
        return userRepository.findByUsername(username.trim())
                .filter(User::isActive)
                .filter(user -> PasswordUtil.matches(password, user.getPassword()));
    }

    @Override
    public Page<User> findAll(Pageable pageable) {
        return userRepository.findAll(pageable);
    }

    @Override
    public Page<User> search(String keyword, Pageable pageable) {
        return userRepository.searchByKeyword(keyword.trim(), pageable);
    }

    @Override
    public Optional<User> findById(Long id) {
        return userRepository.findById(id);
    }

    @Override
    public User createByAdmin(String username, String password, String fullName, String email, Long roleId, boolean active) {
        if (!StringUtils.hasText(username) || !StringUtils.hasText(password)
                || !StringUtils.hasText(fullName) || !StringUtils.hasText(email)) {
            throw new IllegalArgumentException("Vui lòng điền đầy đủ thông tin bắt buộc.");
        }
        String trimmedUsername = username.trim();
        String trimmedEmail = email.trim();
        String trimmedFullName = fullName.trim();

        if (trimmedUsername.length() < 3) {
            throw new IllegalArgumentException("Tên đăng nhập phải có ít nhất 3 ký tự.");
        }
        if (password.length() < 6) {
            throw new IllegalArgumentException("Mật khẩu phải có ít nhất 6 ký tự.");
        }
        if (userRepository.existsByUsername(trimmedUsername)) {
            throw new IllegalArgumentException("Tên đăng nhập đã tồn tại.");
        }
        if (userRepository.existsByEmail(trimmedEmail)) {
            throw new IllegalArgumentException("Email đã được sử dụng.");
        }

        Role role = roleRepository.findById(roleId)
                .orElseThrow(() -> new IllegalArgumentException("Vai trò không hợp lệ."));

        User user = new User(
                trimmedUsername,
                PasswordUtil.hashPassword(password),
                trimmedFullName,
                trimmedEmail,
                role
        );
        user.setActive(active);
        return userRepository.save(user);
    }

    @Override
    public User updateByAdmin(Long id, String username, String password, String fullName, String email, Long roleId, boolean active) {
        User existing = userRepository.findById(id)
                .orElseThrow(() -> new IllegalArgumentException("Không tìm thấy người dùng."));

        if (!StringUtils.hasText(username) || !StringUtils.hasText(fullName) || !StringUtils.hasText(email)) {
            throw new IllegalArgumentException("Tên đăng nhập, họ tên và email không được để trống.");
        }
        String trimmedUsername = username.trim();
        String trimmedEmail = email.trim();
        String trimmedFullName = fullName.trim();

        if (trimmedUsername.length() < 3) {
            throw new IllegalArgumentException("Tên đăng nhập phải có ít nhất 3 ký tự.");
        }
        if (userRepository.existsByUsernameAndIdNot(trimmedUsername, id)) {
            throw new IllegalArgumentException("Tên đăng nhập đã tồn tại.");
        }
        if (userRepository.existsByEmailAndIdNot(trimmedEmail, id)) {
            throw new IllegalArgumentException("Email đã được sử dụng.");
        }

        Role role = roleRepository.findById(roleId)
                .orElseThrow(() -> new IllegalArgumentException("Vai trò không hợp lệ."));

        existing.setUsername(trimmedUsername);
        existing.setFullName(trimmedFullName);
        existing.setEmail(trimmedEmail);
        existing.setRole(role);
        existing.setActive(active);

        if (StringUtils.hasText(password)) {
            if (password.length() < 6) {
                throw new IllegalArgumentException("Mật khẩu mới phải có ít nhất 6 ký tự.");
            }
            existing.setPassword(PasswordUtil.hashPassword(password));
        }

        return userRepository.save(existing);
    }

    @Override
    public void deleteById(Long id, Long currentAdminId) {
        if (currentAdminId != null && currentAdminId.equals(id)) {
            throw new IllegalArgumentException("Không thể xóa tài khoản đang đăng nhập.");
        }
        if (!userRepository.existsById(id)) {
            throw new IllegalArgumentException("Không tìm thấy người dùng để xóa.");
        }
        userRepository.deleteById(id);
    }
}
