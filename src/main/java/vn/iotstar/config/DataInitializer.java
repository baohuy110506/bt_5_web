package vn.iotstar.config;

import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;
import vn.iotstar.entity.Category;
import vn.iotstar.entity.User;
import vn.iotstar.repository.CategoryRepository;
import vn.iotstar.repository.UserRepository;
import vn.iotstar.util.PasswordUtil;

import java.util.List;

@Component
public class DataInitializer implements CommandLineRunner {

    private final UserRepository userRepository;
    private final CategoryRepository categoryRepository;

    public DataInitializer(UserRepository userRepository, CategoryRepository categoryRepository) {
        this.userRepository = userRepository;
        this.categoryRepository = categoryRepository;
    }

    @Override
    public void run(String... args) {
        if (userRepository.count() == 0) {
            userRepository.save(new User(
                    "admin",
                    PasswordUtil.hashPassword("admin123"),
                    "Quản trị viên",
                    "admin@iotstar.vn",
                    "ADMIN"
            ));
            userRepository.save(new User(
                    "user",
                    PasswordUtil.hashPassword("user123"),
                    "Nguyễn Văn A",
                    "user@iotstar.vn",
                    "USER"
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
