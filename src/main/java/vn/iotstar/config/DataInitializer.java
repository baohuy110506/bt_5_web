package vn.iotstar.config;

import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;
import vn.iotstar.entity.Category;
import vn.iotstar.entity.Role;
import vn.iotstar.entity.User;
import vn.iotstar.repository.CategoryRepository;
import vn.iotstar.repository.RoleRepository;
import vn.iotstar.repository.UserRepository;
import vn.iotstar.util.PasswordUtil;

import java.util.List;

@Component
public class DataInitializer implements CommandLineRunner {

    private final RoleRepository roleRepository;
    private final UserRepository userRepository;
    private final CategoryRepository categoryRepository;

    public DataInitializer(RoleRepository roleRepository,
                           UserRepository userRepository,
                           CategoryRepository categoryRepository) {
        this.roleRepository = roleRepository;
        this.userRepository = userRepository;
        this.categoryRepository = categoryRepository;
    }

    @Override
    public void run(String... args) {
        Role adminRole = roleRepository.findByName("ADMIN")
                .orElseGet(() -> roleRepository.save(new Role("ADMIN", "Quản trị viên hệ thống")));
        Role userRole = roleRepository.findByName("USER")
                .orElseGet(() -> roleRepository.save(new Role("USER", "Người dùng thông thường")));

        if (userRepository.findByUsername("admin").isEmpty()) {
            userRepository.save(new User(
                    "admin",
                    PasswordUtil.hashPassword("admin123"),
                    "Quản trị viên",
                    "admin@iotstar.vn",
                    adminRole
            ));
        }
        if (userRepository.findByUsername("user").isEmpty()) {
            userRepository.save(new User(
                    "user",
                    PasswordUtil.hashPassword("user123"),
                    "Nguyễn Văn A",
                    "user@iotstar.vn",
                    userRole
            ));
        }

        if (categoryRepository.count() == 0) {
            categoryRepository.saveAll(List.of(
                    new Category("Điện thoại", "phone.png", 1),
                    new Category("Laptop", "laptop.png", 1),
                    new Category("Máy tính bảng", "tablet.png", 1),
                    new Category("Phụ kiện", "accessory.png", 1),
                    new Category("Đồng hồ thông minh", "watch.png", 1),
                    new Category("Âm thanh", "audio.png", 1),
                    new Category("Màn hình", "monitor.png", 1)
            ));
        }
    }
}
