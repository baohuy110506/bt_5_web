package vn.iotstar.service;

import vn.iotstar.entity.User;

import java.util.Optional;

public interface UserService {
    User register(String username, String password, String confirmPassword, String fullName, String email);
    Optional<User> login(String username, String password);
}
