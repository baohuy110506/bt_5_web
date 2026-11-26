package vn.iotstar.service.impl;

import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;
import vn.iotstar.entity.User;
import vn.iotstar.repository.UserRepository;
import vn.iotstar.service.UserService;
import vn.iotstar.util.PasswordUtil;

import java.util.Optional;

@Service
public class UserServiceImpl implements UserService {

    private final UserRepository userRepository;

    public UserServiceImpl(UserRepository userRepository) {
        this.userRepository = userRepository;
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

        User user = new User(
                trimmedUsername,
                PasswordUtil.hashPassword(password),
                trimmedFullName,
                trimmedEmail,
                "USER"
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
}
